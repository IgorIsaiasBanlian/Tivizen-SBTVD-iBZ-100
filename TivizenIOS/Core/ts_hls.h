// MPEG-TS do 1seg (ISDB-Tb) -> segmentos MPEG-TS prontos para HLS no iOS.
//  * acha o servico mesmo sem PAT (no 1seg a PMT vem nos PIDs fixos 0x1FC8-0x1FCF)
//  * converte audio LATM/LOAS em ADTS, quadro a quadro
//  * cada segmento comeca em quadro-chave, com SPS/PPS e audio alinhado ao video pelo PTS
//  * descarta quadros danificados por perda de pacotes e sinaliza descontinuidades
//  * extrai nome da emissora, canal virtual e programa atual/seguinte
#ifndef TS_HLS_H
#define TS_HLS_H
#include <stdint.h>
#include "psi.h"

typedef struct ts_hls ts_hls;
typedef struct {
  void (*service)(void *ctx, const psi_pmt *pmt);
  void (*name)(void *ctx, const char *name, int remote_key);       /* remote_key 0 = desconhecida */
  void (*event)(void *ctx, const psi_event *ev);
  void (*segment)(void *ctx, const uint8_t *d, int n, double duration, int discontinuity);
} ts_hls_cb;
typedef struct {
  unsigned packets, lost, scrambled, resyncs, bad_aus, video_aus, audio_frames, segments;
  int vpid, apid, atype, service_id;
} ts_hls_stats;

ts_hls *ts_hls_new(const ts_hls_cb *cb, void *ctx);
void ts_hls_free(ts_hls *t);
void ts_hls_reset(ts_hls *t);                                       /* ao trocar de canal */
void ts_hls_feed(ts_hls *t, const uint8_t *d, int n);
void ts_hls_get_stats(const ts_hls *t, ts_hls_stats *s);
int  ts_hls_has_service(const ts_hls *t);
#endif
