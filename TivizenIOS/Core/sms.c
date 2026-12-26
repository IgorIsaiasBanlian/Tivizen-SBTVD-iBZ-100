#include "sms.h"
#include <stdlib.h>
#include <string.h>

#define HOST_LIB 0x96
#define HOST_LIB_INTERNAL 0x97
#define HIF_TASK 0x0b

static void le32(uint8_t *p, uint32_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); p[2] = (uint8_t)(v >> 16); p[3] = (uint8_t)(v >> 24); }
uint32_t sms_le32(const uint8_t *p) { return p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }

static int header(uint8_t *o, int type, int src, int plen) {
  int n = 8 + plen;
  o[0] = (uint8_t)type; o[1] = (uint8_t)(type >> 8); o[2] = (uint8_t)src; o[3] = HIF_TASK;
  o[4] = (uint8_t)n; o[5] = (uint8_t)(n >> 8); o[6] = o[7] = 0;
  return n;
}
int sms_simple(uint8_t *o, int type, int src) { return header(o, type, src, 0); }
int sms_u32(uint8_t *o, int type, int src, const uint32_t *v, int count) {
  for (int i = 0; i < count; i++) le32(o + 8 + 4 * i, v[i]);
  return header(o, type, src, 4 * count);
}
int sms_init_device(uint8_t *o, int step) { uint32_t v = 0; return sms_u32(o, SMS_INIT_DEVICE_REQ, step ? HOST_LIB_INTERNAL : 0, &v, 1); }
int sms_tune_1seg(uint8_t *o, uint32_t hz) {
  uint32_t v[4] = { hz, 2 /* 6 MHz */, 12000000 /* cristal */, 0 };
  return sms_u32(o, SMS_ISDBT_TUNE_REQ, HOST_LIB, v, 4);
}
int sms_data_download(uint8_t *o, uint32_t addr, const uint8_t *d, int n) {
  if (n < 0 || n > SMS_FW_CHUNK) return 0;
  le32(o + 8, addr); memcpy(o + 12, d, (size_t)n);
  return header(o, SMS_DATA_DOWNLOAD_REQ, 0, 4 + n);
}
int sms_data_validity(uint8_t *o, uint32_t addr, uint32_t len) { uint32_t v[3] = { addr, len, 0 }; return sms_u32(o, SMS_DATA_VALIDITY_REQ, 0, v, 3); }
int sms_download_trigger(uint8_t *o, uint32_t addr) { uint32_t v[5] = { addr, 5, 0x400, 0, 4 }; return sms_u32(o, SMS_SWDOWNLOAD_TRIGGER_REQ, 0, v, 5); }

int sms_firmware_open(const uint8_t *f, int n, const uint8_t **data, uint32_t *len, uint32_t *addr) {
  if (!f || n <= 12) return -1;
  *len = sms_le32(f + 4); *addr = sms_le32(f + 8); *data = f + 12;
  return (*len == 0 || *len > (uint32_t)(n - 12)) ? -1 : 0;
}

int sms_stream_init(sms_stream *s) { memset(s, 0, sizeof *s); s->buf = (uint8_t *)malloc(SMS_STREAM_CAP); return s->buf ? 0 : -1; }
void sms_stream_free(sms_stream *s) { free(s->buf); s->buf = NULL; s->n = 0; }
void sms_stream_reset(sms_stream *s) { s->n = 0; s->skipped = 0; }

static int plausible(const uint8_t *h) {      /* faixa de tipos e tamanhos usada pela Siano */
  int type = h[0] | (h[1] << 8), len = h[4] | (h[5] << 8);
  return type >= 500 && type <= 1200 && len >= 8 && len <= SMS_STREAM_CAP;
}
void sms_stream_feed(sms_stream *s, const uint8_t *d, int n, sms_cb cb, void *ctx) {
  while (n > 0) {
    int c = SMS_STREAM_CAP - s->n; if (c > n) c = n;
    memcpy(s->buf + s->n, d, (size_t)c); s->n += c; d += c; n -= c;
    int pos = 0;
    while (s->n - pos >= 8) {
      const uint8_t *h = s->buf + pos;
      if (!plausible(h)) { pos++; s->skipped++; continue; }
      int len = h[4] | (h[5] << 8);
      if (s->n - pos < len) break;
      sms_msg m = { (uint16_t)(h[0] | (h[1] << 8)), (uint16_t)(h[6] | (h[7] << 8)), h[2], h[3], h + 8, len - 8 };
      cb(ctx, &m); pos += len;
    }
    if (pos) { memmove(s->buf, s->buf + pos, (size_t)(s->n - pos)); s->n -= pos; }
  }
}
