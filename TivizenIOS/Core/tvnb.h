// Protocolo "TVNB" dos dongles Tivizen com microcontrolador, reconstruido de
// com.valups.protocol.udp.CommandPacket e com.valups.io.UDPReader/UDPWriter.
//
// Fluxo de bytes = sequencia de quadros com cabecalho no estilo UDP (big-endian):
//   u16 porta_origem | u16 porta_destino | u16 tamanho (inclui estes 8) | u16 0
// seguido do pacote TVNB (big-endian), cujo ultimo byte zera a soma mod 256:
//   0x1f pedido    : tipo ver u16 cmd  u16 param     u16 tam  dados  chk
//   0x3f resposta  : tipo ver u16 cmd  u16 resultado u16 tam  dados  chk
//   0x4f summon    : tipo ver u16 cmd  u32 ip u16 porta_hb u16 porta_cmd u16 porta_av chk
//   0x5f heartbeat : tipo ver u16 cmd  u16 seq chk
//   0xaf video t1  : tipo ver u16 seq  u16 tam  TS chk
//   0xbf video t2  : tipo ver u16 seq  u16 tam  s16 potencia u16 snr u16 ber u16 bateria u16 modo TS chk
#ifndef TVNB_H
#define TVNB_H
#include <stddef.h>
#include <stdint.h>

enum { TVNB_REQUEST = 0x1f, TVNB_RESPONSE = 0x3f, TVNB_SUMMON = 0x4f, TVNB_HEARTBEAT = 0x5f,
       TVNB_AV1 = 0xaf, TVNB_AV2 = 0xbf, TVNB_AV_EMERGENCY = 0xcf, TVNB_AV_ACK = 0xef };

enum { TVNB_CMD_SUMMON = 0x14, TVNB_CMD_RESPAWN = 0x15, TVNB_CMD_HB_TO_DEVICE = 0x16, TVNB_CMD_HB_TO_HOST = 0x17,
       TVNB_CMD_OPEN_SESSION = 0x1e, TVNB_CMD_CLOSE_SESSION = 0x1f, TVNB_CMD_GET_DEV_INFO = 0x28,
       TVNB_CMD_SCAN_1SEG = 0x64, TVNB_CMD_SELECT_1SEG = 0x6e, TVNB_CMD_STOP_1SEG = 0x6f,
       TVNB_CMD_MICROCODE = 0xc9 };

#define TVNB_PORT_DEFAULT 0x244c
#define TVNB_PORT_RESPAWN 0x244a
#define TVNB_MICROCODE_CHUNK 240      /* 0xf0 para "oneseg" */
#define TVNB_MAX_CMD 512              /* maior comando que enviamos, ja com o quadro */

typedef struct {
  uint8_t type, ver;
  uint16_t cmd, param;                /* param = resultado (respostas) ou sequencia (heartbeat) */
  uint16_t seq;
  int16_t inband; uint16_t snr, ber, battery, battery_mode;
  uint32_t ip; uint16_t port_hb, port_cmd, port_av;
  const uint8_t *payload; int plen;
  int checksum_ok;
} tvnb_msg;

/* Montagem; devolvem o tamanho escrito em out (cap >= TVNB_MAX_CMD). framed=1 inclui o cabecalho UDP. */
int tvnb_request(uint8_t *out, int framed, int port, int cmd, int param, const uint8_t *pl, int plen);
int tvnb_heartbeat(uint8_t *out, int framed, int port);
int tvnb_respawn(uint8_t *out, int framed, const tvnb_msg *summon);

/* Interpreta um pacote isolado (sem cabecalho UDP). 0 = invalido. */
int tvnb_parse(const uint8_t *p, int n, tvnb_msg *m);

typedef void (*tvnb_cb)(void *ctx, const tvnb_msg *m);
typedef struct { uint8_t *buf; int n, cap, framed; unsigned skipped; } tvnb_stream;
int  tvnb_stream_init(tvnb_stream *s, int framed);
void tvnb_stream_free(tvnb_stream *s);
void tvnb_stream_reset(tvnb_stream *s);
void tvnb_stream_feed(tvnb_stream *s, const uint8_t *d, int n, tvnb_cb cb, void *ctx);
#endif
