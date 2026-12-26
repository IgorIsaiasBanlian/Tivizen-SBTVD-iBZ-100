#include "tvnb.h"
#include <stdlib.h>
#include <string.h>

#define STREAM_CAP (65535 + 8)

static void be16(uint8_t *p, unsigned v) { p[0] = (uint8_t)(v >> 8); p[1] = (uint8_t)v; }
static void be32(uint8_t *p, uint32_t v) { be16(p, v >> 16); be16(p + 2, v & 0xffff); }
static unsigned rd16(const uint8_t *p) { return ((unsigned)p[0] << 8) | p[1]; }

static int finish(uint8_t *out, int framed, int port, int n) {   /* n = bytes do pacote sem checksum */
  uint8_t *p = out + (framed ? 8 : 0), sum = 0;
  for (int i = 0; i < n; i++) sum = (uint8_t)(sum + p[i]);
  p[n++] = (uint8_t)(0x100 - sum);
  if (!framed) return n;
  be16(out, (unsigned)port); be16(out + 2, (unsigned)port); be16(out + 4, (unsigned)n + 8); be16(out + 6, 0);
  return n + 8;
}
int tvnb_request(uint8_t *out, int framed, int port, int cmd, int param, const uint8_t *pl, int plen) {
  if (plen < 0 || plen > TVNB_MAX_CMD - 17) return 0;
  uint8_t *p = out + (framed ? 8 : 0);
  p[0] = TVNB_REQUEST; p[1] = 0x11;
  be16(p + 2, (unsigned)cmd); be16(p + 4, (unsigned)param); be16(p + 6, (unsigned)plen);
  if (plen > 0) memcpy(p + 8, pl, (size_t)plen);
  return finish(out, framed, port, 8 + plen);
}
int tvnb_heartbeat(uint8_t *out, int framed, int port) {
  /* O app Android sempre responde com sequencia 0 (grava o numero no campo errado); igual aqui. */
  uint8_t *p = out + (framed ? 8 : 0);
  p[0] = TVNB_HEARTBEAT; p[1] = 0x11; be16(p + 2, TVNB_CMD_HB_TO_DEVICE); be16(p + 4, 0);
  return finish(out, framed, port, 6);
}
int tvnb_respawn(uint8_t *out, int framed, const tvnb_msg *s) {
  uint8_t *p = out + (framed ? 8 : 0);
  p[0] = TVNB_SUMMON; p[1] = 0x11; be16(p + 2, TVNB_CMD_RESPAWN); be32(p + 4, s->ip);
  be16(p + 8, s->port_hb); be16(p + 10, s->port_cmd); be16(p + 12, s->port_av);
  return finish(out, framed, TVNB_PORT_RESPAWN, 14);
}

static int known_type(int t) {
  return t == TVNB_REQUEST || t == TVNB_RESPONSE || t == TVNB_SUMMON || t == TVNB_HEARTBEAT ||
         t == TVNB_AV1 || t == TVNB_AV2 || t == TVNB_AV_EMERGENCY || t == TVNB_AV_ACK;
}
/* Tamanho total pelo cabecalho; 0 = faltam bytes, -1 = nao e um pacote TVNB. */
static int packet_len(const uint8_t *p, int n) {
  if (n < 2) return 0;
  if (!known_type(p[0]) || (p[1] >> 4) == 0 || (p[1] >> 4) > 3) return -1;
  switch (p[0]) {
    case TVNB_SUMMON: return 15;
    case TVNB_HEARTBEAT: return 7;
    case TVNB_AV_ACK: return 5;
    case TVNB_AV1: case TVNB_AV_EMERGENCY: return n < 6 ? 0 : 6 + (int)rd16(p + 4) + 1;
    case TVNB_AV2: return n < 6 ? 0 : 16 + (int)rd16(p + 4) + 1;
    default: return n < 8 ? 0 : 8 + (int)rd16(p + 6) + 1;
  }
}

int tvnb_parse(const uint8_t *p, int n, tvnb_msg *m) {
  static const uint8_t none = 0;
  memset(m, 0, sizeof *m); m->payload = &none;
  if (n < 2 || !known_type(p[0])) return 0;
  m->type = p[0]; m->ver = p[1];
  int off = 0, want = 0;
  switch (p[0]) {
    case TVNB_REQUEST: case TVNB_RESPONSE:
      if (n < 8) return 0;
      m->cmd = (uint16_t)rd16(p + 2); m->param = (uint16_t)rd16(p + 4); want = (int)rd16(p + 6); off = 8; break;
    case TVNB_SUMMON:
      if (n < 14) return 0;
      m->cmd = (uint16_t)rd16(p + 2); m->ip = ((uint32_t)rd16(p + 4) << 16) | rd16(p + 6);
      m->port_hb = (uint16_t)rd16(p + 8); m->port_cmd = (uint16_t)rd16(p + 10); m->port_av = (uint16_t)rd16(p + 12); off = 14; break;
    case TVNB_HEARTBEAT:
      if (n < 6) return 0;
      m->cmd = (uint16_t)rd16(p + 2); m->param = (uint16_t)rd16(p + 4); off = 6; break;
    case TVNB_AV2:
      if (n < 16) return 0;
      m->seq = (uint16_t)rd16(p + 2); want = (int)rd16(p + 4);
      m->inband = (int16_t)rd16(p + 6); m->snr = (uint16_t)rd16(p + 8); m->ber = (uint16_t)rd16(p + 10);
      m->battery = (uint16_t)rd16(p + 12); m->battery_mode = (uint16_t)rd16(p + 14); off = 16; break;
    case TVNB_AV1: case TVNB_AV_EMERGENCY:
      if (n < 6) return 0;
      m->seq = (uint16_t)rd16(p + 2); want = (int)rd16(p + 4); off = 6; break;
    default:
      if (n < 4) return 0;
      m->seq = (uint16_t)rd16(p + 2); return 1;
  }
  if (want > n - off) want = n - off;      /* nunca ler alem do que chegou */
  m->payload = p + off; m->plen = want;
  if (off + want < n) {
    uint8_t sum = 0; for (int i = 0; i <= off + want; i++) sum = (uint8_t)(sum + p[i]);
    m->checksum_ok = sum == 0;
  }
  return 1;
}

int tvnb_stream_init(tvnb_stream *s, int framed) {
  memset(s, 0, sizeof *s); s->framed = framed; s->cap = STREAM_CAP;
  s->buf = (uint8_t *)malloc(STREAM_CAP); return s->buf ? 0 : -1;
}
void tvnb_stream_free(tvnb_stream *s) { free(s->buf); s->buf = NULL; s->n = 0; }
void tvnb_stream_reset(tvnb_stream *s) { s->n = 0; s->skipped = 0; }

void tvnb_stream_feed(tvnb_stream *s, const uint8_t *d, int n, tvnb_cb cb, void *ctx) {
  while (n > 0) {
    int c = s->cap - s->n; if (c > n) c = n;
    memcpy(s->buf + s->n, d, (size_t)c); s->n += c; d += c; n -= c;
    int pos = 0;
    for (;;) {
      const uint8_t *p = s->buf + pos; int left = s->n - pos, total, off;
      if (s->framed) {
        if (left < 8) break;
        total = (int)rd16(p + 4); off = 8;
        if (total < 8 + 3) { pos++; s->skipped++; continue; }
        if (left >= 10 && packet_len(p + 8, 2) < 0) { pos++; s->skipped++; continue; }
      } else {
        off = 0; total = packet_len(p, left);
        if (total < 0) { pos++; s->skipped++; continue; }
        if (total == 0) break;
      }
      if (left < total) break;
      tvnb_msg m;
      if (tvnb_parse(p + off, total - off, &m)) cb(ctx, &m); else s->skipped++;
      pos += total;
    }
    if (pos) { memmove(s->buf, s->buf + pos, (size_t)(s->n - pos)); s->n -= pos; }
    else if (s->n == s->cap) { memmove(s->buf, s->buf + 1, (size_t)(--s->n)); s->skipped++; }
  }
}
