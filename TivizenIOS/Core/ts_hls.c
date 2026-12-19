#include "ts_hls.h"
#include <stdlib.h>
#include <string.h>

#define OUT_PMT_PID 0x1000
#define OUT_VID_PID 0x0100
#define OUT_AUD_PID 0x0101
#define SEG_TARGET  (2*90000ULL)
#define SEG_MAX     (3*1024*1024)

typedef struct { uint8_t *d; int n, cap; } buf_t;
static void bput(buf_t *b, const uint8_t *s, int n){
  if (b->n + n > b->cap) { int c = b->cap ? b->cap : 65536; while (c < b->n+n) c *= 2; b->d = (uint8_t*)realloc(b->d, c); b->cap = c; }
  memcpy(b->d + b->n, s, n); b->n += n;
}

typedef struct { uint8_t d[1024]; int n, need, active; } sec_t;
typedef struct { buf_t pes; int active; } pes_t;

struct tvz_ts {
  tvz_ts_cb cb;
  uint8_t left[188]; int nleft;
  int pmt_pid, vpid, apid, pcr_pid, atype, announced;
  sec_t pat, pmt;
  pes_t vid, aud;
  latm_state latm;
  buf_t seg; int seg_open; uint64_t seg_start_pts, last_pts; int seg_has_audio;
  uint8_t cc_pat, cc_pmt, cc_v, cc_a;
  int npackets;
};

/* ---------- utilidades ---------- */
static uint32_t crc32_mpeg(const uint8_t *p, int n){
  uint32_t c = 0xFFFFFFFFu;
  for (int i = 0; i < n; i++) { c ^= (uint32_t)p[i] << 24; for (int k = 0; k < 8; k++) c = (c & 0x80000000u) ? (c << 1) ^ 0x04C11DB7u : (c << 1); }
  return c;
}
static uint64_t rd_pts(const uint8_t *p){
  return ((uint64_t)((p[0]>>1)&7) << 30) | ((uint64_t)p[1] << 22) | ((uint64_t)(p[2]>>1) << 15) | ((uint64_t)p[3] << 7) | (p[4]>>1);
}
static void wr_pts(uint8_t *p, int marker, uint64_t v){
  p[0] = (marker<<4) | (((v>>30)&7)<<1) | 1; p[1] = v>>22; p[2] = ((v>>15)<<1)|1; p[3] = v>>7; p[4] = (v<<1)|1;
}

/* ---------- muxer TS ---------- */
static void put_ts(buf_t *o, int pid, uint8_t *cc, int pusi, const uint8_t *data, int len, int has_pcr, uint64_t pcr, int rai){
  int first = 1;
  while (len > 0 || first) {
    uint8_t p[188]; memset(p, 0xFF, 188);
    int afb = (first && (has_pcr || rai)) ? 2 + (has_pcr ? 6 : 0) : 0;
    int cap = 188 - 4 - afb, n = len < cap ? len : cap, stuff = cap - n, A = afb + stuff;
    p[0] = 0x47; p[1] = (first && pusi ? 0x40 : 0) | ((pid >> 8) & 0x1F); p[2] = pid & 0xFF;
    if (A > 0) {
      p[3] = (n > 0 ? 0x30 : 0x20) | (*cc & 15);
      p[4] = A - 1;
      if (A > 1) {
        p[5] = (rai && afb ? 0x40 : 0) | (has_pcr && afb ? 0x10 : 0);
        if (has_pcr && afb) {
          uint64_t b = pcr & 0x1FFFFFFFFULL;
          p[6]=b>>25; p[7]=b>>17; p[8]=b>>9; p[9]=b>>1; p[10]=((b&1)<<7)|0x7E; p[11]=0;
        }
      }
    } else p[3] = 0x10 | (*cc & 15);
    memcpy(p + 4 + A, data, n);
    if (n > 0) *cc = (*cc + 1) & 15;
    bput(o, p, 188); data += n; len -= n; first = 0;
  }
}
static void put_psi(buf_t *o, int pid, uint8_t *cc, const uint8_t *sec, int n){
  uint8_t tmp[184]; tmp[0] = 0; memcpy(tmp+1, sec, n);
  put_ts(o, pid, cc, 1, tmp, n+1, 0, 0, 0);
}
static void write_pat_pmt(tvz_ts *t){
  uint8_t s[64]; int n; uint32_t c;
  n = 0; s[n++]=0x00; s[n++]=0xB0; s[n++]=13; s[n++]=0; s[n++]=1; s[n++]=0xC1; s[n++]=0; s[n++]=0;
  s[n++]=0; s[n++]=1; s[n++]=0xE0|(OUT_PMT_PID>>8); s[n++]=OUT_PMT_PID&0xFF;
  c = crc32_mpeg(s, n); s[n++]=c>>24; s[n++]=c>>16; s[n++]=c>>8; s[n++]=c;
  put_psi(&t->seg, 0, &t->cc_pat, s, n);
  int es = 5 + (t->apid >= 0 ? 5 : 0);
  n = 0; s[n++]=0x02; s[n++]=0xB0; s[n++]=9+es+4; s[n++]=0; s[n++]=1; s[n++]=0xC1; s[n++]=0; s[n++]=0;
  s[n++]=0xE0|(OUT_VID_PID>>8); s[n++]=OUT_VID_PID&0xFF; s[n++]=0xF0; s[n++]=0;
  s[n++]=0x1B; s[n++]=0xE0|(OUT_VID_PID>>8); s[n++]=OUT_VID_PID&0xFF; s[n++]=0xF0; s[n++]=0;
  if (t->apid >= 0) { s[n++]=0x0F; s[n++]=0xE0|(OUT_AUD_PID>>8); s[n++]=OUT_AUD_PID&0xFF; s[n++]=0xF0; s[n++]=0; }
  c = crc32_mpeg(s, n); s[n++]=c>>24; s[n++]=c>>16; s[n++]=c>>8; s[n++]=c;
  put_psi(&t->seg, OUT_PMT_PID, &t->cc_pmt, s, n);
}

/* ---------- LATM/LOAS -> ADTS ---------- */
typedef struct { const uint8_t *d; int len, pos; } br_t;   /* pos em bits */
static uint32_t gb(br_t *b, int n){
  uint32_t v = 0;
  while (n--) { int by = b->pos >> 3; int bit = by < b->len ? (b->d[by] >> (7 - (b->pos & 7))) & 1 : 0; v = (v<<1) | bit; b->pos++; }
  return v;
}
static uint32_t peek(br_t *b, int n){ int p = b->pos; uint32_t v = gb(b, n); b->pos = p; return v; }
static int aot_read(br_t *b){ int a = gb(b,5); if (a == 31) a = 32 + gb(b,6); return a; }
static int parse_asc(br_t *b, latm_state *st){
  int aot = aot_read(b), sfi = gb(b,4); if (sfi == 15) gb(b,24);
  int chan = gb(b,4);
  if (aot == 5 || aot == 29) { int e = gb(b,4); if (e == 15) gb(b,24); aot = aot_read(b); if (aot == 22) gb(b,4); }
  if (aot==1||aot==2||aot==3||aot==4||aot==6||aot==7||aot==17||aot==19||aot==20||aot==21||aot==22||aot==23) {
    gb(b,1); if (gb(b,1)) gb(b,14);
    if (gb(b,1)) { if (aot==22) gb(b,16); if (aot==17||aot==19||aot==20||aot==23) gb(b,3); gb(b,1); }
    if (chan == 0) return -1;                  /* PCE nao suportado */
  } else return -1;
  if (peek(b,11) == 0x2b7) { gb(b,11); int e = aot_read(b); if (e == 5) { if (gb(b,1)) { int x = gb(b,4); if (x==15) gb(b,24); if (peek(b,11)==0x548) { gb(b,11); gb(b,1);} } } }
  st->aot = (aot == 2 || aot == 5 || aot == 29) ? 2 : aot; st->sfi = sfi; st->chan = chan; st->valid = 1;
  return 0;
}
static int latm_element(latm_state *st, const uint8_t *in, int len, uint8_t *out, int cap){
  br_t b = { in, len, 0 };
  int same = gb(&b,1);
  if (!same) {
    if (gb(&b,1)) return 0;                    /* audioMuxVersion=1 nao suportado */
    gb(&b,1); gb(&b,6);
    if (gb(&b,4) != 0 || gb(&b,3) != 0) return 0;
    if (parse_asc(&b, st) < 0) return 0;
    if (gb(&b,3) != 0) { st->valid = 0; return 0; }
    gb(&b,8);
    if (gb(&b,1)) { int esc; do { esc = gb(&b,1); gb(&b,8);} while (esc); }
    if (gb(&b,1)) gb(&b,8);
  }
  if (!st->valid) return 0;
  int plen = 0, tmp; do { tmp = gb(&b,8); plen += tmp; } while (tmp == 255);
  if (plen <= 0 || b.pos + plen*8 > len*8 || 7 + plen > cap) return 0;
  int fl = 7 + plen;
  out[0]=0xFF; out[1]=0xF1; out[2]=((st->aot-1)<<6)|(st->sfi<<2)|((st->chan>>2)&1);
  out[3]=((st->chan&3)<<6)|((fl>>11)&3); out[4]=(fl>>3)&0xFF; out[5]=((fl&7)<<5)|0x1F; out[6]=0xFC;
  for (int i = 0; i < plen; i++) out[7+i] = gb(&b,8);
  return fl;
}
int latm_to_adts(latm_state *st, const uint8_t *in, int len, uint8_t *out, int cap){
  int o = 0, p = 0;
  if (len >= 3 && in[0] == 0x56 && (in[1] & 0xE0) == 0xE0) {
    while (p + 3 <= len && in[p] == 0x56 && (in[p+1] & 0xE0) == 0xE0) {
      int ml = ((in[p+1] & 0x1F) << 8) | in[p+2];
      if (p + 3 + ml > len) break;
      o += latm_element(st, in + p + 3, ml, out + o, cap - o); p += 3 + ml;
    }
  } else o += latm_element(st, in, len, out, cap);
  return o;
}

/* ---------- segmentacao ---------- */
static void close_segment(tvz_ts *t, uint64_t end_pts){
  if (!t->seg_open) return;
  double dur = end_pts > t->seg_start_pts ? (double)(end_pts - t->seg_start_pts) / 90000.0 : 2.0;
  if (dur > 12 || dur < 0.2) dur = 2.0;
  if (t->cb.on_segment) t->cb.on_segment(t->cb.ctx, t->seg.d, t->seg.n, dur);
  t->seg.n = 0; t->seg_open = 0;
}
static int has_idr(const uint8_t *p, int n){
  for (int i = 0; i + 3 < n; i++) if (p[i]==0 && p[i+1]==0 && p[i+2]==1) { int ty = p[i+3] & 0x1F; if (ty == 5) return 1; }
  return 0;
}
static int pes_split(const uint8_t *pes, int n, uint64_t *pts, uint64_t *dts, int *hdr){
  if (n < 9 || pes[0] || pes[1] || pes[2] != 1) return -1;
  int hl = pes[8], fl = pes[7] >> 6; *hdr = 9 + hl; if (*hdr > n) return -1;
  *pts = *dts = 0; if (!(fl & 2) || hl < 5) return -1;
  *pts = rd_pts(pes + 9); *dts = (fl == 3 && hl >= 10) ? rd_pts(pes + 14) : *pts;
  return 0;
}
static void flush_video(tvz_ts *t){
  buf_t *b = &t->vid.pes; uint64_t pts, dts; int hdr;
  if (b->n > 0 && pes_split(b->d, b->n, &pts, &dts, &hdr) == 0) {
    const uint8_t *es = b->d + hdr; int esn = b->n - hdr; int idr = has_idr(es, esn);
    if (idr && (!t->seg_open || pts - t->seg_start_pts >= SEG_TARGET || pts < t->seg_start_pts)) {
      close_segment(t, pts);
      t->seg_open = 1; t->seg_start_pts = pts; t->seg_has_audio = 0; write_pat_pmt(t);
    }
    if (t->seg_open) {
      uint8_t hd[19]; int hn = 0; int both = (dts != pts);
      hd[hn++]=0; hd[hn++]=0; hd[hn++]=1; hd[hn++]=0xE0; hd[hn++]=0; hd[hn++]=0;
      hd[hn++]=0x80; hd[hn++]=both?0xC0:0x80; hd[hn++]=both?10:5;
      wr_pts(hd+hn, both?3:2, pts); hn += 5; if (both) { wr_pts(hd+hn, 1, dts); hn += 5; }
      buf_t pes = {0}; bput(&pes, hd, hn); bput(&pes, es, esn);
      put_ts(&t->seg, OUT_VID_PID, &t->cc_v, 1, pes.d, pes.n, 1, (dts > 9000 ? dts - 9000 : 0), idr);
      free(pes.d); t->last_pts = pts;
      if (t->seg.n > SEG_MAX) { t->seg.n = 0; t->seg_open = 0; }
    }
  }
  b->n = 0;
}
static void flush_audio(tvz_ts *t){
  buf_t *b = &t->aud.pes; uint64_t pts, dts; int hdr;
  if (b->n > 0 && t->seg_open && pes_split(b->d, b->n, &pts, &dts, &hdr) == 0) {
    uint8_t *adts = (uint8_t*)malloc(b->n * 2 + 64); int an = 0;
    if (t->atype == 0x11) an = latm_to_adts(&t->latm, b->d + hdr, b->n - hdr, adts, b->n * 2 + 64);
    else { an = b->n - hdr; memcpy(adts, b->d + hdr, an); }
    if (an > 0 && an < 65000) {
      uint8_t hd[14]; int hn = 0;
      hd[hn++]=0; hd[hn++]=0; hd[hn++]=1; hd[hn++]=0xC0; int pl = 3 + 5 + an; hd[hn++]=pl>>8; hd[hn++]=pl;
      hd[hn++]=0x80; hd[hn++]=0x80; hd[hn++]=5; wr_pts(hd+hn, 2, pts); hn += 5;
      buf_t pes = {0}; bput(&pes, hd, hn); bput(&pes, adts, an);
      put_ts(&t->seg, OUT_AUD_PID, &t->cc_a, 1, pes.d, pes.n, 0, 0, 0);
      free(pes.d); t->seg_has_audio = 1;
    }
    free(adts);
  }
  b->n = 0;
}

/* ---------- PSI ---------- */
static void on_pat(tvz_ts *t, const uint8_t *s, int n){
  if (n < 12 || s[0] != 0x00) return;
  for (int i = 8; i + 4 <= n - 4; i += 4) {
    int prog = (s[i]<<8)|s[i+1], pid = ((s[i+2]&0x1F)<<8)|s[i+3];
    if (prog != 0) { t->pmt_pid = pid; return; }
  }
}
static void on_pmt(tvz_ts *t, const uint8_t *s, int n){
  if (n < 16 || s[0] != 0x02) return;
  int pil = ((s[10]&0x0F)<<8)|s[11], i = 12 + pil, v = -1, a = -1, at = 0;
  int pcr = ((s[8]&0x1F)<<8)|s[9];
  while (i + 5 <= n - 4) {
    int st = s[i], pid = ((s[i+1]&0x1F)<<8)|s[i+2], il = ((s[i+3]&0x0F)<<8)|s[i+4];
    if (st == 0x1B && v < 0) v = pid;
    if ((st == 0x0F || st == 0x11) && a < 0) { a = pid; at = st; }
    i += 5 + il;
  }
  if (v < 0) return;
  if (t->vpid != v || t->apid != a) { t->vpid = v; t->apid = a; t->atype = at; t->pcr_pid = pcr; t->announced = 0; }
  if (!t->announced) { t->announced = 1; if (t->cb.on_pids) t->cb.on_pids(t->cb.ctx, t->pmt_pid, v, a, pcr); }
}
static void section_feed(sec_t *s, const uint8_t *pl, int n, int pusi, void (*h)(tvz_ts*, const uint8_t*, int), tvz_ts *t){
  if (pusi) {
    int ptr = pl[0]; if (1 + ptr >= n) return; pl += 1 + ptr; n -= 1 + ptr;
    s->n = 0; s->active = 1; s->need = 0;
  } else if (!s->active) return;
  if (s->n + n > (int)sizeof s->d) { s->active = 0; return; }
  memcpy(s->d + s->n, pl, n); s->n += n;
  if (!s->need && s->n >= 3) s->need = 3 + (((s->d[1]&0x0F)<<8)|s->d[2]);
  if (s->need && s->n >= s->need) { s->active = 0; h(t, s->d, s->need); }
}

/* ---------- entrada ---------- */
static void on_packet(tvz_ts *t, const uint8_t *p){
  int pid = ((p[1]&0x1F)<<8)|p[2], pusi = (p[1]&0x40) != 0, afc = (p[3]>>4)&3;
  if (p[1] & 0x80) return;                    /* erro de transporte */
  if (p[3] & 0xC0) return;                    /* embaralhado */
  t->npackets++;
  int off = 4; if (afc & 2) off += 1 + p[4];
  if (!(afc & 1) || off >= 188) return;
  const uint8_t *pl = p + off; int n = 188 - off;
  if (pid == 0) { section_feed(&t->pat, pl, n, pusi, on_pat, t); return; }
  if (t->pmt_pid >= 0 && pid == t->pmt_pid) { section_feed(&t->pmt, pl, n, pusi, on_pmt, t); return; }
  if (pid == t->vpid) {
    if (pusi) { flush_video(t); t->vid.active = 1; }
    if (t->vid.active) { if (t->vid.pes.n < 512*1024) bput(&t->vid.pes, pl, n); else t->vid.pes.n = 0; }
  } else if (pid == t->apid && t->apid >= 0) {
    if (pusi) { flush_audio(t); t->aud.active = 1; }
    if (t->aud.active && t->aud.pes.n < 64*1024) bput(&t->aud.pes, pl, n);
  }
}

tvz_ts *tvz_ts_new(const tvz_ts_cb *cb){ tvz_ts *t = (tvz_ts*)calloc(1, sizeof *t); t->cb = *cb; tvz_ts_reset(t); return t; }
void tvz_ts_free(tvz_ts *t){ if (!t) return; free(t->seg.d); free(t->vid.pes.d); free(t->aud.pes.d); free(t); }
void tvz_ts_reset(tvz_ts *t){
  tvz_ts_cb cb = t->cb; buf_t seg = t->seg, v = t->vid.pes, a = t->aud.pes;
  memset(t, 0, sizeof *t); t->cb = cb; t->seg = seg; t->vid.pes = v; t->aud.pes = a;
  t->seg.n = 0; t->vid.pes.n = 0; t->aud.pes.n = 0;
  t->pmt_pid = t->vpid = t->apid = t->pcr_pid = -1;
}
int tvz_ts_has_service(const tvz_ts *t){ return t->vpid >= 0; }
void tvz_ts_info(const tvz_ts *t, int *v, int *a, int *at, int *np){ *v=t->vpid; *a=t->apid; *at=t->atype; *np=t->npackets; }
void tvz_ts_feed(tvz_ts *t, const uint8_t *d, int n){
  if (t->nleft) {
    int need = 188 - t->nleft, c = n < need ? n : need;
    memcpy(t->left + t->nleft, d, c); t->nleft += c; d += c; n -= c;
    if (t->nleft < 188) return;
    if (t->left[0] == 0x47) on_packet(t, t->left);
    t->nleft = 0;
  }
  while (n >= 188) {
    if (d[0] != 0x47) { d++; n--; continue; }
    on_packet(t, d); d += 188; n -= 188;
  }
  while (n > 0 && d[0] != 0x47) { d++; n--; }
  if (n > 0) { memcpy(t->left, d, n); t->nleft = n; }
}
