// Log do sistema do iOS: aqui sempre vazio.
#include <strings.h>
#include <string.h>
#include <time.h>
typedef void *aslmsg, *aslresponse;
enum { ASL_TYPE_QUERY, ASL_QUERY_OP_GREATER_EQUAL = 3, ASL_QUERY_OP_NUMERIC = 0x80 };
#define ASL_KEY_TIME "Time"
#define ASL_KEY_SENDER "Sender"
#define ASL_KEY_MSG "Message"
static inline aslmsg asl_new(int t) { return (void *)1; } static inline int asl_set_query(aslmsg m, const char *k, const char *v, int o) { return 0; }
static inline aslresponse asl_search(void *c, aslmsg m) { return 0; } static inline aslmsg aslresponse_next(aslresponse r) { return 0; }
static inline const char *asl_get(aslmsg m, const char *k) { return 0; } static inline void aslresponse_free(aslresponse r) {} static inline void asl_free(aslmsg m) {}
