// Servidor HTTP minimo em 127.0.0.1 com uma playlist HLS ao vivo em memoria (e gravacoes em .ts).
#ifndef HLS_SERVER_H
#define HLS_SERVER_H
#include <stdint.h>
typedef struct hls_server hls_server;
hls_server *hls_new(void);
void hls_free(hls_server *h);
int  hls_start(hls_server *h);                     /* 0 = ok; pode ser chamado de novo */
/* Confere se o socket ainda atende (o iOS derruba sockets de app suspenso) e reabre se preciso.
   Devolve 1 se a porta mudou: o player precisa ser recriado com a nova URL. */
int  hls_revive(hls_server *h);
int  hls_live_url(hls_server *h, char *out, int cap);
void hls_reset(hls_server *h);                     /* nova transmissao: URL nova, lista vazia */
void hls_add(hls_server *h, const uint8_t *d, int n, double dur, int discontinuity);
int  hls_ready(hls_server *h);                     /* ha segmentos suficientes para o player comecar */
unsigned hls_last_request_age_ms(hls_server *h);   /* ha quanto tempo o player pediu algo */
#endif
