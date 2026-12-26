// Testes do nucleo (sem iOS). Uso: test_core firmware.inp demo.ts pasta_de_saida
#include "../Core/channels.h"
#include "../Core/dongle.h"
#include "../Core/latm.h"
#include "../Core/sim_dongle.h"
#include "../Core/sms.h"
#include "../Core/ts_hls.h"
#include "../Core/tvnb.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int fails, checks;
#define CHECK(c, ...) do { checks++; if (!(c)) { fails++; printf("  FALHOU (%s:%d) ", __FILE__, __LINE__); printf(__VA_ARGS__); printf("\n"); } } while (0)
static uint8_t *load(const char *p, int *n) { FILE *f = fopen(p, "rb"); if (!f) { perror(p); exit(2); } fseek(f, 0, SEEK_END); *n = (int)ftell(f); rewind(f); uint8_t *b = malloc((size_t)*n); if (fread(b, 1, (size_t)*n, f) != (size_t)*n) exit(2); fclose(f); return b; }

/* ---------- bytes esperados, calculados a mao a partir do smali ---------- */
static void same(const char *what, const uint8_t *b, int n, const char *hex) {
  char h[1200] = ""; for (int i = 0; i < n; i++) sprintf(h + 2 * i, "%02x", b[i]);
  CHECK(!strcmp(h, hex), "%s: %s != %s", what, h, hex);
}
static void test_bytes(void) {
  uint8_t b[TVNB_MAX_CMD], f[4] = { 0x1c, 0x33, 0x96, 0xd8 };
  CHECK(channel_freq_hz(14) == 473143000 && channel_from_freq(channel_freq_hz(51)) == 51, "frequencias");
  same("OPEN_SESSION", b, tvnb_request(b, 1, 0x244c, 0x1e, 1, 0, 0), "244c244c001100001f11001e00010000b1");
  same("GET_DEV_INFO", b, tvnb_request(b, 0, 0, 0x28, 1, 0, 0), "1f11002800010000a7");
  same("SELECT_1SEG", b, tvnb_request(b, 1, 0x244c, 0x6e, 0x3c0, f, 4), "244c244c001500001f11006e03c000041c3396d8de");
  same("heartbeat", b, tvnb_heartbeat(b, 0, 0), "5f11001600007a");
  same("TUNE", b, sms_tune_1seg(b, 473143000), "0803960b18000000d896331c02000000001bb70000000000");
  same("GET_VERSION", b, sms_simple(b, SMS_GET_VERSION_EX_REQ, 0x96), "9c02960b08000000");
  same("TRIGGER", b, sms_download_trigger(b, 0x40260), "9802000b1c0000006002040005000000000400000000000004000000");
}

/* ---------- dongle + simulador + video ---------- */
typedef struct {
  dongle *g; sim_dongle *sim; ts_hls *ts; uint32_t now;
  uint8_t *q; int qn, qcap; int frag;
  int tuned_ok, tuned_fail, reopen, segs, disc, sig, pct; double dur; char name[160]; int key; psi_event ev[2]; const char *out; int verbose;
} rig;
static void r_write(void *c, const uint8_t *d, int n) { rig *r = c; while (n > 0) { int k = r->frag ? 1 + rand() % r->frag : n; if (k > n) k = n; sim_write(r->sim, d, k); d += k; n -= k; } }
static void r_out(void *c, const uint8_t *d, int n) { rig *r = c; if (r->qn + n > r->qcap) { r->qcap = (r->qn + n) * 2; r->q = realloc(r->q, (size_t)r->qcap); } memcpy(r->q + r->qn, d, (size_t)n); r->qn += n; }
static void r_log(void *c, const char *l) { rig *r = c; if (r->verbose) printf("    %s\n", l); }
static void r_state(void *c, dongle_state s) { (void)c; (void)s; }
static void r_tuned(void *c, uint32_t hz, int ok) { rig *r = c; (void)hz; if (ok) { r->tuned_ok++; ts_hls_reset(r->ts); } else r->tuned_fail++; }
static void r_signal(void *c, const dongle_signal *s) { rig *r = c; r->sig++; r->pct = s->percent; }
static void r_ts(void *c, const uint8_t *d, int n) { rig *r = c; ts_hls_feed(r->ts, d, n); }
static void r_reopen(void *c) { rig *r = c; r->reopen++; r->qn = 0; sim_reopen(r->sim); dongle_opened(r->g, r->now); }
static void s_name(void *c, const char *n, int k) { rig *r = c; snprintf(r->name, sizeof r->name, "%s", n); r->key = k; }
static void s_event(void *c, const psi_event *e) { rig *r = c; r->ev[e->following] = *e; }
static void s_seg(void *c, const uint8_t *d, int n, double dur, int disc) {
  rig *r = c; CHECK(n % 188 == 0 && d[0] == 0x47, "segmento desalinhado");
  if (r->out) { char p[300]; snprintf(p, sizeof p, "%s_%02d.ts", r->out, r->segs); FILE *f = fopen(p, "wb"); if (f) { fwrite(d, 1, (size_t)n, f); fclose(f); } }
  r->segs++; r->dur += dur; r->disc += disc;
}
static void rig_new(rig *r, const sim_config *c, const uint8_t *fw, int fwn, int frag) {
  static const dongle_cb cb = { r_write, r_log, r_state, r_tuned, r_signal, r_ts, r_reopen };
  static const ts_hls_cb tc = { 0, s_name, s_event, s_seg };
  memset(r, 0, sizeof *r); r->frag = frag; r->now = 0xFFFFF000u;          /* tambem testa a volta do relogio de 32 bits */
  r->g = dongle_new(&cb, r); r->sim = sim_new(c, r_out, r); r->ts = ts_hls_new(&tc, r);
  sim_expect_firmware(r->sim, fw, fwn); dongle_set_firmware(r->g, fw, fwn);
}
static void rig_free(rig *r) { dongle_free(r->g); sim_free(r->sim); ts_hls_free(r->ts); free(r->q); }
static void run(rig *r, int ms) {
  for (int e = 0; e < ms; e += 50) {
    r->now += 50; sim_tick(r->sim, r->now);
    for (int guard = 0; r->qn && guard < 5000; guard++) {
      uint8_t *q = r->q; int n = r->qn; r->q = NULL; r->qn = r->qcap = 0;
      for (int p = 0; p < n;) { int k = r->frag ? 1 + rand() % r->frag : n; if (k > n - p) k = n - p; dongle_rx(r->g, q + p, k, r->now); p += k; }
      free(q);
    }
    dongle_tick(r->g, r->now);
  }
}
static void test_link(const char *what, sim_kind kind, int summon, const char *link, const uint8_t *fw, int fwn, const uint8_t *ts, int tsn, const char *out) {
  printf("- %s\n", what); rig r;
  sim_config c = { kind, ts, tsn, 20000, { channel_freq_hz(20), channel_freq_hz(33) }, summon, 0 };
  rig_new(&r, &c, fw, fwn, 900); r.out = out; dongle_start(r.g); dongle_opened(r.g, r.now); run(&r, 14000);
  CHECK(dongle_get_state(r.g) == DG_READY, "estado %d", dongle_get_state(r.g)); CHECK(!strcmp(dongle_link_name(r.g), link), "protocolo %s", dongle_link_name(r.g));
  sim_report rep; sim_get_report(r.sim, &rep); CHECK(rep.ucode_crc_ok, "firmware diferente (%d bytes)", rep.ucode_bytes);
  dongle_tune(r.g, channel_freq_hz(21), r.now); run(&r, 6000); CHECK(r.tuned_ok == 0 && r.tuned_fail == 1, "canal vazio: ok=%d falha=%d", r.tuned_ok, r.tuned_fail);
  dongle_tune(r.g, channel_freq_hz(20), r.now); run(&r, 12000); CHECK(r.tuned_ok == 1, "nao sintonizou");
  CHECK(r.segs >= 8, "so %d segmentos", r.segs); CHECK(r.dur > 8.0 && r.dur < 12.5, "duracao %.2f", r.dur); CHECK(r.sig > 5 && r.pct == 80, "sinal %d%% (%d)", r.pct, r.sig);
  CHECK(!strcmp(r.name, "TV Demonstração 1seg") && r.key == 5, "nome '%s' tecla %d", r.name, r.key);
  CHECK(!strcmp(r.ev[0].title, "Teste de recepção") && r.ev[0].start_min == 20 * 60 + 30 && r.ev[0].dur_min == 30, "programa '%s' %d", r.ev[0].title, r.ev[0].start_min);
  CHECK(!strcmp(r.ev[1].title, "Próximo programa de teste"), "seguinte '%s'", r.ev[1].title);
  /* troca rapida: tres toques seguidos, so o ultimo vale */
  r.out = NULL; r.tuned_ok = r.tuned_fail = r.segs = 0;
  dongle_tune(r.g, channel_freq_hz(21), r.now); run(&r, 50); dongle_tune(r.g, channel_freq_hz(40), r.now); dongle_tune(r.g, channel_freq_hz(33), r.now); run(&r, 7000);
  CHECK(r.tuned_ok == 1 && r.tuned_fail <= 1 && r.segs > 2, "troca rapida: ok=%d falha=%d segs=%d", r.tuned_ok, r.tuned_fail, r.segs);
  /* parar e sintonizar logo em seguida */
  r.tuned_ok = 0; dongle_stop(r.g, r.now); dongle_tune(r.g, channel_freq_hz(20), r.now); run(&r, 3000); CHECK(r.tuned_ok == 1, "sintonia logo apos parar");
  sim_get_report(r.sim, &rep); if (kind != SIM_SMS) CHECK(rep.stops >= 2 && rep.heartbeats > 5, "stops=%d heartbeats=%d", rep.stops, rep.heartbeats);
  dongle_goodbye(r.g); sim_get_report(r.sim, &rep); if (kind != SIM_SMS) CHECK(rep.goodbye == 1, "sem despedida");
  rig_free(&r);
}
static void test_mute(const uint8_t *fw, int fwn) {
  printf("- dongle mudo\n"); rig r; sim_config c = { SIM_MUDO, 0, 0, 0, { 0 }, 0, 0 }; rig_new(&r, &c, fw, fwn, 0);
  dongle_start(r.g); dongle_opened(r.g, r.now); run(&r, 15000);
  CHECK(dongle_get_state(r.g) == DG_FAILED && r.reopen == 2, "estado %d reaberturas %d", dongle_get_state(r.g), r.reopen);
  CHECK(dongle_tune(r.g, channel_freq_hz(20), r.now) < 0, "aceitou sintonia sem dongle"); rig_free(&r);
}
static void test_loss(const uint8_t *fw, int fwn, const uint8_t *ts, int tsn, const char *out) {
  printf("- perda de 1 em 211 pacotes\n"); rig r; sim_config c = { SIM_TVNB, ts, tsn, 20000, { channel_freq_hz(20) }, 0, 211 };
  rig_new(&r, &c, fw, fwn, 0); r.out = out; dongle_start(r.g); dongle_opened(r.g, r.now); run(&r, 3000); dongle_tune(r.g, channel_freq_hz(20), r.now); run(&r, 45000);
  ts_hls_stats s; ts_hls_get_stats(r.ts, &s); printf("    perdas=%u quadros descartados=%u quadros=%u segmentos=%d descontinuidades=%d\n", s.lost, s.bad_aus, s.video_aus, r.segs, r.disc);
  CHECK(s.lost > 10 && s.bad_aus > 5 && r.segs > 25 && r.disc >= 1, "recuperacao de perdas"); rig_free(&r);
}

/* ---------- LATM: configuracoes HE-AAC v1/v2 como as do 1seg ---------- */
typedef struct { uint8_t d[64]; int pos; } bw;
static void pb(bw *b, unsigned v, int n) { while (n--) { if ((v >> n) & 1) b->d[b->pos >> 3] |= (uint8_t)(0x80 >> (b->pos & 7)); b->pos++; } }
static uint8_t got[64]; static int gotn, gotc;
static void on_adts(void *c, const uint8_t *f, int n) { (void)c; if (n <= 64) memcpy(got, f, (size_t)n); gotn = n; gotc++; }
static void latm_case(const char *what, int mux1, int aot, int ext_sfi, int subframes, int other) {
  bw b = { { 0 }, 0 }; latm_ctx c; memset(&c, 0, sizeof c); gotc = 0;
  pb(&b, 0, 1); pb(&b, (unsigned)mux1, 1);
  if (mux1) { pb(&b, 0, 1); pb(&b, 0, 2); pb(&b, 0xFF, 8); }
  pb(&b, 1, 1); pb(&b, (unsigned)subframes, 6); pb(&b, 0, 4); pb(&b, 0, 3);
  if (mux1) { pb(&b, 0, 2); pb(&b, aot == 2 ? 16 : 25, 8); }
  pb(&b, (unsigned)aot, 5); pb(&b, 6, 4); pb(&b, 1, 4);                    /* nucleo 24 kHz mono */
  if (aot != 2) { pb(&b, (unsigned)ext_sfi, 4); pb(&b, 2, 5); }
  pb(&b, 0, 3); pb(&b, 0, 3); pb(&b, 0xFF, 8);
  pb(&b, other > 0, 1); if (other) { if (mux1) { pb(&b, 0, 2); pb(&b, (unsigned)other, 8); } else { pb(&b, 0, 1); pb(&b, (unsigned)other, 8); } }
  pb(&b, 0, 1);
  for (int s = 0; s <= subframes; s++) { pb(&b, 5, 8); for (int i = 0; i < 5; i++) pb(&b, (unsigned)(0xA0 + i + s), 8); }
  pb(&b, 0, 7);
  int r = latm_mux_element(&c, b.d, (b.pos + 7) / 8, on_adts, 0);
  CHECK(r == subframes + 1 && gotn == 12 && got[7] == 0xA0 + subframes && got[11] == 0xA4 + subframes, "%s: quadros=%d tam=%d", what, r, gotn);
  CHECK(((got[2] >> 6) + 1) == 2 && ((got[2] >> 2) & 15) == 6 && adts_frame_len(got) == 12, "%s: cabecalho ADTS", what);
}
static void test_latm(void) {
  printf("- LATM\n");
  latm_case("AAC-LC", 0, 2, 0, 0, 0); latm_case("HE-AAC v1", 0, 5, 3, 0, 0); latm_case("HE-AAC v2", 0, 29, 3, 0, 0);
  latm_case("HE-AAC v2 mux 1", 1, 29, 3, 0, 0); latm_case("subquadros", 0, 5, 3, 2, 0); latm_case("other data", 0, 29, 3, 0, 16); latm_case("other data mux 1", 1, 2, 0, 0, 16);
}

/* ---------- dados aleatorios e corrompidos: nada pode quebrar ---------- */
static void test_fuzz(const uint8_t *fw, int fwn, const uint8_t *ts, int tsn) {
  printf("- dados corrompidos\n"); uint8_t *m = malloc((size_t)tsn);
  static const ts_hls_cb tc = { 0, s_name, s_event, s_seg };
  for (int round = 0; round < 60; round++) {
    rig r; sim_config c = { SIM_TVNB, m, tsn, 20000, { channel_freq_hz(20) }, 0, 0 };
    memcpy(m, ts, (size_t)tsn); int hits = round < 30 ? 200 << (round % 8) : 50;
    for (int i = 0; i < hits; i++) m[rand() % tsn] = (uint8_t)rand();
    rig_new(&r, &c, fw, fwn, 0); ts_hls *t = ts_hls_new(&tc, &r);
    for (int p = 0; p < tsn;) { int k = 1 + rand() % 700; if (k > tsn - p) k = tsn - p; ts_hls_feed(t, m + p, k); p += k; if (rand() % 300 == 0) p += rand() % 100; if (p > tsn) p = tsn; }
    ts_hls_free(t);
    uint8_t junk[3000]; dongle_start(r.g); dongle_opened(r.g, r.now);
    for (int i = 0; i < 40; i++) {
      int n = 1 + rand() % 2999; for (int k = 0; k < n; k++) junk[k] = (uint8_t)rand();
      if (i & 1) { static const uint8_t ty[] = { 0x1f, 0x3f, 0x4f, 0x5f, 0xaf, 0xbf }; for (int k = 0; k + 12 < n; k += 40 + rand() % 90) { junk[k + 4] = 0; junk[k + 5] = (uint8_t)(12 + rand() % 60); junk[k + 8] = ty[rand() % 6]; junk[k + 9] = 0x11; junk[k + 14] = 0; } }
      dongle_rx(r.g, junk, n, r.now += 100); dongle_tick(r.g, r.now); if (i % 7 == 0) dongle_tune(r.g, channel_freq_hz(20), r.now);
    }
    latm_ctx lc; memset(&lc, 0, sizeof lc); for (int i = 0; i < 200; i++) { int n = 1 + rand() % 60; for (int k = 0; k < n; k++) junk[k] = (uint8_t)rand(); uint8_t *x = malloc((size_t)n); memcpy(x, junk, (size_t)n); latm_mux_element(&lc, x, n, on_adts, 0); free(x); }
    rig_free(&r);
  }
  free(m); checks++;
}

int main(int ac, char **av) {
  if (ac < 4) return 2;
  int fwn, tsn; uint8_t *fw = load(av[1], &fwn), *ts = load(av[2], &tsn); char p[3][300]; srand(7);
  snprintf(p[0], 300, "%s/tvnb", av[3]); snprintf(p[1], 300, "%s/siano", av[3]); snprintf(p[2], 300, "%s/perda", av[3]);
  test_bytes(); test_latm();
  test_link("TVNB com quadros", SIM_TVNB, 0, "TVNB com quadros", fw, fwn, ts, tsn, p[0]);
  test_link("TVNB com quadros, dongle se anuncia", SIM_TVNB, 1, "TVNB com quadros", fw, fwn, ts, tsn, NULL);
  test_link("TVNB sem quadros", SIM_TVNB_BARE, 0, "TVNB sem quadros", fw, fwn, ts, tsn, NULL);
  test_link("Siano direto", SIM_SMS, 0, "Siano direto", fw, fwn, ts, tsn, p[1]);
  test_mute(fw, fwn); test_loss(fw, fwn, ts, tsn, p[2]); test_fuzz(fw, fwn, ts, tsn);
  free(fw); free(ts); printf("%d verificacoes, %d falhas\n", checks, fails); return fails != 0;
}
