// Demux MPEG-TS (1seg ISDB-T) -> segmentos MPEG-TS "limpos" para HLS.
// - descobre PAT/PMT, escolhe o video H.264 e o audio (AAC ADTS ou AAC LATM/LOAS)
// - converte LATM -> ADTS (o iOS so toca ADTS dentro de HLS)
// - corta segmentos em quadros IDR (~2 s) e reescreve PAT/PMT/PIDs
#ifndef TS_HLS_H
#define TS_HLS_H
#include <stdint.h>

typedef struct tvz_ts tvz_ts;
typedef struct {
  void (*on_pids)(void *ctx, int pmt_pid, int video_pid, int audio_pid, int pcr_pid);
  void (*on_segment)(void *ctx, const uint8_t *data, int len, double duration);
  void *ctx;
} tvz_ts_cb;

tvz_ts *tvz_ts_new(const tvz_ts_cb *cb);
void    tvz_ts_free(tvz_ts *t);
void    tvz_ts_reset(tvz_ts *t);                       /* ao trocar de canal */
void    tvz_ts_feed(tvz_ts *t, const uint8_t *d, int n);
int     tvz_ts_has_service(const tvz_ts *t);           /* PMT com video lido */
void    tvz_ts_info(const tvz_ts *t, int *video, int *audio, int *atype, int *packets);

/* Exposto para teste: LATM/LOAS -> ADTS. Retorna bytes escritos em out. */
typedef struct { int valid, aot, sfi, chan; } latm_state;
int latm_to_adts(latm_state *st, const uint8_t *in, int len, uint8_t *out, int outcap);
#endif
