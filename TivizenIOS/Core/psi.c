#include "psi.h"
#include <string.h>

uint32_t psi_crc32(const uint8_t *p, int n) {
  static uint32_t t[256]; static volatile int ready = 0;
  if (!ready) {
    for (unsigned i = 0; i < 256; i++) { uint32_t c = i << 24; for (int k = 0; k < 8; k++) c = (c & 0x80000000u) ? (c << 1) ^ 0x04C11DB7u : c << 1; t[i] = c; }
    ready = 1;
  }
  uint32_t c = 0xFFFFFFFFu;
  while (n-- > 0) c = (c << 8) ^ t[((c >> 24) ^ *p++) & 0xff];
  return c;
}

static int section_len(const uint8_t *d) { return 3 + (((d[1] & 0x0F) << 8) | d[2]); }
static void drain(psi_section *s, int pid, psi_cb cb, void *ctx) {
  while (s->active && s->n >= 3) {
    if (s->d[0] == 0xFF) { s->active = 0; s->n = 0; return; }     /* enchimento */
    int need = section_len(s->d);
    if (need > PSI_MAX_SECTION || need < 7) { s->active = 0; s->n = 0; return; }
    if (s->n < need) return;
    if (psi_crc32(s->d, need) == 0) cb(ctx, pid, s->d, need);
    memmove(s->d, s->d + need, (size_t)(s->n - need)); s->n -= need;
  }
}
static void append(psi_section *s, const uint8_t *p, int n) {
  if (n <= 0) return;
  if (s->n + n > PSI_MAX_SECTION) { s->active = 0; s->n = 0; return; }
  memcpy(s->d + s->n, p, (size_t)n); s->n += n;
}
void psi_feed(psi_section *s, int pid, const uint8_t *pl, int n, int pusi, psi_cb cb, void *ctx) {
  if (n <= 0) return;
  if (pusi) {
    int ptr = pl[0]; pl++; n--;
    if (ptr > n) { s->active = 0; s->n = 0; return; }
    if (s->active && ptr) { append(s, pl, ptr); drain(s, pid, cb, ctx); }
    s->n = 0; s->active = 1; pl += ptr; n -= ptr;
  } else if (!s->active) return;
  append(s, pl, n); drain(s, pid, cb, ctx);
}

int psi_parse_pmt(const uint8_t *s, int n, psi_pmt *o) {
  if (n < 16 || s[0] != 0x02 || !(s[5] & 1)) return 0;
  o->service_id = (s[3] << 8) | s[4]; o->version = (s[5] >> 1) & 31;
  o->pcr_pid = ((s[8] & 0x1F) << 8) | s[9]; o->vpid = o->apid = -1; o->atype = 0;
  int i = 12 + (((s[10] & 0x0F) << 8) | s[11]);
  while (i + 5 <= n - 4) {
    int st = s[i], pid = ((s[i + 1] & 0x1F) << 8) | s[i + 2], il = ((s[i + 3] & 0x0F) << 8) | s[i + 4];
    if (st == 0x1B && o->vpid < 0) o->vpid = pid;
    if ((st == 0x0F || st == 0x11) && o->apid < 0) { o->apid = pid; o->atype = st; }
    i += 5 + il;
  }
  return o->vpid >= 0;
}

/* ---------- texto ---------- */
static int utf8(unsigned c, char *o, int cap) {
  int n = c < 0x80 ? 1 : c < 0x800 ? 2 : 3;
  if (n >= cap) return 0;                                        /* sempre sobra lugar para o \0 */
  if (n == 1) o[0] = (char)c;
  else if (n == 2) { o[0] = (char)(0xC0 | (c >> 6)); o[1] = (char)(0x80 | (c & 63)); }
  else { o[0] = (char)(0xE0 | (c >> 12)); o[1] = (char)(0x80 | ((c >> 6) & 63)); o[2] = (char)(0x80 | (c & 63)); }
  return n;
}
void psi_text(const uint8_t *s, int n, char *out, int cap) {
  int o = 0;
  if (cap <= 0) return;
  for (int i = 0; i < n; i++) {
    unsigned c = s[i];
    if (c == 0x1B) {                                             /* ESC intermediarios... final */
      while (i + 1 < n && s[i + 1] >= 0x20 && s[i + 1] <= 0x2F) i++;
      if (i + 1 < n) i++;
      continue;
    }
    if (c == 0x0D || c == 0x0A) c = ' ';
    else if (c < 0x20 || (c >= 0x7F && c <= 0xA0)) { if (c == 0xA0) c = ' '; else continue; }
    else switch (c) {                                            /* diferencas da ISO 8859-15 */
      case 0xA4: c = 0x20AC; break; case 0xA6: c = 0x160; break; case 0xA8: c = 0x161; break;
      case 0xB4: c = 0x17D; break;  case 0xB8: c = 0x17E; break; case 0xBC: c = 0x152; break;
      case 0xBD: c = 0x153; break;  case 0xBE: c = 0x178; break; default: break;
    }
    if (c == ' ' && (o == 0 || out[o - 1] == ' ')) continue;
    int k = utf8(c, out + o, cap - o); if (!k) break; o += k;
  }
  while (o > 0 && out[o - 1] == ' ') o--;
  out[o] = 0;
}

/* ---------- SI ---------- */
static const uint8_t *descriptor(const uint8_t *d, int n, int tag, int *len) {
  for (int i = 0; i + 2 <= n; i += 2 + d[i + 1]) {
    if (i + 2 + d[i + 1] > n) break;
    if (d[i] == tag) { *len = d[i + 1]; return d + i + 2; }
  }
  return 0;
}
int psi_parse_nit(const uint8_t *s, int n, char *name, int cap, int *key) {
  if (n < 16 || s[0] != 0x40) return 0;
  int nl = ((s[8] & 0x0F) << 8) | s[9], i = 10 + nl, end = n - 4, len;
  if (i + 2 > end) return 0;
  const uint8_t *netname = descriptor(s + 10, nl, 0x40, &len); int netlen = netname ? len : 0;
  i += 2;
  while (i + 6 <= end) {
    int dl = ((s[i + 4] & 0x0F) << 8) | s[i + 5];
    if (i + 6 + dl > end) break;
    const uint8_t *d = descriptor(s + i + 6, dl, 0xCD, &len);     /* TS_information_descriptor */
    if (d && len >= 2) {
      int l = d[1] >> 2; if (l > len - 2) l = len - 2;
      *key = d[0]; psi_text(d + 2, l, name, cap);
      if (name[0]) return 1;
      if (netname) psi_text(netname, netlen, name, cap);
      return 1;
    }
    i += 6 + dl;
  }
  return 0;
}
int psi_parse_sdt(const uint8_t *s, int n, int sid, char *name, int cap) {
  if (n < 15 || s[0] != 0x42) return 0;
  int i = 11, end = n - 4, len;
  while (i + 5 <= end) {
    int id = (s[i] << 8) | s[i + 1], dl = ((s[i + 3] & 0x0F) << 8) | s[i + 4];
    if (i + 5 + dl > end) break;
    if (id == sid) {
      const uint8_t *d = descriptor(s + i + 5, dl, 0x48, &len);
      if (d && len >= 3) {
        int pl = d[1];
        if (2 + pl < len) { int nl = d[2 + pl]; if (3 + pl + nl > len) nl = len - 3 - pl; psi_text(d + 3 + pl, nl, name, cap); return name[0] != 0; }
      }
    }
    i += 5 + dl;
  }
  return 0;
}
static int bcd(int v) { return (v >> 4) * 10 + (v & 15); }
int psi_parse_eit(const uint8_t *s, int n, int sid, psi_event *ev) {
  if (n < 30 || s[0] != 0x4E || !(s[5] & 1)) return 0;            /* atual/seguinte deste TS */
  if (((s[3] << 8) | s[4]) != sid || s[6] > 1) return 0;
  const uint8_t *e = s + 14; int dl = ((e[10] & 0x0F) << 8) | e[11], len;
  if (14 + 12 + dl > n - 4) return 0;
  const uint8_t *d = descriptor(e + 12, dl, 0x4D, &len);
  if (!d || len < 5) return 0;
  int nl = d[3]; if (4 + nl > len) return 0;
  int tl = 5 + nl <= len ? d[4 + nl] : 0; if (5 + nl + tl > len) tl = len - 5 - nl;
  psi_text(d + 4, nl, ev->title, sizeof ev->title);
  psi_text(d + 5 + nl, tl > 0 ? tl : 0, ev->text, sizeof ev->text);
  ev->start_min = e[4] == 0xFF ? -1 : bcd(e[4]) * 60 + bcd(e[5]);
  ev->dur_min = e[7] == 0xFF ? 0 : bcd(e[7]) * 60 + bcd(e[8]);
  ev->following = s[6];
  return ev->title[0] != 0;
}
