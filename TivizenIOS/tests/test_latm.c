#include "../Core/ts_hls.h"
#include <stdio.h>
#include <stdlib.h>
int main(int argc, char **argv){
  FILE *f = fopen(argv[1], "rb"); fseek(f,0,SEEK_END); long n = ftell(f); rewind(f);
  uint8_t *b = malloc(n); fread(b,1,n,f); fclose(f);
  latm_state st = {0}; uint8_t *o = malloc(n*2); int total = 0, frames = 0;
  long p = 0; FILE *out = fopen(argv[2], "wb");
  while (p + 3 <= n) { int ml = ((b[p+1]&0x1F)<<8)|b[p+2]; int w = latm_to_adts(&st, b+p, 3+ml, o, n*2); fwrite(o,1,w,out); total += w; frames += w>0; p += 3+ml; }
  fclose(out); printf("latm frames converted: %d, adts bytes %d (aot=%d sfi=%d chan=%d)\n", frames, total, st.aot, st.sfi, st.chan); return 0;
}
