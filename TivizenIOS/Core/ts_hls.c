#include "ts_hls.h"
#include "latm.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PID_PMT_OUT 0x1000
#define PID_VID_OUT 0x0100
#define PID_AUD_OUT 0x0101
#define PMT_1SEG_FIRST 0x1FC8          /* ARIB/ABNT: PMT da recepcao parcial */
#define PMT_1SEG_COUNT 8
#define TICKS 90000LL
#define SEG_TARGET (1 * TICKS)         /* corta no 1o quadro-chave depois de 1 s */
#define SEG_FORCE  (4 * TICKS)         /* sem quadro-chave: corta assim mesmo */
#define JUMP       (5 * TICKS)         /* salto de relogio = descontinuidade */
#define AUDIO_WAIT (5 * TICKS / 2)     /* quanto o video espera o audio alcancar o corte */
#define PCR_LEAD   (3 * TICKS / 10)
#define MAX_AU (512 * 1024)
#define MAX_CUTS 16

typedef struct { uint8_t *d; int n, cap; } buf_t;
static int buf_put(buf_t *b, const void *s, int n) {
  if (n <= 0) return 0;
  if (b->n + n > b->cap) {
    int c = b->cap ? b->cap : 4096; while (c < b->n + n) c *= 2;
    uint8_t *p = (uint8_t *)realloc(b->d, (size_t)c); if (!p) return -1;
    b->d = p; b->cap = c;
  }
  memcpy(b->d + b->n, s, (size_t)n); b->n += n; return 0;
}

typedef struct { uint8_t *d; int n; int64_t pts, dts; int key; } unit_t;
typedef struct { unit_t *v; int n, cap; } queue_t;
static int queue_push(queue_t *q, const uint8_t *d, int n, int64_t pts, int64_t dts, int key) {
  if (q->n == q->cap) {
    int c = q->cap ? q->cap * 2 : 64; unit_t *v = (unit_t *)realloc(q->v, (size_t)c * sizeof *v);
    if (!v) return -1;
    q->v = v; q->cap = c;
  }
  uint8_t *p = (uint8_t *)malloc((size_t)n); if (!p) return -1;
  memcpy(p, d, (size_t)n);
  unit_t u = { p, n, pts, dts, key }; q->v[q->n++] = u; return 0;
}
static void queue_drop(queue_t *q, int k) {
  if (k <= 0) return;
  for (int i = 0; i < k; i++) free(q->v[i].d);
  memmove(q->v, q->v + k, (size_t)(q->n - k) * sizeof *q->v); q->n -= k;
}

typedef struct { buf_t b; int active, bad, want; } pes_t;      /* want: tamanho declarado do PES, 0 = aberto */
typedef struct { int64_t dts; int index; } cut_t;               /* index: 1a unidade do segmento seguinte */

enum { S_PAT, S_NIT, S_SDT, S_EIT0, S_EIT1, S_EIT2, S_PMT0, S_COUNT = S_PMT0 + PMT_1SEG_COUNT + 1 };

struct ts_hls {
  ts_hls_cb cb; void *ctx;
  uint8_t in[188 * 2]; int nin, synced;
  uint8_t cc[8192];                    /* 0xFF = ainda nao visto */
  psi_section *sec;
  int pat_pmt_pid, got_1seg;
  psi_pmt pmt; int have_pmt;
  char name[160]; int remote_key, name_from_sdt; psi_event ev[2];
  pes_t vid, aud;
  buf_t sps, pps, au;
  latm_ctx latm; buf_t acarry; int64_t a_next; int a_next_ok;
  int64_t ref; int ref_ok; int64_t v_last, v_step; int v_ok; int64_t a_last; int a_ok;
  queue_t vq, aq; cut_t cuts[MAX_CUTS]; int ncuts; int64_t seg_dts; int seg_open, discont;
  buf_t out; uint8_t cc_pat, cc_pmt, cc_v, cc_a;
  ts_hls_stats st;
};

/* ================= multiplexador ================= */
static void put_packets(buf_t *o, int pid, uint8_t *cc, const uint8_t *d, int n, int64_t pcr, int rai) {
  int first = 1;
  while (n > 0) {
    uint8_t p[188]; int af = 0;                                  /* bytes do adaptation field (com o de tamanho) */
    p[0] = 0x47; p[1] = (uint8_t)((first ? 0x40 : 0) | (pid >> 8)); p[2] = (uint8_t)pid;
    if (first && (pcr >= 0 || rai)) {
      af = 2; p[5] = (uint8_t)((rai ? 0x40 : 0) | (pcr >= 0 ? 0x10 : 0));
      if (pcr >= 0) {
        uint64_t b = (uint64_t)pcr & 0x1FFFFFFFFULL; af = 8;
        p[6] = (uint8_t)(b >> 25); p[7] = (uint8_t)(b >> 17); p[8] = (uint8_t)(b >> 9); p[9] = (uint8_t)(b >> 1);
        p[10] = (uint8_t)(((b & 1) << 7) | 0x7E); p[11] = 0;
      }
    }
    int room = 184 - af, k = n < room ? n : room, stuff = room - k;
    if (stuff) {
      if (af == 0) { af = 1; stuff--; if (stuff) { p[5] = 0; af = 2; stuff--; } }
      memset(p + 4 + af, 0xFF, (size_t)stuff); af += stuff;
    }
    if (af) p[4] = (uint8_t)(af - 1);
    p[3] = (uint8_t)((af ? 0x30 : 0x10) | (*cc & 15)); *cc = (uint8_t)((*cc + 1) & 15);
    memcpy(p + 4 + af, d, (size_t)k);
    buf_put(o, p, 188); d += k; n -= k; first = 0;
  }
}
static void put_section(buf_t *o, int pid, uint8_t *cc, uint8_t *s, int n) {
  uint32_t c = psi_crc32(s, n);
  s[n++] = (uint8_t)(c >> 24); s[n++] = (uint8_t)(c >> 16); s[n++] = (uint8_t)(c >> 8); s[n++] = (uint8_t)c;
  uint8_t p[188]; memset(p, 0xFF, sizeof p);
  p[0] = 0x47; p[1] = (uint8_t)(0x40 | (pid >> 8)); p[2] = (uint8_t)pid; p[3] = (uint8_t)(0x10 | (*cc & 15)); p[4] = 0;
  *cc = (uint8_t)((*cc + 1) & 15); memcpy(p + 5, s, (size_t)n); buf_put(o, p, 188);
}
static void put_psi(ts_hls *t, int audio) {
  uint8_t pat[16] = { 0x00, 0xB0, 13, 0, 1, 0xC1, 0, 0, 0, 1, 0xE0 | (PID_PMT_OUT >> 8), PID_PMT_OUT & 0xFF };
  put_section(&t->out, 0, &t->cc_pat, pat, 12);
  uint8_t pmt[32] = { 0x02, 0xB0, (uint8_t)(18 + (audio ? 5 : 0)), 0, 1, 0xC1, 0, 0,
                      0xE0 | (PID_VID_OUT >> 8), PID_VID_OUT & 0xFF, 0xF0, 0,
                      0x1B, 0xE0 | (PID_VID_OUT >> 8), PID_VID_OUT & 0xFF, 0xF0, 0,
                      0x0F, 0xE0 | (PID_AUD_OUT >> 8), PID_AUD_OUT & 0xFF, 0xF0, 0 };
  put_section(&t->out, PID_PMT_OUT, &t->cc_pmt, pmt, audio ? 22 : 17);
}
static void wr_ts(uint8_t *p, int mark, int64_t v) {
  uint64_t u = (uint64_t)v & 0x1FFFFFFFFULL;
  p[0] = (uint8_t)((mark << 4) | ((u >> 29) & 0x0E) | 1); p[1] = (uint8_t)(u >> 22); p[2] = (uint8_t)(((u >> 14) & 0xFE) | 1);
  p[3] = (uint8_t)(u >> 7); p[4] = (uint8_t)((u << 1) | 1);
}
static void put_video(ts_hls *t, const unit_t *u) {
  uint8_t h[19] = { 0, 0, 1, 0xE0, 0, 0, 0x84 }; int both = u->dts != u->pts, hn = both ? 19 : 14;
  h[7] = both ? 0xC0 : 0x80; h[8] = (uint8_t)(hn - 9);
  wr_ts(h + 9, both ? 3 : 2, u->pts); if (both) wr_ts(h + 14, 1, u->dts);
  t->au.n = 0; buf_put(&t->au, h, hn); buf_put(&t->au, u->d, u->n);
  put_packets(&t->out, PID_VID_OUT, &t->cc_v, t->au.d, t->au.n, u->dts - PCR_LEAD, u->key);
}
static void put_audio(ts_hls *t, const unit_t *u, int count) {
  int len = 0; for (int i = 0; i < count; i++) len += u[i].n;
  uint8_t h[14] = { 0, 0, 1, 0xC0, (uint8_t)((len + 8) >> 8), (uint8_t)(len + 8), 0x84, 0x80, 5 };
  wr_ts(h + 9, 2, u->pts);
  t->au.n = 0; buf_put(&t->au, h, 14); for (int i = 0; i < count; i++) buf_put(&t->au, u[i].d, u[i].n);
  put_packets(&t->out, PID_AUD_OUT, &t->cc_a, t->au.d, t->au.n, -1, 0);
}

/* Fecha o segmento [seg_dts, end): nv unidades de video e o audio anterior ao corte. */
static void write_segment(ts_hls *t, int nv, int64_t end) {
  int na = 0, a = 0; while (na < t->aq.n && t->aq.v[na].pts < end) na++;
  t->out.n = 0; put_psi(t, t->a_ok);
  for (int v = 0; v <= nv; v++) {
    int64_t until = v < nv ? t->vq.v[v].dts + TICKS / 10 : INT64_MAX;
    while (a < na) {                                             /* audio em PES de ate 6 quadros */
      int k = 0, bytes = 0;
      while (a + k < na && k < 6 && t->aq.v[a + k].pts < until && bytes + t->aq.v[a + k].n < 60000) { bytes += t->aq.v[a + k].n; k++; }
      if (k == 0 || (k < 6 && a + k < na)) break;                /* espera completar o grupo */
      put_audio(t, &t->aq.v[a], k); a += k;
    }
    if (v < nv) put_video(t, &t->vq.v[v]);
  }
  double dur = (double)(end - t->seg_dts) / (double)TICKS;
  if (nv > 0 && dur > 0.01) { t->st.segments++; t->cb.segment(t->ctx, t->out.d, t->out.n, dur, t->discont); t->discont = 0; }
  queue_drop(&t->vq, nv); queue_drop(&t->aq, na); t->seg_dts = end;
}
static void try_cuts(ts_hls *t, int force) {
  while (t->ncuts > 0) {
    cut_t c = t->cuts[0];
    int wait = t->pmt.apid >= 0 && (t->a_ok ? (t->a_last < c.dts && t->v_last - t->a_last < 3 * TICKS) : 1);
    if (wait && !force && t->ncuts < MAX_CUTS && t->v_last - c.dts < AUDIO_WAIT) return;
    write_segment(t, c.index, c.dts);
    t->ncuts--; memmove(t->cuts, t->cuts + 1, (size_t)t->ncuts * sizeof *t->cuts);
    for (int i = 0; i < t->ncuts; i++) t->cuts[i].index -= c.index;
  }
}
static void drop_media(ts_hls *t) {
  queue_drop(&t->vq, t->vq.n); queue_drop(&t->aq, t->aq.n); t->ncuts = 0; t->seg_open = 0;
  t->ref_ok = t->v_ok = t->a_ok = t->a_next_ok = 0; t->acarry.n = 0;
}
static void discontinuity(ts_hls *t) {
  if (t->seg_open) {
    try_cuts(t, 1);
    if (t->vq.n > 0) write_segment(t, t->vq.n, t->v_last + (t->v_step > 0 ? t->v_step : TICKS / 30));
  }
  drop_media(t); t->discont = 1;
}

/* ================= PES -> unidades ================= */
static int64_t rd_ts(const uint8_t *p) {
  return ((int64_t)((p[0] >> 1) & 7) << 30) | ((int64_t)p[1] << 22) | ((int64_t)(p[2] >> 1) << 15) | ((int64_t)p[3] << 7) | (p[4] >> 1);
}
static int64_t wrap_diff(int64_t a, int64_t b) {                 /* a-b em 33 bits, com sinal */
  int64_t d = (a - b) & 0x1FFFFFFFFLL; return d >= 0x100000000LL ? d - 0x200000000LL : d;
}
/* 1 = tem PTS, 0 = PES valido sem PTS, -1 = invalido */
static int pes_header(const uint8_t *p, int n, int64_t *pts, int64_t *dts, int *hdr) {
  if (n < 9 || p[0] || p[1] || p[2] != 1 || (p[6] & 0xC0) != 0x80) return -1;
  *hdr = 9 + p[8]; if (*hdr > n) return -1;
  int f = p[7] >> 6; if (!(f & 2) || p[8] < 5) return 0;
  *pts = *dts = rd_ts(p + 9); if (f == 3 && p[8] >= 10) *dts = rd_ts(p + 14);
  return 1;
}
static int next_nal(const uint8_t *p, int n, int from) {         /* indice do 1o byte apos 00 00 01, ou n */
  for (int i = from; i + 3 < n; i++) if (p[i + 2] > 1) i += 2; else if (!p[i] && !p[i + 1] && p[i + 2] == 1) return i + 3;
  return n;
}
typedef struct { int idr, sps, pps, aud, recovery, slice, aud_end; } nal_info;
static void scan_nals(ts_hls *t, const uint8_t *p, int n, nal_info *f) {
  memset(f, 0, sizeof *f);
  int i = next_nal(p, n, 0);
  while (i < n) {
    int j = next_nal(p, n, i), end = j < n ? j - 3 : n; if (j < n && end > i && p[end - 1] == 0) end--;
    int ty = p[i] & 0x1F, len = end - i;
    if (ty == 5) f->idr = f->slice = 1;
    else if (ty == 1) f->slice = 1;
    else if (ty == 7 && len > 4) { f->sps = 1; t->sps.n = 0; buf_put(&t->sps, p + i, len); }
    else if (ty == 8 && len > 1) { f->pps = 1; t->pps.n = 0; buf_put(&t->pps, p + i, len); }
    else if (ty == 9) { f->aud = 1; f->aud_end = end; }
    else if (ty == 6 && len > 1 && p[i + 1] == 6) f->recovery = 1;
    i = j;
  }
}
static void finish_video(ts_hls *t) {
  buf_t *b = &t->vid.b; int n = b->n, bad = t->vid.bad, hdr = 0; int64_t pts = 0, dts = 0;
  b->n = 0; t->vid.active = 0; t->vid.bad = 0;
  if (n == 0) return;
  int r = bad ? -1 : pes_header(b->d, n, &pts, &dts, &hdr);
  if (r < 0 || hdr >= n) { t->st.bad_aus++; return; }
  if (r) {
    if (!t->ref_ok) { t->ref = dts + 0x200000000LL; t->ref_ok = 1; }   /* base alta: nunca fica negativo */
    int64_t d = wrap_diff(dts, t->ref);
    if (t->v_ok && (d > JUMP || d < -JUMP)) { discontinuity(t); t->ref = dts + 0x200000000LL; t->ref_ok = 1; d = 0; }
    pts = t->ref + d + wrap_diff(pts, dts); dts = t->ref + d; t->ref = dts;
    if (t->v_ok && dts > t->v_last && dts - t->v_last < TICKS) t->v_step = dts - t->v_last;
  } else {
    if (!t->v_ok) return;
    pts = dts = t->v_last + (t->v_step > 0 ? t->v_step : TICKS / 30);
  }
  if (t->v_ok && dts <= t->v_last) dts = t->v_last + 1;           /* DTS sempre crescente */
  if (pts < dts) pts = dts;

  const uint8_t *es = b->d + hdr; int en = n - hdr; nal_info f; scan_nals(t, es, en, &f);
  if (!f.slice && !f.sps) return;
  t->st.video_aus++;
  int key = (f.idr || f.recovery || (f.sps && f.pps)) && t->sps.n && t->pps.n;
  if (!t->seg_open) {
    if (!key) return;
    t->seg_open = 1; t->seg_dts = dts;
    int k = 0; while (k < t->aq.n && t->aq.v[k].pts < dts - TICKS / 20) k++;
    queue_drop(&t->aq, k);
  } else {
    int64_t from = t->ncuts ? t->cuts[t->ncuts - 1].dts : t->seg_dts;
    if ((key && dts - from >= SEG_TARGET) || dts - from >= SEG_FORCE) {
      if (t->ncuts == MAX_CUTS) try_cuts(t, 1);
      cut_t c = { dts, t->vq.n }; t->cuts[t->ncuts++] = c;
    }
  }
  /* iOS exige delimitador (AUD) em cada quadro e SPS/PPS em cada ponto de entrada */
  static const uint8_t aud[6] = { 0, 0, 0, 1, 9, 0xF0 }, sc[4] = { 0, 0, 0, 1 };
  int skip = 0; t->au.n = 0;
  int params = key && !(f.sps && f.pps);
  if (!f.aud || params) buf_put(&t->au, aud, 6);
  if (f.aud && params) skip = f.aud_end;
  if (params) { buf_put(&t->au, sc, 4); buf_put(&t->au, t->sps.d, t->sps.n); buf_put(&t->au, sc, 4); buf_put(&t->au, t->pps.d, t->pps.n); }
  buf_put(&t->au, es + skip, en - skip);
  queue_push(&t->vq, t->au.d, t->au.n, pts, dts, key);
  t->v_last = dts; t->v_ok = 1;
  try_cuts(t, 0);
}

static void audio_frame(void *ctx, const uint8_t *f, int n) {
  ts_hls *t = (ts_hls *)ctx; int rate = latm_sample_rate((f[2] >> 2) & 15);
  if (!rate || !t->a_next_ok) return;
  if (t->a_ok && t->a_next <= t->a_last) t->a_next = t->a_last + 1;
  t->st.audio_frames++;
  if (t->aq.n < 2000) queue_push(&t->aq, f, n, t->a_next, t->a_next, 0);
  else queue_drop(&t->aq, 1000);                                  /* audio sem video: nao acumula */
  t->a_last = t->a_next; t->a_ok = 1; t->a_next += 1024 * TICKS / rate;
}
static void finish_audio(ts_hls *t) {
  buf_t *b = &t->aud.b; int n = b->n, bad = t->aud.bad, hdr = 0; int64_t pts = 0, dts = 0;
  b->n = 0; t->aud.active = 0; t->aud.bad = 0;
  if (n == 0) return;
  int r = bad ? -1 : pes_header(b->d, n, &pts, &dts, &hdr);
  if (r < 0) { t->acarry.n = 0; t->a_next_ok = 0; return; }
  if (r) {
    if (!t->ref_ok) return;                                       /* o relogio e o do video */
    int64_t d = wrap_diff(pts, t->ref);
    if (d > JUMP || d < -JUMP) { t->acarry.n = 0; t->a_next_ok = 0; return; }
    pts = t->ref + d;
  }
  int carry = t->acarry.n, pos = 0, stamped = !r, loas = t->pmt.atype == 0x11, need = loas ? 3 : 7;
  buf_put(&t->acarry, b->d + hdr, n - hdr);
  const uint8_t *p = t->acarry.d; int total = t->acarry.n;
  while (total - pos >= need) {
    int len = loas ? loas_frame_len(p + pos) : adts_frame_len(p + pos);
    if (len < need) { pos++; continue; }
    if (total - pos < len) break;
    if (total - pos >= len + need && (loas ? loas_frame_len(p + pos + len) : adts_frame_len(p + pos + len)) < 0) { pos++; continue; }
    if (!stamped && pos >= carry) { t->a_next = pts; t->a_next_ok = 1; stamped = 1; }
    if (loas) latm_mux_element(&t->latm, p + pos + 3, len - 3, audio_frame, t); else audio_frame(t, p + pos, len);
    pos += len;
  }
  if (total - pos > 16384) pos = total;
  if (pos) memmove(t->acarry.d, t->acarry.d + pos, (size_t)(total - pos));
  t->acarry.n = total - pos;
  try_cuts(t, 0);
}
static void pes_packet(ts_hls *t, pes_t *p, const uint8_t *d, int n, int pusi, void (*fin)(ts_hls *)) {
  if (pusi) {
    if (p->active) { if (p->want) p->bad = 1; fin(t); }           /* tamanho declarado e nao atingido */
    p->active = 1; p->bad = 0; p->b.n = 0;
    p->want = n >= 6 && (d[4] | d[5]) ? 6 + ((d[4] << 8) | d[5]) : 0;
  } else if (!p->active) return;
  if (p->want && p->b.n + n > p->want) n = p->want - p->b.n;
  if (p->b.n + n > MAX_AU) { p->bad = 1; return; }
  buf_put(&p->b, d, n);
  if (p->want && p->b.n >= p->want) fin(t);                       /* completo: nao espera o proximo */
}

/* ================= tabelas ================= */
static void set_name(ts_hls *t, const char *nm, int key, int from_sdt) {
  if (t->name_from_sdt && !from_sdt) nm = t->name;
  if (!nm[0]) nm = t->name;
  if (!strcmp(nm, t->name) && key == t->remote_key) return;
  if (nm != t->name) { snprintf(t->name, sizeof t->name, "%s", nm); t->name_from_sdt = from_sdt; }
  t->remote_key = key; if (t->cb.name) t->cb.name(t->ctx, t->name, key);
}
static void on_section(void *ctx, int pid, const uint8_t *s, int n) {
  ts_hls *t = (ts_hls *)ctx; char nm[160] = "";
  if (pid == 0) {
    if (s[0] != 0 || !(s[5] & 1)) return;
    for (int i = 8; i + 4 <= n - 4; i += 4) {
      int prog = (s[i] << 8) | s[i + 1], pp = ((s[i + 2] & 0x1F) << 8) | s[i + 3];
      if (prog == 0) continue;
      if (pp >= PMT_1SEG_FIRST && pp < PMT_1SEG_FIRST + PMT_1SEG_COUNT) { t->pat_pmt_pid = -1; return; }   /* ja vigiado */
      if (t->pat_pmt_pid < 0) t->pat_pmt_pid = pp;
    }
  } else if (pid == 0x10) {
    int key = t->remote_key; if (psi_parse_nit(s, n, nm, sizeof nm, &key)) set_name(t, nm, key, 0);
  } else if (pid == 0x11) {
    if (t->have_pmt && psi_parse_sdt(s, n, t->pmt.service_id, nm, sizeof nm)) set_name(t, nm, t->remote_key, 1);
  } else if (pid == 0x12 || pid == 0x26 || pid == 0x27) {
    psi_event e; memset(&e, 0, sizeof e);
    if (t->have_pmt && psi_parse_eit(s, n, t->pmt.service_id, &e) && memcmp(&e, &t->ev[e.following], sizeof e)) {
      t->ev[e.following] = e; if (t->cb.event) t->cb.event(t->ctx, &e);
    }
  } else {
    psi_pmt m; memset(&m, 0, sizeof m); int oneseg = pid >= PMT_1SEG_FIRST;
    if (!psi_parse_pmt(s, n, &m) || (t->got_1seg && !oneseg)) return;
    if (t->have_pmt && m.service_id != t->pmt.service_id && oneseg == t->got_1seg) return;   /* fica no 1o servico */
    if (t->have_pmt && m.vpid == t->pmt.vpid && m.apid == t->pmt.apid && m.atype == t->pmt.atype) return;
    if (t->have_pmt) discontinuity(t);
    t->pmt = m; t->have_pmt = 1; t->got_1seg = oneseg; memset(&t->latm, 0, sizeof t->latm);
    t->vid.active = t->aud.active = 0; t->sps.n = t->pps.n = 0;
    t->st.vpid = m.vpid; t->st.apid = m.apid; t->st.atype = m.atype; t->st.service_id = m.service_id;
    if (t->cb.service) t->cb.service(t->ctx, &m);
  }
}
static int section_slot(const ts_hls *t, int pid) {
  switch (pid) { case 0: return S_PAT; case 0x10: return S_NIT; case 0x11: return S_SDT; case 0x12: return S_EIT0; case 0x26: return S_EIT1; case 0x27: return S_EIT2; default: break; }
  if (pid >= PMT_1SEG_FIRST && pid < PMT_1SEG_FIRST + PMT_1SEG_COUNT) return S_PMT0 + pid - PMT_1SEG_FIRST;
  return pid == t->pat_pmt_pid ? S_COUNT - 1 : -1;
}

static void on_packet(ts_hls *t, const uint8_t *p) {
  int pid = ((p[1] & 0x1F) << 8) | p[2], pusi = (p[1] & 0x40) != 0, afc = (p[3] >> 4) & 3, off = 4;
  t->st.packets++;
  if (pid == 0x1FFF || (p[1] & 0x80)) return;                     /* nulo ou marcado com erro: o contador acusa a falta */
  int slot = section_slot(t, pid), v = t->have_pmt && pid == t->pmt.vpid, a = t->have_pmt && pid == t->pmt.apid;
  if (slot < 0 && !v && !a) return;
  if (p[3] & 0xC0) { t->st.scrambled++; return; }
  int jump = 0; if (afc & 2) { off += 1 + p[4]; jump = p[4] > 0 && (p[5] & 0x80); }
  if (!(afc & 1) || off >= 188) return;
  int cc = p[3] & 15, last = t->cc[pid]; t->cc[pid] = (uint8_t)cc;
  if (last != 0xFF && !jump) {
    if (cc == last) return;                                       /* pacote repetido */
    if (cc != ((last + 1) & 15)) { t->st.lost++; if (v) t->vid.bad = 1; if (a) t->aud.bad = 1; if (slot >= 0) t->sec[slot].active = 0; }
  }
  const uint8_t *d = p + off; int n = 188 - off;
  if (slot >= 0) psi_feed(&t->sec[slot], pid, d, n, pusi, on_section, t);
  else if (v) pes_packet(t, &t->vid, d, n, pusi, finish_video);
  else pes_packet(t, &t->aud, d, n, pusi, finish_audio);
}

/* ================= interface ================= */
ts_hls *ts_hls_new(const ts_hls_cb *cb, void *ctx) {
  ts_hls *t = (ts_hls *)calloc(1, sizeof *t); if (!t) return NULL;
  t->sec = (psi_section *)calloc(S_COUNT, sizeof *t->sec); if (!t->sec) { free(t); return NULL; }
  t->cb = *cb; t->ctx = ctx; ts_hls_reset(t); return t;
}
void ts_hls_reset(ts_hls *t) {
  drop_media(t); t->discont = 0; t->nin = 0; t->synced = 0; memset(t->cc, 0xFF, sizeof t->cc);
  for (int i = 0; i < S_COUNT; i++) t->sec[i].n = t->sec[i].active = 0;
  t->pat_pmt_pid = -1; t->got_1seg = t->have_pmt = 0; memset(&t->pmt, 0, sizeof t->pmt); t->pmt.vpid = t->pmt.apid = -1;
  t->name[0] = 0; t->remote_key = t->name_from_sdt = 0; memset(t->ev, 0, sizeof t->ev);
  t->vid.b.n = t->aud.b.n = 0; t->vid.active = t->aud.active = t->vid.bad = t->aud.bad = 0;
  t->sps.n = t->pps.n = 0; memset(&t->latm, 0, sizeof t->latm); t->v_step = 0;
  memset(&t->st, 0, sizeof t->st); t->st.vpid = t->st.apid = -1;
}
void ts_hls_free(ts_hls *t) {
  if (!t) return;
  drop_media(t); free(t->vq.v); free(t->aq.v); free(t->sec); free(t->vid.b.d); free(t->aud.b.d);
  free(t->sps.d); free(t->pps.d); free(t->au.d); free(t->acarry.d); free(t->out.d); free(t);
}
void ts_hls_feed(ts_hls *t, const uint8_t *d, int n) {
  while (n > 0) {
    int c = (int)sizeof t->in - t->nin; if (c > n) c = n;
    memcpy(t->in + t->nin, d, (size_t)c); t->nin += c; d += c; n -= c;
    int pos = 0;
    while (t->nin - pos >= 188) {
      if (t->synced && t->in[pos] == 0x47) { on_packet(t, t->in + pos); pos += 188; continue; }
      if (t->synced) { t->synced = 0; t->st.resyncs++; }
      if (t->in[pos] != 0x47) { pos++; continue; }
      if (t->nin - pos < 189) break;                              /* confirma com o pacote seguinte */
      if (t->in[pos + 188] == 0x47) t->synced = 1; else pos++;
    }
    if (pos) { memmove(t->in, t->in + pos, (size_t)(t->nin - pos)); t->nin -= pos; }
  }
}
void ts_hls_get_stats(const ts_hls *t, ts_hls_stats *s) { *s = t->st; }
int ts_hls_has_service(const ts_hls *t) { return t->have_pmt; }
