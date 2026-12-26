// Pedacos do iOS que o GNUstep nao tem, so o bastante para executar TVZReceiver.m no Linux.
#import <Foundation/Foundation.h>
typedef id dispatch_queue_t; typedef long dispatch_once_t; typedef int64_t dispatch_time_t;
#define DISPATCH_QUEUE_SERIAL 0
#define DISPATCH_TIME_NOW 0
#ifndef NSEC_PER_MSEC
#define NSEC_PER_MSEC 1000000LL
#endif
dispatch_queue_t dispatch_queue_create(const char *n, int a);
dispatch_queue_t dispatch_get_main_queue(void);
void dispatch_async(dispatch_queue_t q, void (^b)(void));
void dispatch_sync(dispatch_queue_t q, void (^b)(void));
void dispatch_once(dispatch_once_t *o, void (^b)(void));
dispatch_time_t dispatch_time(int64_t base, int64_t ns);
void dispatch_after(dispatch_time_t t, dispatch_queue_t q, void (^b)(void));
