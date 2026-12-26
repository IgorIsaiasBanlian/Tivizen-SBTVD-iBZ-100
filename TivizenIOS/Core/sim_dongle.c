#include "sim_dongle.h"
#include "sms.h"
#include "tvnb.h"
#include <stdlib.h>
#include <string.h>

struct sim_dongle {
  sim_config c; void (*out)(void *, const uint8_t *, int); void *ctx;
  tvnb_stream tv; sms_stream sm;
  uint32_t now, t0, t_hb, t_next; int streaming, opened, announced, fw_loaded, inits;
  uint32_t hz; int64_t sent; unsigned pk; uint16_t seq;
  uint8_t *fw; int fw_n; uint32_t fw_base; const uint8_t *want; int want_n;
  int lock_pending; uint32_t lock_at;
  sim_report r;
};
uint32_t sim_sum(const uint8_t *d, int n) { uint32_t h = 2166136261u; while (n-- > 0) { h ^= *d++; h *= 16777619u; } return h; }

static void emit(sim_dongle *s, const uint8_t *p, int n) {       /* fecha o checksum e, se for o caso, o quadro */
  uint8_t b[4096]; if (n + 9 > (int)sizeof b) return;
  int off = s->c.kind == SIM_TVNB ? 8 : 0; uint8_t sum = 0;
  memcpy(b + off, p, (size_t)n); for (int i = 0; i < n; i++) sum = (uint8_t)(sum + p[i]);
  b[off + n++] = (uint8_t)(0x100 - sum);
  if (off) { b[0] = b[2] = 0x24; b[1] = b[3] = 0x4c; b[4] = (uint8_t)((n + 8) >> 8); b[5] = (uint8_t)(n + 8); b[6] = b[7] = 0; }
  s->out(s->ctx, b, n + off);
}
static void answer(sim_dongle *s, int cmd, int result, const uint8_t *d, int n) {
  uint8_t p[200] = { TVNB_RESPONSE, 0x11, (uint8_t)(cmd >> 8), (uint8_t)cmd, (uint8_t)(result >> 8), (uint8_t)result, (uint8_t)(n >> 8), (uint8_t)n };
  if (n) memcpy(p + 8, d, (size_t)n);
  emit(s, p, 8 + n);
}
static int has_signal(const sim_dongle *s, uint32_t hz) { for (int i = 0; i < 8 && s->c.channels[i]; i++) if (s->c.channels[i] == hz) return 1; return 0; }
static void keep_fw(sim_dongle *s, int off, const uint8_t *d, int n) {
  if (off < 0 || off + n > 400000) return;
  if (!s->fw) s->fw = (uint8_t *)calloc(1, 400000);
  if (!s->fw) return;
  memcpy(s->fw + off, d, (size_t)n); if (off + n > s->fw_n) s->fw_n = off + n;
  s->r.ucode_bytes = s->fw_n;
}
static void go(sim_dongle *s) { s->streaming = 1; s->t0 = s->now; s->sent = 0; }

static void on_tv(void *c, const tvnb_msg *m) {
  sim_dongle *s = (sim_dongle *)c;
  if (m->type == TVNB_HEARTBEAT) { s->r.heartbeats++; return; }
  if (m->type != TVNB_REQUEST || !m->checksum_ok) return;
  uint32_t hz = m->plen >= 4 ? ((uint32_t)m->payload[0] << 24) | ((uint32_t)m->payload[1] << 16) | ((uint32_t)m->payload[2] << 8) | m->payload[3] : 0;
  switch (m->cmd) {
    case TVNB_CMD_OPEN_SESSION: s->opened = 1; s->r.sessions++; answer(s, m->cmd, 0, 0, 0); break;
    case TVNB_CMD_GET_DEV_INFO: {
      uint8_t d[67] = { 1, 1, 0, 9, 1, 0, 0, 0, 0, 0x12, 0x68, 0, 0, 3, 1 }; memcpy(d + 15, "tivizen SIMULADO", 16); memcpy(d + 35, "DEMO-0001", 9);
      answer(s, m->cmd, 0, d, 67); break;
    }
    case TVNB_CMD_MICROCODE:
      keep_fw(s, (m->param - 1) * TVNB_MICROCODE_CHUNK, m->payload, m->plen);
      if (m->plen < TVNB_MICROCODE_CHUNK) s->r.ucode_crc_ok = s->want && s->fw && s->fw_n == s->want_n && !memcmp(s->fw, s->want, (size_t)s->want_n);
      answer(s, m->cmd, 0, 0, 0); break;
    case TVNB_CMD_SCAN_1SEG: s->streaming = 0; answer(s, m->cmd, has_signal(s, hz) ? 0 : 1, 0, 0); break;
    case TVNB_CMD_SELECT_1SEG: { int ok = has_signal(s, hz); s->r.tunes++; answer(s, m->cmd, ok ? 0 : 1, 0, 0); s->hz = hz; if (ok) go(s); break; }
    case TVNB_CMD_STOP_1SEG: s->streaming = 0; s->r.stops++; answer(s, m->cmd, 0, 0, 0); break;
    case TVNB_CMD_CLOSE_SESSION: s->opened = s->streaming = 0; s->r.goodbye++; answer(s, m->cmd, 0, 0, 0); break;
    default: answer(s, m->cmd, 0xFFFF, 0, 0); break;
  }
}
static void sms_out(sim_dongle *s, int type, const uint8_t *d, int n) {
  uint8_t b[2048]; b[0] = (uint8_t)type; b[1] = (uint8_t)(type >> 8); b[2] = 0x0b; b[3] = 0x96; b[4] = (uint8_t)(n + 8); b[5] = (uint8_t)((n + 8) >> 8); b[6] = b[7] = 0;
  if (n) memcpy(b + 8, d, (size_t)n);
  s->out(s->ctx, b, n + 8);
}
static void on_sm(void *c, const sms_msg *m) {
  sim_dongle *s = (sim_dongle *)c; uint8_t z[92] = { 0 };
  switch (m->type) {
    case SMS_GET_VERSION_EX_REQ: { uint8_t v[50] = { 0 }; strcpy((char *)v + 14, s->fw_loaded ? "ISDBT Mobile" : "Rio ROM"); s->r.sessions++; sms_out(s, SMS_GET_VERSION_EX_RES, v, 48); break; }
    case SMS_INIT_DEVICE_REQ: s->inits++; sms_out(s, SMS_INIT_DEVICE_RES, z, 4); break;
    case SMS_DATA_DOWNLOAD_REQ: if (m->plen > 4) { uint32_t a = sms_le32(m->payload); if (!s->fw_n) s->fw_base = a; keep_fw(s, (int)(a - s->fw_base), m->payload + 4, m->plen - 4); } sms_out(s, SMS_DATA_DOWNLOAD_RES, z, 4); break;
    case SMS_DATA_VALIDITY_REQ: s->r.ucode_crc_ok = s->want && s->fw && s->fw_n == s->want_n - 12 && !memcmp(s->fw, s->want + 12, (size_t)s->fw_n); sms_out(s, SMS_DATA_VALIDITY_RES, z, 4); break;
    case SMS_SWDOWNLOAD_TRIGGER_REQ: s->fw_loaded = 1; sms_out(s, SMS_SWDOWNLOAD_TRIGGER_RES, z, 4); break;
    case SMS_ISDBT_TUNE_REQ: s->streaming = 0; s->r.tunes++; s->hz = sms_le32(m->payload); sms_out(s, SMS_ISDBT_TUNE_RES, z, 4); s->lock_pending = 1; s->lock_at = s->now + 200; break;
    case SMS_GET_STATISTICS_EX_REQ: s->r.stats++; z[24] = s->streaming ? 15 : 0; z[32] = 0xC4; z[33] = z[34] = z[35] = 0xFF; sms_out(s, SMS_GET_STATISTICS_EX_RES, z, 92); break;
    default: break;
  }
}

sim_dongle *sim_new(const sim_config *c, void (*out)(void *, const uint8_t *, int), void *ctx) {
  sim_dongle *s = (sim_dongle *)calloc(1, sizeof *s); if (!s) return NULL;
  s->c = *c; s->out = out; s->ctx = ctx;
  if (tvnb_stream_init(&s->tv, c->kind == SIM_TVNB) | sms_stream_init(&s->sm)) { sim_free(s); return NULL; }
  return s;
}
void sim_free(sim_dongle *s) { if (!s) return; tvnb_stream_free(&s->tv); sms_stream_free(&s->sm); free(s->fw); free(s); }
void sim_expect_firmware(sim_dongle *s, const uint8_t *inp, int n) { s->want = inp; s->want_n = n; }
void sim_reopen(sim_dongle *s) { tvnb_stream_reset(&s->tv); sms_stream_reset(&s->sm); s->streaming = s->opened = s->announced = s->lock_pending = 0; }
void sim_get_report(const sim_dongle *s, sim_report *r) { *r = s->r; }
void sim_write(sim_dongle *s, const uint8_t *d, int n) {
  if (s->c.kind == SIM_SMS) sms_stream_feed(&s->sm, d, n, on_sm, s);
  else if (s->c.kind != SIM_MUDO) tvnb_stream_feed(&s->tv, d, n, on_tv, s);
}
void sim_tick(sim_dongle *s, uint32_t now) {
  s->now = now; if (s->c.kind == SIM_MUDO) return;
  int tv = s->c.kind != SIM_SMS;
  if (tv && s->c.summon && !s->announced) { static const uint8_t p[14] = { TVNB_SUMMON, 0x11, 0, TVNB_CMD_SUMMON, 192, 168, 0, 1, 0x24, 0x4b, 0x24, 0x4c, 0x24, 0x4d }; s->announced = 1; emit(s, p, 14); }
  if (tv && s->opened && (int32_t)(now - s->t_hb) >= 0) { static const uint8_t p[6] = { TVNB_HEARTBEAT, 0x11, 0, TVNB_CMD_HB_TO_HOST, 0, 7 }; s->t_hb = now + 1000; emit(s, p, 6); }
  if (s->lock_pending && (int32_t)(now - s->lock_at) >= 0) {
    s->lock_pending = 0; int ok = s->fw_loaded && has_signal(s, s->hz); sms_out(s, ok ? SMS_SIGNAL_DETECTED_IND : SMS_NO_SIGNAL_IND, 0, 0); if (ok) go(s);
  }
  if (!s->streaming || s->c.ts_n < 188 || !s->c.ts_ms) return;
  int total = s->c.ts_n / 188; int64_t due = (int64_t)(now - s->t0) * total / s->c.ts_ms;
  if (due - s->sent > total) s->sent = due - total;                /* ficou suspenso: nao despeja o atraso todo */
  while (s->sent < due) {
    uint8_t p[16 + 188 * 7]; int hdr = tv ? 16 : 0, k = 0;
    while (k < 7 && s->sent < due) {
      const uint8_t *t = s->c.ts + (s->sent % total) * 188; s->sent++; s->pk++;
      if (s->c.loss_every && s->pk % (unsigned)s->c.loss_every == 0) continue;
      memcpy(p + hdr + 188 * k++, t, 188);
    }
    if (!k) continue;
    if (!tv) { sms_out(s, SMS_DATA_MSG, p, 188 * k); continue; }
    int n = 188 * k; uint8_t h[16] = { TVNB_AV2, 0x11, (uint8_t)(s->seq >> 8), (uint8_t)s->seq, (uint8_t)(n >> 8), (uint8_t)n, 0xFF, 0xC4, 0, 15, 0, 0, 0, 80, 0, 0 };
    s->seq++; memcpy(p, h, 16); emit(s, p, 16 + n);
  }
}
