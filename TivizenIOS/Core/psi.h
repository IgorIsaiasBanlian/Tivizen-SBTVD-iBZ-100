// Secoes PSI/SI do ISDB-Tb: montagem com CRC, PMT, NIT, SDT, EIT e texto -> UTF-8.
#ifndef PSI_H
#define PSI_H
#include <stdint.h>
#define PSI_MAX_SECTION 4096
typedef struct { uint8_t d[PSI_MAX_SECTION]; int n, active; } psi_section;
typedef void (*psi_cb)(void *ctx, int pid, const uint8_t *sec, int n);

uint32_t psi_crc32(const uint8_t *p, int n);
/* Carga util de um pacote TS com secoes. So entrega secoes completas e com CRC correto. */
void psi_feed(psi_section *s, int pid, const uint8_t *pl, int n, int pusi, psi_cb cb, void *ctx);

typedef struct { int service_id, pcr_pid, vpid, apid, atype, version; } psi_pmt;
int psi_parse_pmt(const uint8_t *s, int n, psi_pmt *out);              /* 1 se tem video H.264 */

/* Nome da emissora e tecla de controle remoto (canal virtual); 1 se achou. */
int psi_parse_nit(const uint8_t *s, int n, char *name, int cap, int *remote_key);
int psi_parse_sdt(const uint8_t *s, int n, int service_id, char *name, int cap);

typedef struct { int start_min, dur_min, following; char title[160], text[512]; } psi_event;  /* start_min: minutos do dia, -1 = indefinido */
int psi_parse_eit(const uint8_t *s, int n, int service_id, psi_event *ev);

/* Texto da norma ABNT NBR 15603 (ISO 8859-15 com codigos de controle) -> UTF-8. */
void psi_text(const uint8_t *s, int n, char *out, int cap);
#endif
