// Transmissao ao vivo com dongle simulado: imprime a URL HLS e roda por N segundos.
// Uso: test_live firmware.inp demo.ts segundos   (depois: ffplay URL)
#include "../Core/channels.h"
#include "../Core/dongle.h"
#include "../Core/hls_server.h"
#include "../Core/sim_dongle.h"
#include "../Core/ts_hls.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <unistd.h>
static dongle *g; static sim_dongle *sim; static ts_hls *ts; static hls_server *h; static uint32_t now;
static uint32_t ms(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return (uint32_t)(t.tv_sec * 1000 + t.tv_nsec / 1000000); }
static void w(void *c, const uint8_t *d, int n) { (void)c; sim_write(sim, d, n); }
static uint8_t q[1 << 20]; static int qn;
static void out(void *c, const uint8_t *d, int n) { (void)c; if (qn + n <= (int)sizeof q) { memcpy(q + qn, d, (size_t)n); qn += n; } }
static void pump(void) { static uint8_t b[1 << 20]; while (qn) { int n = qn; memcpy(b, q, (size_t)n); qn = 0; dongle_rx(g, b, n, now); } }
static void lg(void *c, const char *l) { (void)c; fprintf(stderr, "%s\n", l); }
static void st(void *c, dongle_state s) { (void)c; if (s == DG_READY) dongle_tune(g, channel_freq_hz(20), now); }
static void tu(void *c, uint32_t hz, int ok) { (void)c; (void)hz; if (ok) { ts_hls_reset(ts); hls_reset(h); char u[100]; hls_live_url(h, u, 100); printf("%s\n", u); fflush(stdout); } }
static void data(void *c, const uint8_t *d, int n) { (void)c; ts_hls_feed(ts, d, n); }
static void ro(void *c) { (void)c; }
static void seg(void *c, const uint8_t *d, int n, double dur, int disc) { (void)c; hls_add(h, d, n, dur, disc); }
static uint8_t *load(const char *p, int *n) { FILE *f = fopen(p, "rb"); if (!f) exit(2); fseek(f, 0, SEEK_END); *n = (int)ftell(f); rewind(f); uint8_t *b = malloc((size_t)*n); if (fread(b, 1, (size_t)*n, f) != (size_t)*n) exit(2); fclose(f); return b; }
int main(int ac, char **av) {
  if (ac < 4) return 2;
  int fn, tn; uint8_t *fw = load(av[1], &fn), *t = load(av[2], &tn);
  static const dongle_cb cb = { w, lg, st, tu, 0, data, ro }; static const ts_hls_cb tc = { 0, 0, 0, seg };
  sim_config sc = { SIM_TVNB, t, tn, 20000, { channel_freq_hz(20) }, 0, 0 };
  h = hls_new(); if (hls_start(h)) return 3;
  ts = ts_hls_new(&tc, 0); g = dongle_new(&cb, 0); sim = sim_new(&sc, out, 0); dongle_set_firmware(g, fw, fn);
  uint32_t t0 = now = ms(); int limit = atoi(av[3]) * 1000, revived = 0; dongle_start(g); dongle_opened(g, now);
  while ((int)(now - t0) < limit) {
    usleep(50000); now = ms(); sim_tick(sim, now); pump(); dongle_tick(g, now); pump();
    if (!revived && (int)(now - t0) > limit / 2) { revived = 1; fprintf(stderr, "revive: mudou=%d\n", hls_revive(h)); }
  }
  hls_free(h); ts_hls_free(ts); dongle_free(g); sim_free(sim); free(fw); free(t); return 0;
}
