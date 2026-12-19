#include "../Core/ts_hls.h"
#include <stdio.h>
#include <stdlib.h>
static int nseg; static const char *outdir;
static void on_seg(void *c, const uint8_t *d, int n, double dur){
  char p[256]; snprintf(p, sizeof p, "%s/seg%d.ts", outdir, nseg); FILE *f = fopen(p, "wb"); fwrite(d, 1, n, f); fclose(f);
  printf("segment %d: %d bytes, %.3f s\n", nseg++, n, dur); (void)c;
}
static void on_pids(void *c, int pmt, int v, int a, int pcr){ printf("pids: pmt=0x%x video=0x%x audio=0x%x pcr=0x%x\n", pmt, v, a, pcr); (void)c; }
int main(int argc, char **argv){
  outdir = argv[2]; FILE *f = fopen(argv[1], "rb"); fseek(f,0,SEEK_END); long n = ftell(f); rewind(f);
  uint8_t *b = malloc(n); fread(b,1,n,f); fclose(f);
  tvz_ts_cb cb = { on_pids, on_seg, 0 }; tvz_ts *t = tvz_ts_new(&cb);
  srand(7); long p = 0; while (p < n) { int c = 1 + rand() % 3000; if (p + c > n) c = n - p; tvz_ts_feed(t, b + p, c); p += c; }
  int v,a,at,np; tvz_ts_info(t,&v,&a,&at,&np); printf("has_service=%d packets=%d atype=0x%x\n", tvz_ts_has_service(t), np, at);
  tvz_ts_free(t); return 0;
}
