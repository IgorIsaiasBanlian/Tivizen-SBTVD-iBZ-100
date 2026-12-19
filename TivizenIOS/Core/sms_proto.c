#include "sms_proto.h"
#include <string.h>

static void le16(uint8_t *p, uint32_t v){p[0]=v;p[1]=v>>8;}
static void le32(uint8_t *p, uint32_t v){p[0]=v;p[1]=v>>8;p[2]=v>>16;p[3]=v>>24;}

int sms_pack(uint8_t *out, uint16_t type, uint8_t src, uint8_t dst, const uint8_t *pl, int plen){
  le16(out, type); out[2]=src; out[3]=dst; le16(out+4, SMS_HDR_LEN+plen); le16(out+6, 0);
  if (plen>0) memcpy(out+SMS_HDR_LEN, pl, plen);
  return SMS_HDR_LEN+plen;
}
int sms_make_get_version(uint8_t *o){ return sms_pack(o, SMS_MSG_GET_VERSION_EX_REQ, SMS_HOST_LIB, SMS_HIF_TASK, 0, 0); }
int sms_make_init(uint8_t *o){ uint8_t p[4]={0}; return sms_pack(o, SMS_MSG_INIT_DEVICE_REQ, 0, SMS_HIF_TASK, p, 4); }
int sms_make_tune(uint8_t *o, uint32_t f, uint32_t bw){
  uint8_t p[16]; uint32_t code = (bw==7000000)?1:(bw==6000000)?2:(bw==5000000)?3:0;
  le32(p,f); le32(p+4,code); le32(p+8,12000000); le32(p+12,0);
  return sms_pack(o, SMS_MSG_ISDBT_TUNE_REQ, SMS_HOST_LIB, SMS_HIF_TASK, p, 16);
}
int sms_make_add_pid(uint8_t *o, uint32_t pid){ uint8_t p[4]; le32(p,pid); return sms_pack(o, SMS_MSG_ADD_PID_REQ, SMS_HOST_LIB, SMS_HIF_TASK, p, 4); }
int sms_make_remove_pid(uint8_t *o, uint32_t pid){ uint8_t p[4]; le32(p,pid); return sms_pack(o, SMS_MSG_REMOVE_PID_REQ, SMS_HOST_LIB, SMS_HIF_TASK, p, 4); }
int sms_make_validity(uint8_t *o, uint32_t a, uint32_t l){ uint8_t p[12]; le32(p,a); le32(p+4,l); le32(p+8,0); return sms_pack(o, SMS_MSG_DATA_VALIDITY_REQ, 0, SMS_HIF_TASK, p, 12); }
int sms_make_trigger(uint8_t *o, uint32_t a){ uint8_t p[20]; le32(p,a); le32(p+4,5); le32(p+8,0x400); le32(p+12,0); le32(p+16,4); return sms_pack(o, SMS_MSG_SWDOWNLOAD_TRIGGER_REQ, 0, SMS_HIF_TASK, p, 20); }

static uint32_t rd32(const uint8_t *p){ return p[0]|(p[1]<<8)|(p[2]<<16)|((uint32_t)p[3]<<24); }

int sms_fw_open(sms_fw *fw, const uint8_t *f, int n){
  if (n < 12) return -1;
  fw->len = rd32(f+4); fw->addr = rd32(f+8);
  if ((int)fw->len + 12 > n) return -1;
  fw->data = f+12; fw->seq = 0; return 0;
}
int sms_fw_next(sms_fw *fw, uint8_t *out){
  uint32_t off = (uint32_t)fw->seq * SMS_FW_CHUNK;
  if (off >= fw->len) return 0;
  uint32_t n = fw->len - off; if (n > SMS_FW_CHUNK) n = SMS_FW_CHUNK;
  uint8_t tmp[4+SMS_FW_CHUNK]; le32(tmp, fw->addr + off); memcpy(tmp+4, fw->data+off, n);
  fw->seq++;
  return sms_pack(out, SMS_MSG_DATA_DOWNLOAD_REQ, 0, SMS_HIF_TASK, tmp, 4+n);
}

void sms_parser_init(sms_parser *p){ p->n = 0; }
void sms_parser_feed(sms_parser *p, const uint8_t *d, int n, sms_msg_cb cb, void *ctx){
  while (n > 0) {
    int room = SMS_PARSER_CAP - p->n; int c = n < room ? n : room;
    memcpy(p->buf + p->n, d, c); p->n += c; d += c; n -= c;
    int pos = 0;
    while (p->n - pos >= SMS_HDR_LEN) {
      const uint8_t *h = p->buf + pos;
      int len = h[4] | (h[5]<<8);
      if (len < SMS_HDR_LEN || len > SMS_PARSER_CAP) { pos++; continue; }   /* ressincroniza */
      if (p->n - pos < len) break;
      sms_msg m = { (uint16_t)(h[0]|(h[1]<<8)), h[2], h[3], (uint16_t)len, (uint16_t)(h[6]|(h[7]<<8)), h+SMS_HDR_LEN, len-SMS_HDR_LEN };
      cb(&m, ctx); pos += len;
    }
    if (pos) { memmove(p->buf, p->buf+pos, p->n-pos); p->n -= pos; }
    if (p->n == SMS_PARSER_CAP && c == 0) p->n = 0;
  }
}
