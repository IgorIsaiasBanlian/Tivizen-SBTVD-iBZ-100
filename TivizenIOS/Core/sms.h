// Protocolo host do Siano SMS2130, reconstruido de com.valups.protocol.siano.CommandPacket.
// Cabecalho little-endian: u16 tipo | u8 origem | u8 destino | u16 tamanho (com cabecalho) | u16 flags
#ifndef SMS_H
#define SMS_H
#include <stdint.h>

enum { SMS_RF_TUNE_REQ = 0x231, SMS_INIT_DEVICE_REQ = 0x242, SMS_INIT_DEVICE_RES = 0x243,
       SMS_ADD_PID_REQ = 0x259, SMS_ADD_PID_RES = 0x25a, SMS_HO_PER_SLICES_IND = 0x276, SMS_HO_INBAND_POWER_IND = 0x277,
       SMS_GET_STATISTICS_EX_REQ = 0x28d, SMS_GET_STATISTICS_EX_RES = 0x28e,
       SMS_DATA_DOWNLOAD_REQ = 0x294, SMS_DATA_DOWNLOAD_RES = 0x295, SMS_DATA_VALIDITY_REQ = 0x296, SMS_DATA_VALIDITY_RES = 0x297,
       SMS_SWDOWNLOAD_TRIGGER_REQ = 0x298, SMS_SWDOWNLOAD_TRIGGER_RES = 0x299,
       SMS_GET_VERSION_EX_REQ = 0x29c, SMS_GET_VERSION_EX_RES = 0x29d, SMS_DATA_MSG = 0x2bb,
       SMS_ISDBT_TUNE_REQ = 0x308, SMS_ISDBT_TUNE_RES = 0x309,
       SMS_SIGNAL_DETECTED_IND = 0x33b, SMS_NO_SIGNAL_IND = 0x33c };

#define SMS_MAX_CMD 264
#define SMS_FW_CHUNK 240

typedef struct { uint16_t type, flags; uint8_t src, dst; const uint8_t *payload; int plen; } sms_msg;

int sms_simple(uint8_t *out, int type, int src);                                   /* sem dados */
int sms_u32(uint8_t *out, int type, int src, const uint32_t *v, int count);        /* dados = u32 LE */
int sms_init_device(uint8_t *out, int step);
int sms_tune_1seg(uint8_t *out, uint32_t hz);
int sms_data_download(uint8_t *out, uint32_t addr, const uint8_t *d, int n);
int sms_data_validity(uint8_t *out, uint32_t addr, uint32_t len);
int sms_download_trigger(uint8_t *out, uint32_t addr);

/* Arquivo .inp: u32 assinatura | u32 tamanho | u32 endereco | dados */
int sms_firmware_open(const uint8_t *file, int n, const uint8_t **data, uint32_t *len, uint32_t *addr);
uint32_t sms_le32(const uint8_t *p);

typedef void (*sms_cb)(void *ctx, const sms_msg *m);
#define SMS_STREAM_CAP 32768
typedef struct { uint8_t *buf; int n; unsigned skipped; } sms_stream;
int  sms_stream_init(sms_stream *s);
void sms_stream_free(sms_stream *s);
void sms_stream_reset(sms_stream *s);
void sms_stream_feed(sms_stream *s, const uint8_t *d, int n, sms_cb cb, void *ctx);
#endif
