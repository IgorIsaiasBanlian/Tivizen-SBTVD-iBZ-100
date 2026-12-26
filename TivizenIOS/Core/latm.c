#include "latm.h"
#include <string.h>

typedef struct { const uint8_t *d; int bits, pos, err; } br;
static unsigned get(br *b, int n) {
  unsigned v = 0;
  while (n-- > 0) {
    unsigned bit = 0;
    if (b->pos < b->bits) bit = (b->d[b->pos >> 3] >> (7 - (b->pos & 7))) & 1u; else b->err = 1;
    v = (v << 1) | bit; b->pos++;
  }
  return v;
}
static unsigned peek(br *b, int n) { br t = *b; return get(&t, n); }
static unsigned latm_value(br *b) { unsigned bytes = get(b, 2), v = 0; for (unsigned i = 0; i <= bytes; i++) v = (v << 8) | get(b, 8); return v; }

int latm_sample_rate(int sfi) {
  static const int r[13] = { 96000, 88200, 64000, 48000, 44100, 32000, 24000, 22050, 16000, 12000, 11025, 8000, 7350 };
  return sfi >= 0 && sfi < 13 ? r[sfi] : 0;
}
static int object_type(br *b) { int a = (int)get(b, 5); return a == 31 ? 32 + (int)get(b, 6) : a; }

/* AudioSpecificConfig. bits_left < 0 = tamanho desconhecido (audioMuxVersion 0). */
static int specific_config(br *b, latm_ctx *c) {
  int aot = object_type(b), sfi = (int)get(b, 4);
  if (sfi == 15) return -1;                          /* taxa explicita nao cabe em ADTS */
  int chan = (int)get(b, 4);
  if (aot == 5 || aot == 29) {                       /* SBR / PS sinalizados de forma explicita */
    if (get(b, 4) == 15) get(b, 24);
    aot = object_type(b);
  }
  if (aot < 1 || aot > 4) return -1;                 /* so perfis representaveis em ADTS */
  get(b, 1);                                         /* frameLengthFlag */
  if (get(b, 1)) get(b, 14);                         /* dependsOnCoreCoder */
  if (get(b, 1)) return -1;                          /* extensionFlag nao existe nestes perfis */
  if (chan < 1 || chan > 7 || latm_sample_rate(sfi) == 0) return -1;
  if (peek(b, 11) == 0x2b7) {                        /* extensao SBR/PS retrocompativel */
    get(b, 11);
    if (object_type(b) == 5 && get(b, 1)) {
      if (get(b, 4) == 15) get(b, 24);
      if (peek(b, 11) == 0x548) { get(b, 11); get(b, 1); }
    }
  }
  c->aot = aot; c->sfi = sfi; c->chan = chan;
  return b->err ? -1 : 0;
}
static int stream_mux_config(br *b, latm_ctx *c) {
  c->valid = 0;
  unsigned v = get(b, 1);
  if (v && get(b, 1)) return -1;                     /* audioMuxVersionA != 0: reservado */
  if (v) latm_value(b);                              /* taraBufferFullness */
  get(b, 1);                                         /* allStreamsSameTimeFraming */
  c->subframes = (int)get(b, 6);
  if (get(b, 4) || get(b, 3)) return -1;             /* um programa, uma camada */
  if (!v) { if (specific_config(b, c) < 0) return -1; }
  else {
    int len = (int)latm_value(b), end = b->pos + len;
    if (specific_config(b, c) < 0 || b->pos > end || end > b->bits) return -1;
    b->pos = end;
  }
  if (get(b, 3) != 0) return -1;                     /* frameLengthType 0 */
  get(b, 8);                                         /* latmBufferFullness */
  c->other_bits = 0;
  if (get(b, 1)) {
    if (v) c->other_bits = (int)latm_value(b);
    else { unsigned esc, acc = 0; do { esc = get(b, 1); acc = (acc << 8) | get(b, 8); } while (esc && !b->err); c->other_bits = (int)acc; }
  }
  if (get(b, 1)) get(b, 8);                          /* crcCheckSum */
  if (b->err) return -1;
  c->valid = 1; return 0;
}

int latm_mux_element(latm_ctx *c, const uint8_t *in, int len, latm_frame_cb cb, void *ctx) {
  br b = { in, len * 8, 0, 0 };
  if (!get(&b, 1) && stream_mux_config(&b, c) < 0) return 0;
  if (!c->valid) return 0;
  int out = 0;
  for (int s = 0; s <= c->subframes; s++) {
    int n = 0; unsigned t;
    do { t = get(&b, 8); n += (int)t; } while (t == 255 && !b.err);
    if (b.err || n <= 0 || n > 8184 || b.pos + n * 8 > b.bits) break;
    uint8_t f[8191]; int fl = n + 7;
    f[0] = 0xFF; f[1] = 0xF1;
    f[2] = (uint8_t)(((c->aot - 1) << 6) | (c->sfi << 2) | (c->chan >> 2));
    f[3] = (uint8_t)(((c->chan & 3) << 6) | (fl >> 11));
    f[4] = (uint8_t)(fl >> 3); f[5] = (uint8_t)(((fl & 7) << 5) | 0x1F); f[6] = 0xFC;
    int sh = b.pos & 7; const uint8_t *p = in + (b.pos >> 3);
    if (!sh) memcpy(f + 7, p, (size_t)n);
    else for (int i = 0; i < n; i++) f[7 + i] = (uint8_t)((p[i] << sh) | (p[i + 1] >> (8 - sh)));
    b.pos += n * 8;
    cb(ctx, f, fl); out++;
  }
  return out;
}
int loas_frame_len(const uint8_t *p) {
  if (p[0] != 0x56 || (p[1] & 0xE0) != 0xE0) return -1;
  return 3 + (((p[1] & 0x1F) << 8) | p[2]);
}
int adts_frame_len(const uint8_t *p) {
  if (p[0] != 0xFF || (p[1] & 0xF6) != 0xF0) return -1;
  int n = ((p[3] & 3) << 11) | (p[4] << 3) | (p[5] >> 5);
  return n >= 7 ? n : -1;
}
