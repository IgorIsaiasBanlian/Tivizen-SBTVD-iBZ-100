// Protocolo host da Siano (SMS2130) - reconstruido a partir do app Android
// (com.valups.protocol.siano.CommandPacket). Cabecalho de 8 bytes, little-endian:
//   u16 type | u8 src | u8 dst | u16 length (total, com cabecalho) | u16 flags
#ifndef SMS_PROTO_H
#define SMS_PROTO_H
#include <stdint.h>

#define SMS_HDR_LEN 8
#define SMS_HOST_LIB 0x96
#define SMS_HIF_TASK 0x0b

enum {
  SMS_MSG_GET_VERSION_EX_REQ = 0x29c, SMS_MSG_GET_VERSION_EX_RES = 0x29d,
  SMS_MSG_INIT_DEVICE_REQ = 0x242,    SMS_MSG_INIT_DEVICE_RES = 0x243,
  SMS_MSG_DATA_DOWNLOAD_REQ = 0x294,  SMS_MSG_DATA_DOWNLOAD_RES = 0x295,
  SMS_MSG_DATA_VALIDITY_REQ = 0x296,  SMS_MSG_DATA_VALIDITY_RES = 0x297,
  SMS_MSG_SWDOWNLOAD_TRIGGER_REQ = 0x298, SMS_MSG_SWDOWNLOAD_TRIGGER_RES = 0x299,
  SMS_MSG_ISDBT_TUNE_REQ = 0x308,     SMS_MSG_ISDBT_TUNE_RES = 0x309,
  SMS_MSG_ADD_PID_REQ = 0x259,        SMS_MSG_ADD_PID_RES = 0x25a,
  SMS_MSG_REMOVE_PID_REQ = 0x25b,     SMS_MSG_REMOVE_PID_RES = 0x25c,
  SMS_MSG_SET_OUTPUT_MODE_REQ = 0x248,
  SMS_MSG_SIGNAL_DETECTED_IND = 0x33b, SMS_MSG_NO_SIGNAL_IND = 0x33c,
  SMS_MSG_DATA_MSG = 0x2bb            /* payload = pacotes MPEG-TS de 188 bytes */
};

typedef struct {
  uint16_t type; uint8_t src, dst; uint16_t length, flags;
  const uint8_t *payload; int plen;
} sms_msg;

int sms_pack(uint8_t *out, uint16_t type, uint8_t src, uint8_t dst, const uint8_t *pl, int plen);
int sms_make_get_version(uint8_t *out);
int sms_make_init(uint8_t *out);
int sms_make_tune(uint8_t *out, uint32_t freq_hz, uint32_t bw_hz);   /* ISDB-T */
int sms_make_add_pid(uint8_t *out, uint32_t pid);
int sms_make_remove_pid(uint8_t *out, uint32_t pid);
int sms_make_validity(uint8_t *out, uint32_t addr, uint32_t len);
int sms_make_trigger(uint8_t *out, uint32_t addr);

/* Firmware .inp: u32 assinatura | u32 tamanho | u32 endereco | dados[tamanho] */
typedef struct { const uint8_t *data; uint32_t len, addr; int seq; } sms_fw;
#define SMS_FW_CHUNK 240
int sms_fw_open(sms_fw *fw, const uint8_t *file, int filelen);
/* Gera o proximo pacote de download; retorna 0 quando acabou (enviar validity). */
int sms_fw_next(sms_fw *fw, uint8_t *out);

/* Remontagem de mensagens a partir de um fluxo de bytes. */
#define SMS_PARSER_CAP 32768
typedef struct { uint8_t buf[SMS_PARSER_CAP]; int n; } sms_parser;
typedef void (*sms_msg_cb)(const sms_msg *m, void *ctx);
void sms_parser_init(sms_parser *p);
void sms_parser_feed(sms_parser *p, const uint8_t *d, int n, sms_msg_cb cb, void *ctx);
#endif
