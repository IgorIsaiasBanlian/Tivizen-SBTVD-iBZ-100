#include "dongle.h"
#include "channels.h"
#include "sms.h"
#include "tvnb.h"
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define T_PROBE 1500
#define T_REPLY 2000
#define T_LOCK  5000
#define T_STATS 1000
#define T_NO_TS 3000

typedef enum { OP_NONE, OP_OPEN, OP_INFO, OP_UCODE, OP_STOP, OP_SCAN, OP_SELECT,
               OP_VER, OP_INIT, OP_DOWNLOAD, OP_VALIDITY, OP_TRIGGER, OP_INIT2, OP_TUNE, OP_LOCK } op_t;
static const char *const OP_NAME[] = { "-", "OPEN_SESSION", "GET_DEV_INFO", "MICROCODE", "STOP", "SCAN_1SEG", "SELECT_1SEG",
  "GET_VERSION", "INIT_DEVICE", "DATA_DOWNLOAD", "DATA_VALIDITY", "DOWNLOAD_TRIGGER", "INIT_DEVICE(2)", "ISDBT_TUNE", "travamento" };
static const char *const LINK_NAME[] = { "TVNB com quadros", "TVNB sem quadros", "Siano direto" };

struct dongle {
  dongle_cb cb; void *ctx;
  dongle_link link; int link_known, tried;
  dongle_state st;
  op_t op; uint32_t deadline; int retries;
  uint8_t last[TVNB_MAX_CMD]; int last_n;               /* ultimo comando, para repetir */
  uint32_t now;
  tvnb_stream framed, bare; sms_stream sms;
  const uint8_t *inp; int inp_n;                        /* arquivo de firmware inteiro */
  int chunk;                                            /* bloco em envio */
  uint32_t want_hz, cur_hz; int pending, tune_retry, streaming;
  int dev_streaming;                                    /* o dongle pode estar transmitindo: precisa de STOP */
  int port; int respawned;
  uint32_t t_stats, t_tuned; int ts_seen, pid_fallback;
  dongle_signal sig;
  char info[160];
  int rx_logged, odd_logged, bad_sum; unsigned rx_total;
};

/* ---------- utilidades ---------- */
static void say(dongle *g, const char *fmt, ...) {
  char b[400]; va_list a; va_start(a, fmt); vsnprintf(b, sizeof b, fmt, a); va_end(a);
  if (g->cb.log) g->cb.log(g->ctx, b);
}
static void hex(char *o, int cap, const uint8_t *d, int n) {
  int k = 0; o[0] = 0; for (int i = 0; i < n && k + 6 < cap; i++) k += snprintf(o + k, (size_t)(cap - k), "%02x ", d[i]);
  if (n * 3 + 3 >= cap) snprintf(o + k, (size_t)(cap - k), "..");
}
static void set_state(dongle *g, dongle_state s) { if (g->st != s) { g->st = s; if (g->cb.state) g->cb.state(g->ctx, s); } }
static void arm(dongle *g, op_t op, uint32_t ms, int retries) { g->op = op; g->deadline = g->now + ms; g->retries = retries; }
static void idle(dongle *g) { g->op = OP_NONE; }
static int late(uint32_t now, uint32_t t) { return (int32_t)(now - t) >= 0; }

static void put(dongle *g, const uint8_t *b, int n, int quiet) {
  if (n <= 0) return;
  if (!quiet) { char h[200]; hex(h, sizeof h, b, n); say(g, "TX [%d] %s", n, h); }
  g->cb.write(g->ctx, b, n);
}
/* envia e guarda para repeticao */
static void command(dongle *g, op_t op, uint32_t ms, int retries, const uint8_t *b, int n, int quiet) {
  memcpy(g->last, b, (size_t)n); g->last_n = n; arm(g, op, ms, retries);
  if (!quiet) say(g, "-> %s", OP_NAME[op]);
  put(g, b, n, quiet);
}
static int is_framed(const dongle *g) { return g->link == LINK_TVNB; }
static void tvnb_cmd(dongle *g, op_t op, uint32_t ms, int retries, int cmd, int param, const uint8_t *pl, int n, int quiet) {
  uint8_t b[TVNB_MAX_CMD]; command(g, op, ms, retries, b, tvnb_request(b, is_framed(g), g->port, cmd, param, pl, n), quiet);
}

/* ---------- pronto / sintonia ---------- */
static void begin_tune(dongle *g);
static void ready(dongle *g, const char *why) {
  idle(g); say(g, "Dongle pronto (%s; protocolo: %s).", why, LINK_NAME[g->link]);
  g->t_stats = g->now + T_STATS; set_state(g, DG_READY);
  if (g->pending) begin_tune(g);
}
static void tune_done(dongle *g, int ok) {
  idle(g);
  if (g->pending) { begin_tune(g); return; }
  g->cur_hz = g->want_hz; g->streaming = ok; g->t_tuned = g->now; g->ts_seen = g->pid_fallback = 0;
  if (!ok) { g->sig.percent = -1; g->sig.snr_db = 0; }
  set_state(g, ok ? DG_TUNED : DG_READY);
  if (g->cb.tuned) g->cb.tuned(g->ctx, g->cur_hz, ok);
}
static void send_scan(dongle *g) {
  uint8_t f[4] = { (uint8_t)(g->want_hz >> 24), (uint8_t)(g->want_hz >> 16), (uint8_t)(g->want_hz >> 8), (uint8_t)g->want_hz };
  tvnb_cmd(g, OP_SCAN, T_LOCK, 0, TVNB_CMD_SCAN_1SEG, 1, f, 4, 0);
}
static void send_select(dongle *g) {
  uint8_t f[4] = { (uint8_t)(g->want_hz >> 24), (uint8_t)(g->want_hz >> 16), (uint8_t)(g->want_hz >> 8), (uint8_t)g->want_hz };
  g->dev_streaming = 1; tvnb_cmd(g, OP_SELECT, T_LOCK, 0, TVNB_CMD_SELECT_1SEG, 0x3c0, f, 4, 0);
}
static void begin_tune(dongle *g) {
  g->pending = 0; g->tune_retry = 0; g->streaming = 0;
  set_state(g, DG_TUNING); say(g, "Sintonizando canal %d (%u Hz)", channel_from_freq(g->want_hz), (unsigned)g->want_hz);
  if (g->link == LINK_SMS) { uint8_t b[SMS_MAX_CMD]; command(g, OP_TUNE, T_REPLY, 1, b, sms_tune_1seg(b, g->want_hz), 0); }
  else if (g->dev_streaming) tvnb_cmd(g, OP_STOP, 1000, 0, TVNB_CMD_STOP_1SEG, 0, NULL, 0, 0);
  else send_scan(g);
}

static void stopped(dongle *g) {
  idle(g); g->dev_streaming = 0;
  if (g->pending) begin_tune(g); else if (g->st == DG_TUNING) send_scan(g); else set_state(g, DG_READY);
}

/* ---------- TVNB ---------- */
static void send_microcode(dongle *g) {                          /* blocos numerados a partir de 1; o arquivo vai inteiro */
  int off = (g->chunk - 1) * TVNB_MICROCODE_CHUNK, n = g->inp_n - off; if (n > TVNB_MICROCODE_CHUNK) n = TVNB_MICROCODE_CHUNK; if (n < 0) n = 0;
  tvnb_cmd(g, OP_UCODE, T_REPLY, 2, TVNB_CMD_MICROCODE, g->chunk, g->inp + off, n, 1);
}
static void after_info(dongle *g) {
  if (!g->inp_n) { ready(g, "sem microcodigo para enviar"); return; }
  set_state(g, DG_FIRMWARE); say(g, "Enviando microcodigo ISDB-T (%d bytes)...", g->inp_n); g->chunk = 1; send_microcode(g);
}
static void open_session(dongle *g) { tvnb_cmd(g, OP_OPEN, T_PROBE, 1, TVNB_CMD_OPEN_SESSION, 1, NULL, 0, 0); }

static void clean(char *o, const uint8_t *s, int n) {
  int k = 0; for (int i = 0; i < n && s[i]; i++) if (s[i] >= 0x20 && s[i] < 0x7f) o[k++] = (char)s[i];
  while (k && o[k - 1] == ' ') k--;
  o[k] = 0;
}
static void tvnb_response(dongle *g, const tvnb_msg *m) {
  int ok = m->param == 0;
  if (m->cmd != TVNB_CMD_MICROCODE || !ok) say(g, "RX resposta cmd=0x%x resultado=%d dados=%d%s", m->cmd, m->param, m->plen, m->checksum_ok ? "" : " (checksum nao confere)");
  switch (m->cmd) {
    case TVNB_CMD_OPEN_SESSION:
      if (g->op != OP_OPEN) return;
      if (!ok) say(g, "Dongle recusou a sessao; seguindo mesmo assim.");
      tvnb_cmd(g, OP_INFO, T_REPLY, 1, TVNB_CMD_GET_DEV_INFO, 1, NULL, 0, 0); return;
    case TVNB_CMD_GET_DEV_INFO:
      if (g->op != OP_INFO) return;
      if (ok && m->plen >= 67 && m->payload[0] == 1) {
        const uint8_t *p = m->payload; char name[21], serial[33]; clean(name, p + 15, 20); clean(serial, p + 35, 32);
        snprintf(g->info, sizeof g->info, "%s fw %d.%d.%d hw %d.%d.%d S/N %s", name, p[1], p[2], p[3], p[4], p[5], p[6], serial);
        say(g, "Dongle: %s", g->info);
      }
      after_info(g); return;
    case TVNB_CMD_MICROCODE:
      if (g->op != OP_UCODE) return;
      if (!ok) {
        if (g->chunk == 1) { ready(g, "dongle dispensou o microcodigo"); return; }
        idle(g); say(g, "Dongle recusou o bloco %d do microcodigo.", g->chunk); set_state(g, DG_FAILED); return;
      }
      if (g->chunk * TVNB_MICROCODE_CHUNK > g->inp_n) { ready(g, "microcodigo carregado"); return; }
      g->chunk++; send_microcode(g); return;
    case TVNB_CMD_STOP_1SEG: if (g->op == OP_STOP) stopped(g); return;
    case TVNB_CMD_SCAN_1SEG: if (g->op == OP_SCAN) { if (g->pending || !ok) tune_done(g, 0); else send_select(g); } return;
    case TVNB_CMD_SELECT_1SEG:
      if (g->op != OP_SELECT) return;
      if (!ok && !g->pending && g->tune_retry++ < 1) { send_select(g); return; }
      tune_done(g, ok); return;
    default: return;
  }
}
static void percent(dongle *g) {                                  /* mesma escala do app Android */
  int s = g->sig.snr_db; g->sig.percent = s <= 8 ? 0 : s >= 17 ? 100 : ((s - 9) / 2 + 1) * 20;
  if (g->cb.signal) g->cb.signal(g->ctx, &g->sig);
}
static void media(dongle *g, const uint8_t *d, int n) {
  if (!g->streaming || n <= 0) return;
  if (!g->ts_seen) { g->ts_seen = 1; char h[80]; hex(h, sizeof h, d, n < 20 ? n : 20); say(g, "Primeiros dados de TV (%d bytes): %s", n, h); }
  g->cb.ts(g->ctx, d, n);
}
static void found(dongle *g, dongle_link l) {
  if (g->link_known) return;
  g->link_known = 1;
  if (g->link != l) { g->link = l; idle(g); }
  say(g, "Protocolo reconhecido: %s.", LINK_NAME[l]);
}
static void tvnb_message(dongle *g, const tvnb_msg *m) {
  uint8_t b[TVNB_MAX_CMD];
  switch (m->type) {
    case TVNB_SUMMON:
      if (m->cmd != TVNB_CMD_SUMMON || g->respawned) return;
      g->respawned = 1; if (m->port_cmd) g->port = m->port_cmd;
      say(g, "Dongle se anunciou (portas %d/%d/%d).", m->port_hb, m->port_cmd, m->port_av);
      put(g, b, tvnb_respawn(b, is_framed(g), m), 0);
      if (g->st == DG_PROBING) open_session(g);                   /* o Android tambem reabre a sessao aqui */
      return;
    case TVNB_HEARTBEAT: put(g, b, tvnb_heartbeat(b, is_framed(g), g->port), 1); return;
    case TVNB_RESPONSE: tvnb_response(g, m); return;
    case TVNB_AV2:
      if (!m->checksum_ok && !g->bad_sum) { g->bad_sum = 1; say(g, "Aviso: pacote de video com checksum divergente (ignorado, como no Android)."); }
      g->sig.snr_db = m->snr; g->sig.inband = m->inband; g->sig.ber = m->ber; g->sig.battery = m->battery;
      if (late(g->now, g->t_stats)) { g->t_stats = g->now + T_STATS; percent(g); }
      media(g, m->payload, m->plen); return;
    case TVNB_AV1: media(g, m->payload, m->plen); return;
    default: return;
  }
}
static void on_tvnb(dongle *g, const tvnb_msg *m, dongle_link l) {
  if (g->link_known ? g->link != l : m->type == TVNB_REQUEST) return;    /* eco do nosso pedido nao prova nada */
  if (!g->link_known) {
    found(g, l);
    if (g->op == OP_NONE && m->type == TVNB_RESPONSE && m->cmd == TVNB_CMD_OPEN_SESSION) g->op = OP_OPEN;
    if (g->st == DG_FAILED) set_state(g, DG_PROBING);
  }
  tvnb_message(g, m);
  if (g->st == DG_PROBING && g->op == OP_NONE) open_session(g);          /* o dongle falou primeiro */
}
static void on_framed(void *c, const tvnb_msg *m) { on_tvnb((dongle *)c, m, LINK_TVNB); }
static void on_bare(void *c, const tvnb_msg *m) { on_tvnb((dongle *)c, m, LINK_TVNB_BARE); }

/* ---------- Siano ---------- */
static int fw(dongle *g, const uint8_t **d, uint32_t *len, uint32_t *addr) { return sms_firmware_open(g->inp, g->inp_n, d, len, addr); }
static void sms_cmd(dongle *g, op_t op, uint32_t ms, int n, const uint8_t *b, int quiet) { command(g, op, ms, 1, b, n, quiet); }
static void send_download(dongle *g) {
  const uint8_t *d; uint32_t len, addr, off = (uint32_t)g->chunk * SMS_FW_CHUNK; uint8_t b[SMS_MAX_CMD]; fw(g, &d, &len, &addr);
  if (off >= len) { sms_cmd(g, OP_VALIDITY, T_REPLY, sms_data_validity(b, addr, len), b, 0); return; }
  uint32_t n = len - off; if (n > SMS_FW_CHUNK) n = SMS_FW_CHUNK;
  sms_cmd(g, OP_DOWNLOAD, T_REPLY, sms_data_download(b, addr + off, d + off, (int)n), b, 1);
}
static void on_sms(void *c, const sms_msg *m) {
  dongle *g = (dongle *)c; uint8_t b[SMS_MAX_CMD]; const uint8_t *d; uint32_t len, addr;
  if (g->link_known ? g->link != LINK_SMS : m->type != SMS_GET_VERSION_EX_RES) return;
  if (!g->link_known) found(g, LINK_SMS);
  if (m->type != SMS_DATA_MSG && m->type != SMS_DATA_DOWNLOAD_RES && m->type != SMS_GET_STATISTICS_EX_RES && m->type != SMS_HO_PER_SLICES_IND && m->type != SMS_HO_INBAND_POWER_IND) {
    char h[120]; hex(h, sizeof h, m->payload, m->plen); say(g, "RX msg 0x%03x [%d] %s", m->type, m->plen, h);
  }
  switch (m->type) {
    case SMS_GET_VERSION_EX_RES: {
      if (g->st != DG_PROBING) return;
      char label[35] = ""; if (m->plen > 14) clean(label, m->payload + 14, m->plen - 14 < 34 ? m->plen - 14 : 34);
      snprintf(g->info, sizeof g->info, "Siano \"%s\"", label); say(g, "Versao do sintonizador: %s", label);
      int rom = !strncmp(label, "Rio", 3) || !strncmp(label, "Nov", 3) || !strncmp(label, "Ven", 3) || !strncmp(label, "Mer", 3);
      if (!rom) { ready(g, "firmware ja carregado"); return; }     /* "Rio" etc. = so a ROM: precisa de firmware */
      set_state(g, DG_FIRMWARE);                                    /* "Mer" traz o firmware na ROM: basta iniciar */
      sms_cmd(g, !strncmp(label, "Mer", 3) ? OP_INIT2 : OP_INIT, T_REPLY, sms_init_device(b, !strncmp(label, "Ven", 3)), b, 0); return;
    }
    case SMS_INIT_DEVICE_RES:
      if (g->op == OP_INIT2) { ready(g, "firmware carregado"); return; }
      if (g->op != OP_INIT) return;
      if (fw(g, &d, &len, &addr) < 0) { idle(g); say(g, "Firmware isdbt_rio.inp ausente ou invalido."); set_state(g, DG_FAILED); return; }
      say(g, "Enviando firmware (%u bytes em 0x%x)...", (unsigned)len, (unsigned)addr); g->chunk = 0; send_download(g); return;
    case SMS_DATA_DOWNLOAD_RES: if (g->op == OP_DOWNLOAD) { g->chunk++; send_download(g); } return;
    case SMS_DATA_VALIDITY_RES: if (g->op == OP_VALIDITY) { fw(g, &d, &len, &addr); sms_cmd(g, OP_TRIGGER, T_REPLY, sms_download_trigger(b, addr), b, 0); } return;
    case SMS_SWDOWNLOAD_TRIGGER_RES: if (g->op == OP_TRIGGER) sms_cmd(g, OP_INIT2, 4000, sms_init_device(b, 0), b, 0); return;
    case SMS_ISDBT_TUNE_RES: if (g->op == OP_TUNE) { if (g->pending) tune_done(g, 0); else arm(g, OP_LOCK, T_LOCK, 0); } return;
    case SMS_SIGNAL_DETECTED_IND: if (g->op == OP_TUNE || g->op == OP_LOCK) tune_done(g, 1); return;
    case SMS_NO_SIGNAL_IND: if (g->op == OP_LOCK) tune_done(g, 0); return;
    case SMS_DATA_MSG: if (g->op == OP_LOCK && !g->pending) tune_done(g, 1); media(g, m->payload, m->plen); return;
    case SMS_GET_STATISTICS_EX_RES:                               /* indices do app Android: SNR=6, potencia=8, BER=22 */
      if (m->plen >= 36) {
        g->sig.snr_db = (int)sms_le32(m->payload + 24); g->sig.inband = (int)sms_le32(m->payload + 32);
        g->sig.ber = m->plen >= 92 ? (int)sms_le32(m->payload + 88) : 0; if (g->streaming) percent(g);
      }
      return;
    default: return;
  }
}

/* ---------- deteccao ---------- */
static void start_probe(dongle *g) {
  uint8_t b[SMS_MAX_CMD]; say(g, "Tentando protocolo: %s", LINK_NAME[g->link]); g->port = TVNB_PORT_DEFAULT; g->respawned = 0;
  if (g->link == LINK_SMS) command(g, OP_VER, T_PROBE, 1, b, sms_simple(b, SMS_GET_VERSION_EX_REQ, 0x96), 0); else open_session(g);
}
static void probe_failed(dongle *g) {
  idle(g); say(g, "Sem resposta em %s (%u bytes recebidos ate agora).", LINK_NAME[g->link], g->rx_total);
  if (++g->tried >= LINK_COUNT) { set_state(g, DG_FAILED); say(g, "O dongle nao respondeu a nenhum protocolo conhecido. Envie este log e a captura."); return; }
  g->link = (dongle_link)((g->link + 1) % LINK_COUNT);
  if (g->cb.reopen) g->cb.reopen(g->ctx); else start_probe(g);
}

/* ---------- interface ---------- */
dongle *dongle_new(const dongle_cb *cb, void *ctx) {
  dongle *g = (dongle *)calloc(1, sizeof *g); if (!g) return NULL;
  g->cb = *cb; g->ctx = ctx; g->sig.percent = g->sig.battery = -1; g->port = TVNB_PORT_DEFAULT;
  if (tvnb_stream_init(&g->framed, 1) | tvnb_stream_init(&g->bare, 0) | sms_stream_init(&g->sms)) { dongle_free(g); return NULL; }
  return g;
}
void dongle_free(dongle *g) { if (!g) return; tvnb_stream_free(&g->framed); tvnb_stream_free(&g->bare); sms_stream_free(&g->sms); free(g); }
void dongle_set_firmware(dongle *g, const uint8_t *inp, int n) {
  const uint8_t *d; uint32_t a, b; int ok = sms_firmware_open(inp, n, &d, &a, &b) == 0; g->inp = ok ? inp : NULL; g->inp_n = ok ? n : 0;
}
void dongle_start(dongle *g) { g->link = LINK_TVNB; g->link_known = g->tried = 0; g->rx_total = 0; g->rx_logged = g->odd_logged = g->bad_sum = 0; g->pending = 0; g->info[0] = 0; }
void dongle_opened(dongle *g, uint32_t now) {
  g->now = now; g->streaming = g->dev_streaming = 0; g->cur_hz = 0; g->sig.percent = g->sig.battery = -1;
  tvnb_stream_reset(&g->framed); tvnb_stream_reset(&g->bare); sms_stream_reset(&g->sms);
  set_state(g, DG_PROBING); start_probe(g);
}
void dongle_closed(dongle *g) { idle(g); g->streaming = 0; g->pending = 0; set_state(g, DG_CLOSED); }
void dongle_goodbye(dongle *g) {
  uint8_t b[TVNB_MAX_CMD]; if (g->link == LINK_SMS || !g->link_known || g->st < DG_READY || g->st == DG_FAILED) return;
  if (g->streaming) put(g, b, tvnb_request(b, is_framed(g), g->port, TVNB_CMD_STOP_1SEG, 0, NULL, 0), 0);
  put(g, b, tvnb_request(b, is_framed(g), g->port, TVNB_CMD_CLOSE_SESSION, 1, NULL, 0), 0);
}
void dongle_rx(dongle *g, const uint8_t *d, int n, uint32_t now) {
  if (g->st == DG_CLOSED || n <= 0) return;
  g->now = now; g->rx_total += (unsigned)n;
  if (g->rx_logged < 24 && !g->streaming) { g->rx_logged++; char h[200]; hex(h, sizeof h, d, n); say(g, "RX bruto [%d] %s", n, h); }
  if (!g->link_known || g->link == LINK_TVNB) tvnb_stream_feed(&g->framed, d, n, on_framed, g);
  if (!g->link_known || g->link == LINK_TVNB_BARE) tvnb_stream_feed(&g->bare, d, n, on_bare, g);
  if (!g->link_known || g->link == LINK_SMS) sms_stream_feed(&g->sms, d, n, on_sms, g);
  unsigned sk = g->link == LINK_TVNB ? g->framed.skipped : g->link == LINK_SMS ? g->sms.skipped : g->bare.skipped;
  if (g->link_known && sk > 0 && !g->odd_logged) { g->odd_logged = 1; say(g, "Aviso: %u bytes fora do formato esperado foram pulados.", sk); }
}
void dongle_tick(dongle *g, uint32_t now) {
  g->now = now; if (g->st == DG_CLOSED || g->st == DG_FAILED) return;
  uint8_t b[SMS_MAX_CMD];
  if (g->link == LINK_SMS && g->st >= DG_READY && late(now, g->t_stats)) { g->t_stats = now + T_STATS; put(g, b, sms_simple(b, SMS_GET_STATISTICS_EX_REQ, 0x96), 1); }
  if (g->st == DG_TUNED && !g->ts_seen && !g->pid_fallback && late(now, g->t_tuned + T_NO_TS)) {
    g->pid_fallback = 1; say(g, "Travou no canal, mas nenhum dado de TV chegou em 3 s.");
    if (g->link == LINK_SMS) {                                     /* o Android nao filtra PIDs no 1seg; so tenta se faltar dado */
      static const uint16_t pid[] = { 0x0000, 0x0010, 0x0011, 0x0012, 0x0027, 0x1FC8, 0x0111, 0x0112, 0x0101, 0x0102 };
      for (unsigned i = 0; i < sizeof pid / sizeof *pid; i++) { uint32_t v = pid[i]; put(g, b, sms_u32(b, SMS_ADD_PID_REQ, 0x96, &v, 1), 0); }
    }
  }
  if (g->op == OP_NONE || !late(now, g->deadline)) return;
  if (g->retries > 0) { g->retries--; g->deadline = now + (g->op == OP_OPEN || g->op == OP_VER ? T_PROBE : T_REPLY); say(g, "Repetindo %s", OP_NAME[g->op]); put(g, g->last, g->last_n, 1); return; }
  op_t op = g->op; if (op != OP_OPEN && op != OP_VER) say(g, "Tempo esgotado em %s.", OP_NAME[op]);
  switch (op) {
    case OP_OPEN: case OP_VER: if (g->link_known) { idle(g); if (op == OP_OPEN) tvnb_cmd(g, OP_INFO, T_REPLY, 1, TVNB_CMD_GET_DEV_INFO, 1, NULL, 0, 0); } else probe_failed(g); break;
    case OP_INFO: after_info(g); break;
    case OP_STOP: stopped(g); break;
    case OP_SCAN: case OP_SELECT: case OP_TUNE: case OP_LOCK: tune_done(g, 0); break;
    case OP_UCODE: if (g->chunk == 1) { ready(g, "dongle ignorou o microcodigo"); break; } /* fallthrough */
    default: idle(g); set_state(g, DG_FAILED); break;
  }
}
int dongle_tune(dongle *g, uint32_t hz, uint32_t now) {
  g->now = now; if (g->st < DG_READY || g->st == DG_FAILED) return -1;
  g->want_hz = hz; g->streaming = 0;
  if (g->op != OP_NONE) g->pending = 1; else begin_tune(g);
  return 0;
}
void dongle_stop(dongle *g, uint32_t now) {
  g->now = now; g->pending = 0; if (g->st != DG_TUNED || g->op != OP_NONE) return;
  g->streaming = 0; g->sig.percent = -1;
  if (g->link == LINK_SMS) set_state(g, DG_READY);
  else { set_state(g, DG_READY); tvnb_cmd(g, OP_STOP, 1000, 0, TVNB_CMD_STOP_1SEG, 0, NULL, 0, 0); }
}
dongle_state dongle_get_state(const dongle *g) { return g->st; }
const char *dongle_link_name(const dongle *g) { return g->link_known ? LINK_NAME[g->link] : "desconhecido"; }
const char *dongle_info(const dongle *g) { return g->info; }
