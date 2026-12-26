// Canais UHF do SBTVD (ISDB-Tb), 6 MHz. Mesma formula da engine Android
// (libbrengine.so, CChannelScan): canal = (freq - 473143000) / 6000000 + 14
#ifndef TVZ_CHANNELS_H
#define TVZ_CHANNELS_H
#include <stdint.h>
#define CH_FIRST 14
#define CH_LAST_NOW 51   /* faixa de TV atual (52-69 foi para a telefonia 4G) */
#define CH_LAST_OLD 69
static inline uint32_t channel_freq_hz(int ch) { return 473143000u + (uint32_t)(ch - 14) * 6000000u; }
static inline int channel_from_freq(uint32_t hz) { return (int)((hz - 473143000u) / 6000000u) + 14; }
#endif
