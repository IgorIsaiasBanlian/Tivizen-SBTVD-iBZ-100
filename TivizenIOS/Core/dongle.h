// Maquina de estados do dongle, independente de iOS: recebe bytes, devolve bytes e eventos.
// Descobre sozinha qual protocolo o dongle fala:
//   TVNB em quadros "UDP" (com.valups.usbhost.AndroidUsbReceiver)  - o mais provavel no iBZ-100
//   TVNB sem quadros                                               - variante possivel no conector de 30 pinos
//   Siano direto (com.valups.usbhost.AndroidUsbSianoReceiver)      - se o microcontrolador so repassar
#ifndef DONGLE_H
#define DONGLE_H
#include <stdint.h>

typedef enum { LINK_TVNB, LINK_TVNB_BARE, LINK_SMS, LINK_COUNT } dongle_link;
typedef enum { DG_CLOSED, DG_PROBING, DG_FIRMWARE, DG_READY, DG_TUNING, DG_TUNED, DG_FAILED } dongle_state;
typedef struct {
  int snr_db, inband, ber, percent;        /* percent: 0-100, -1 = sem medida */
  int battery;                             /* valor cru informado pelo dongle, -1 = nao informado */
} dongle_signal;

typedef struct {
  void (*write)(void *ctx, const uint8_t *d, int n);
  void (*log)(void *ctx, const char *line);
  void (*state)(void *ctx, dongle_state s);
  void (*tuned)(void *ctx, uint32_t hz, int ok);          /* resultado de dongle_tune */
  void (*signal)(void *ctx, const dongle_signal *s);
  void (*ts)(void *ctx, const uint8_t *d, int n);
  void (*reopen)(void *ctx);                              /* feche e reabra a sessao; depois dongle_opened() */
} dongle_cb;

typedef struct dongle dongle;
dongle *dongle_new(const dongle_cb *cb, void *ctx);
void dongle_free(dongle *g);
void dongle_set_firmware(dongle *g, const uint8_t *inp, int n);   /* a memoria precisa continuar valida */
void dongle_start(dongle *g);                             /* zera a deteccao; chame antes da 1a dongle_opened */
void dongle_opened(dongle *g, uint32_t now_ms);           /* sessao aberta: comeca/continua a deteccao */
void dongle_closed(dongle *g);                            /* sessao caiu */
void dongle_goodbye(dongle *g);                           /* encerra com educacao antes de fechar a sessao */
/* Nao chame dongle_rx de dentro do callback write: enfileire e entregue depois. */
void dongle_rx(dongle *g, const uint8_t *d, int n, uint32_t now_ms);
void dongle_tick(dongle *g, uint32_t now_ms);             /* chame a cada ~100 ms */
int  dongle_tune(dongle *g, uint32_t hz, uint32_t now_ms);/* 0 = aceito */
void dongle_stop(dongle *g, uint32_t now_ms);
dongle_state dongle_get_state(const dongle *g);
const char *dongle_link_name(const dongle *g);
const char *dongle_info(const dongle *g);                 /* modelo/versao informados pelo dongle */
#endif
