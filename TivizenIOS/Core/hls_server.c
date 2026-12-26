#include "hls_server.h"
#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <netinet/in.h>
#include <poll.h>
#include <pthread.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <unistd.h>

#define KEEP 14                       /* segmentos guardados (o player pode estar atrasado) */
#define LISTED 8                      /* segmentos anunciados */
#define MAX_CLIENTS 8
#ifndef MSG_NOSIGNAL
#define MSG_NOSIGNAL 0
#endif

typedef struct { uint8_t *d; int n, refs, seq, disc; double dur; } seg_t;
struct hls_server {
  pthread_mutex_t mu; int fd, port, epoch, clients, running;
  seg_t *seg[KEEP]; int nseg, next_seq, target;
  struct timeval last_req;
};
typedef struct { hls_server *h; int fd; } conn_t;

static void seg_unref(seg_t *s) { if (--s->refs == 0) { free(s->d); free(s); } }   /* com mu travado */

hls_server *hls_new(void) {
  hls_server *h = (hls_server *)calloc(1, sizeof *h); if (!h) return NULL;
  pthread_mutex_init(&h->mu, NULL); h->fd = -1; h->epoch = 1; h->target = 2;
  signal(SIGPIPE, SIG_IGN); return h;
}
static int send_all(int fd, const void *p, size_t n) {
  const char *b = (const char *)p;
  while (n > 0) { ssize_t w = send(fd, b, n, MSG_NOSIGNAL); if (w < 0 && errno == EINTR) continue; if (w <= 0) return -1; b += w; n -= (size_t)w; }
  return 0;
}
static void reply(int fd, int head, int code, const char *type, const uint8_t *d, int n, const char *range) {
  int from = 0, to = n - 1; char cr[64] = "", h[400];
  if (range && code == 200 && n > 0) {
    int a = -1, b = -1;
    if (sscanf(range, "bytes=%d-%d", &a, &b) >= 1 && a >= 0) {
      if (b < 0 || b >= n) b = n - 1;
      if (a > b) { code = 416; from = 0; to = -1; snprintf(cr, sizeof cr, "Content-Range: bytes */%d\r\n", n); }
      else { code = 206; from = a; to = b; snprintf(cr, sizeof cr, "Content-Range: bytes %d-%d/%d\r\n", from, to, n); }
    }
  }
  const char *msg = code == 200 ? "OK" : code == 206 ? "Partial Content" : code == 416 ? "Range Not Satisfiable" : "Not Found";
  int hn = snprintf(h, sizeof h, "HTTP/1.1 %d %s\r\nContent-Type: %s\r\nContent-Length: %d\r\n%sAccept-Ranges: bytes\r\nCache-Control: no-cache\r\nConnection: close\r\n\r\n",
                    code, msg, type, to - from + 1, cr);
  if (send_all(fd, h, (size_t)hn) == 0 && !head && to >= from) send_all(fd, d + from, (size_t)(to - from + 1));
}
static int playlist(hls_server *h, char *o, int cap) {            /* com mu travado; 0 = sem conteudo */
  if (h->nseg == 0) return 0;
  int i = h->nseg > LISTED ? h->nseg - LISTED : 0;
  int n = snprintf(o, (size_t)cap, "#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-TARGETDURATION:%d\n#EXT-X-MEDIA-SEQUENCE:%d\n", h->target, h->seg[i]->seq);
  for (int first = i; i < h->nseg && n < cap - 128; i++) {
    if (h->seg[i]->disc && i > first) n += snprintf(o + n, (size_t)(cap - n), "#EXT-X-DISCONTINUITY\n");
    n += snprintf(o + n, (size_t)(cap - n), "#EXTINF:%.3f,\ns%d.ts\n", h->seg[i]->dur, h->seg[i]->seq);
  }
  return n;
}
static char *header_value(char *req, const char *name) {
  size_t l = strlen(name);
  for (char *p = strstr(req, "\r\n"); p; p = strstr(p + 2, "\r\n"))
    if (!strncasecmp(p + 2, name, l) && p[2 + l] == ':') { char *v = p + 3 + l; while (*v == ' ') v++; return v; }
  return NULL;
}
static void *serve(void *arg) {
  conn_t c = *(conn_t *)arg; free(arg); hls_server *h = c.h;
  char req[4096]; int n = 0;
  while (n < (int)sizeof req - 1) {
    ssize_t r = recv(c.fd, req + n, sizeof req - 1 - (size_t)n, 0);
    if (r < 0 && errno == EINTR) continue;
    if (r <= 0) break;
    n += (int)r; req[n] = 0; if (strstr(req, "\r\n\r\n")) break;
  }
  req[n] = 0;
  int head = !strncmp(req, "HEAD ", 5), ep = 0, seq = 0, len = 0; char kind[16] = "";
  if (n && (head || !strncmp(req, "GET ", 4))) {
    char *range = header_value(req, "Range"), *path = strchr(req, ' ') + 1;
    pthread_mutex_lock(&h->mu);
    gettimeofday(&h->last_req, NULL);
    if (sscanf(path, "/%d/s%d.ts", &ep, &seq) == 2) {
      seg_t *s = NULL;
      if (ep == h->epoch) for (int i = 0; i < h->nseg; i++) if (h->seg[i]->seq == seq) { s = h->seg[i]; s->refs++; break; }
      pthread_mutex_unlock(&h->mu);
      if (s) { reply(c.fd, head, 200, "video/MP2T", s->d, s->n, range); pthread_mutex_lock(&h->mu); seg_unref(s); pthread_mutex_unlock(&h->mu); }
      else reply(c.fd, head, 404, "text/plain", NULL, 0, NULL);
    } else if (sscanf(path, "/%d/%9[a-z].m3u8", &ep, kind) == 2 && !strcmp(kind, "live")) {
      char pl[2048]; if (ep == h->epoch) len = playlist(h, pl, sizeof pl);
      pthread_mutex_unlock(&h->mu);
      reply(c.fd, head, len ? 200 : 404, len ? "application/vnd.apple.mpegurl" : "text/plain", (uint8_t *)pl, len, NULL);
    } else if (!strncmp(path, "/ping", 5)) { pthread_mutex_unlock(&h->mu); reply(c.fd, head, 200, "text/plain", (const uint8_t *)"ok", 2, NULL); }
    else { pthread_mutex_unlock(&h->mu); reply(c.fd, head, 404, "text/plain", NULL, 0, NULL); }
  }
  shutdown(c.fd, SHUT_WR); close(c.fd);
  pthread_mutex_lock(&h->mu); h->clients--; pthread_mutex_unlock(&h->mu);
  return NULL;
}
static int listen_on(int port, int *actual) {
  int fd = socket(AF_INET, SOCK_STREAM, 0), one = 1; if (fd < 0) return -1;
  setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
  struct sockaddr_in a; memset(&a, 0, sizeof a); a.sin_family = AF_INET; a.sin_addr.s_addr = htonl(INADDR_LOOPBACK); a.sin_port = htons((uint16_t)port);
  socklen_t l = sizeof a;
  if (bind(fd, (struct sockaddr *)&a, sizeof a) < 0 || listen(fd, 16) < 0 || getsockname(fd, (struct sockaddr *)&a, &l) < 0) { close(fd); return -1; }
  fcntl(fd, F_SETFL, fcntl(fd, F_GETFL, 0) | O_NONBLOCK);
  *actual = ntohs(a.sin_port); return fd;
}
static void *accept_loop(void *arg) {
  conn_t me = *(conn_t *)arg; free(arg); hls_server *h = me.h;
  /* poll com prazo: no iOS fechar ou derrubar o socket nem sempre acorda um accept() bloqueado */
  for (;;) {
    pthread_mutex_lock(&h->mu); int mine = h->fd == me.fd; pthread_mutex_unlock(&h->mu);
    if (!mine) break;
    struct pollfd pf = { me.fd, POLLIN, 0 }; int r = poll(&pf, 1, 300);
    if (r == 0 || (r < 0 && errno == EINTR)) continue;
    if (r < 0 || (pf.revents & (POLLERR | POLLHUP | POLLNVAL))) break;    /* hls_revive abre outro */
    int fd = accept(me.fd, NULL, NULL);
    if (fd < 0) {
      if (errno == EINTR || errno == ECONNABORTED || errno == EAGAIN || errno == EWOULDBLOCK) continue;
      if (errno == EMFILE || errno == ENFILE) { usleep(100000); continue; }
      break;
    }
    fcntl(fd, F_SETFL, fcntl(fd, F_GETFL, 0) & ~O_NONBLOCK);              /* no BSD ele e herdado */
    int one = 1; struct timeval tv = { 5, 0 };
#ifdef SO_NOSIGPIPE
    setsockopt(fd, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof one);
#else
    (void)one;
#endif
    setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof tv); setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof tv);
    pthread_mutex_lock(&h->mu); int ok = h->clients < MAX_CLIENTS; if (ok) h->clients++; pthread_mutex_unlock(&h->mu);
    conn_t *c = ok ? (conn_t *)malloc(sizeof *c) : NULL; pthread_t th; pthread_attr_t at;
    if (!c) { if (ok) { pthread_mutex_lock(&h->mu); h->clients--; pthread_mutex_unlock(&h->mu); } close(fd); continue; }
    c->h = h; c->fd = fd;
    pthread_attr_init(&at); pthread_attr_setdetachstate(&at, PTHREAD_CREATE_DETACHED);
    if (pthread_create(&th, &at, serve, c)) { free(c); close(fd); pthread_mutex_lock(&h->mu); h->clients--; pthread_mutex_unlock(&h->mu); }
    pthread_attr_destroy(&at);
  }
  close(me.fd);
  pthread_mutex_lock(&h->mu); if (h->fd == me.fd) h->fd = -1; h->running--; pthread_mutex_unlock(&h->mu);
  return NULL;
}
int hls_start(hls_server *h) {
  pthread_mutex_lock(&h->mu);
  if (h->fd >= 0) { pthread_mutex_unlock(&h->mu); return 0; }
  int port = 0, fd = h->port ? listen_on(h->port, &port) : -1;    /* tenta manter a mesma porta */
  if (fd < 0) fd = listen_on(0, &port);
  int ok = 0;
  if (fd >= 0) {
    conn_t *c = (conn_t *)malloc(sizeof *c); pthread_t th; pthread_attr_t at; pthread_attr_init(&at); pthread_attr_setdetachstate(&at, PTHREAD_CREATE_DETACHED);
    if (c) { c->h = h; c->fd = fd; ok = pthread_create(&th, &at, accept_loop, c) == 0; if (!ok) free(c); }
    pthread_attr_destroy(&at);
    if (ok) { h->fd = fd; h->port = port; h->running++; } else close(fd);
  }
  pthread_mutex_unlock(&h->mu); return ok ? 0 : -1;
}
static int ping(int port) {
  int fd = socket(AF_INET, SOCK_STREAM, 0); if (fd < 0) return 0;
  struct timeval tv = { 1, 0 }; setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof tv); setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof tv);
  struct sockaddr_in a; memset(&a, 0, sizeof a); a.sin_family = AF_INET; a.sin_addr.s_addr = htonl(INADDR_LOOPBACK); a.sin_port = htons((uint16_t)port);
  char b[64]; int ok = connect(fd, (struct sockaddr *)&a, sizeof a) == 0 && send_all(fd, "GET /ping HTTP/1.0\r\n\r\n", 22) == 0 && recv(fd, b, sizeof b, 0) > 0;
  close(fd); return ok;
}
int hls_revive(hls_server *h) {
  pthread_mutex_lock(&h->mu); int fd = h->fd, port = h->port; pthread_mutex_unlock(&h->mu);
  if (fd >= 0 && ping(port)) return 0;
  if (fd >= 0) {                                                  /* a thread ve a troca e fecha o socket antigo */
    pthread_mutex_lock(&h->mu); if (h->fd == fd) h->fd = -1; pthread_mutex_unlock(&h->mu);
    usleep(350000);
  }
  hls_start(h); return h->port != port;
}
int hls_live_url(hls_server *h, char *o, int cap) {
  pthread_mutex_lock(&h->mu); int n = snprintf(o, (size_t)cap, "http://127.0.0.1:%d/%d/live.m3u8", h->port, h->epoch); pthread_mutex_unlock(&h->mu); return n;
}
void hls_reset(hls_server *h) {
  pthread_mutex_lock(&h->mu);
  for (int i = 0; i < h->nseg; i++) seg_unref(h->seg[i]);
  h->nseg = 0; h->next_seq = 0; h->target = 2; h->epoch++;
  pthread_mutex_unlock(&h->mu);
}
void hls_add(hls_server *h, const uint8_t *d, int n, double dur, int disc) {
  seg_t *s = (seg_t *)calloc(1, sizeof *s); uint8_t *p = (uint8_t *)malloc((size_t)n);
  if (!s || !p) { free(s); free(p); return; }
  memcpy(p, d, (size_t)n); s->d = p; s->n = n; s->refs = 1; s->dur = dur; s->disc = disc;
  pthread_mutex_lock(&h->mu);
  if (h->nseg == KEEP) { seg_unref(h->seg[0]); memmove(h->seg, h->seg + 1, (KEEP - 1) * sizeof *h->seg); h->nseg--; }
  s->seq = h->next_seq++; h->seg[h->nseg++] = s;
  int t = (int)(dur + 0.999); if (t > h->target) h->target = t;   /* so cresce: a norma pede valor estavel */
  pthread_mutex_unlock(&h->mu);
}
int hls_ready(hls_server *h) {
  pthread_mutex_lock(&h->mu); double t = 0; for (int i = 0; i < h->nseg; i++) t += h->seg[i]->dur;
  int r = h->nseg >= 3 && t >= 3.0; pthread_mutex_unlock(&h->mu); return r;
}
unsigned hls_last_request_age_ms(hls_server *h) {
  struct timeval now; gettimeofday(&now, NULL);
  pthread_mutex_lock(&h->mu); struct timeval l = h->last_req; pthread_mutex_unlock(&h->mu);
  if (!l.tv_sec) return 0xFFFFFFFFu;
  long ms = (now.tv_sec - l.tv_sec) * 1000 + (now.tv_usec - l.tv_usec) / 1000; return ms < 0 ? 0 : (unsigned)ms;
}
void hls_free(hls_server *h) {
  if (!h) return;
  pthread_mutex_lock(&h->mu); h->fd = -1; pthread_mutex_unlock(&h->mu);
  for (int i = 0; i < 100; i++) { pthread_mutex_lock(&h->mu); int busy = h->clients + h->running; pthread_mutex_unlock(&h->mu); if (!busy) break; usleep(20000); }
  hls_reset(h); pthread_mutex_destroy(&h->mu); free(h);
}
