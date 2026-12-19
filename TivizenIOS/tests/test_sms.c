#include "../Core/sms_proto.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static uint8_t *got; static uint32_t got_addr; static int got_len, fw_ok, nmsg;
static void cb(const sms_msg *m, void *c){ (void)c; nmsg++;
  if (m->type == SMS_MSG_DATA_DOWNLOAD_REQ) { uint32_t a = m->payload[0]|(m->payload[1]<<8)|(m->payload[2]<<16)|((uint32_t)m->payload[3]<<24);
    if (!got_len) got_addr = a; memcpy(got + (a - got_addr), m->payload+4, m->plen-4); got_len += m->plen-4; }
  if (m->type == SMS_MSG_DATA_VALIDITY_REQ) fw_ok = 1;
}
int main(int argc, char **argv){
  uint8_t b[512]; int n = sms_make_tune(b, 473142857, 6000000);
  printf("TUNE ch14 (%d bytes):", n); for (int i = 0; i < n; i++) printf(" %02x", b[i]); printf("\n");
  n = sms_make_add_pid(b, 0x1FC8); printf("ADD_PID (%d):", n); for (int i = 0; i < n; i++) printf(" %02x", b[i]); printf("\n");
  n = sms_make_trigger(b, 0x40260); printf("TRIGGER (%d):", n); for (int i = 0; i < n; i++) printf(" %02x", b[i]); printf("\n");
  FILE *f = fopen(argv[1], "rb"); fseek(f,0,SEEK_END); long sz = ftell(f); rewind(f); uint8_t *file = malloc(sz); if (fread(file,1,sz,f)!=(size_t)sz) return 1; fclose(f);
  sms_fw fw; if (sms_fw_open(&fw, file, sz)) { puts("fw_open falhou"); return 1; }
  printf("fw: len=%u addr=0x%x\n", fw.len, fw.addr);
  got = malloc(fw.len); static sms_parser p; sms_parser_init(&p); int pk = 0;
  uint8_t stream[600000]; int sn = 0;
  while ((n = sms_fw_next(&fw, b)) > 0) { memcpy(stream + sn, b, n); sn += n; pk++; }
  n = sms_make_validity(b, fw.addr, fw.len); memcpy(stream+sn, b, n); sn += n;
  for (int i = 0; i < sn; i += 7) sms_parser_feed(&p, stream + i, (sn - i) < 7 ? (sn - i) : 7, cb, 0);   /* fragmentado */
  printf("pacotes de download=%d, mensagens parseadas=%d, validity=%d, bytes=%d\n", pk, nmsg, fw_ok, got_len);
  printf("firmware reconstruido %s\n", (got_len == (int)fw.len && !memcmp(got, file+12, fw.len)) ? "IDENTICO ao .inp" : "DIFERENTE");
  return 0;
}
