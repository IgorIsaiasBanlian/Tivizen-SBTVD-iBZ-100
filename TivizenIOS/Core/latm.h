// AAC em LATM/LOAS (audio do 1seg) -> ADTS (o que o iOS aceita dentro de HLS).
#ifndef LATM_H
#define LATM_H
#include <stdint.h>
typedef struct {
  int valid, aot, sfi, chan;          /* parametros do nucleo AAC (o SBR/PS fica implicito) */
  int subframes, other_bits;
} latm_ctx;
typedef void (*latm_frame_cb)(void *ctx, const uint8_t *adts, int n);

int latm_sample_rate(int sfi);
/* Um AudioMuxElement (sem o cabecalho LOAS). Devolve quantos quadros AAC sairam. */
int latm_mux_element(latm_ctx *c, const uint8_t *in, int len, latm_frame_cb cb, void *ctx);
/* Tamanho do quadro LOAS em p (>=3 bytes disponiveis) ou -1 se nao houver sincronismo. */
int loas_frame_len(const uint8_t *p);
/* Tamanho do quadro ADTS em p (>=7 bytes disponiveis) ou -1. */
int adts_frame_len(const uint8_t *p);
#endif
