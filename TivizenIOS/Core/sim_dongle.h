// Dongle simulado: responde aos mesmos protocolos do iBZ-100. Usado nos testes e no "modo demonstracao",
// que exercita no iPhone todo o caminho (protocolo, video, player) sem o aparelho.
#ifndef SIM_DONGLE_H
#define SIM_DONGLE_H
#include <stdint.h>
typedef enum { SIM_TVNB, SIM_TVNB_BARE, SIM_SMS, SIM_MUDO } sim_kind;
typedef struct {
  sim_kind kind;
  const uint8_t *ts; int ts_n; uint32_t ts_ms;   /* clipe MPEG-TS e sua duracao; toca em repeticao */
  uint32_t channels[8];                          /* frequencias com sinal (0 = fim) */
  int summon;                                    /* anuncia-se sozinho ao abrir */
  int loss_every;                                /* descarta 1 pacote TS a cada N (0 = nunca) */
} sim_config;
typedef struct {
  int sessions, ucode_bytes, ucode_crc_ok, tunes, stops, heartbeats, stats, goodbye;
} sim_report;
typedef struct sim_dongle sim_dongle;
sim_dongle *sim_new(const sim_config *c, void (*out)(void *ctx, const uint8_t *d, int n), void *ctx);
void sim_free(sim_dongle *s);
void sim_reopen(sim_dongle *s);                  /* a sessao foi fechada e reaberta */
void sim_write(sim_dongle *s, const uint8_t *d, int n);
void sim_tick(sim_dongle *s, uint32_t now_ms);
void sim_get_report(const sim_dongle *s, sim_report *r);
uint32_t sim_sum(const uint8_t *d, int n);
void sim_expect_firmware(sim_dongle *s, const uint8_t *inp, int n);
#endif
