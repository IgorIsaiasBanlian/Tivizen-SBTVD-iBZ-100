// dispatch, ExternalAccessory e um acessorio falso ligado ao simulador, para rodar o app no Linux.
#include "fakes.h"
#include "channels.h"

@interface Runner : NSObject @end
@implementation Runner
+ (void)run:(void (^)(void))b { b(); }
+ (void)later:(NSArray *)a { [self performSelector:@selector(run:) withObject:a[0] afterDelay:[a[1] doubleValue]]; }
@end
static id gMain = @"main"; static NSRecursiveLock *gLock;
dispatch_queue_t dispatch_queue_create(const char *n, int a) { if (!gLock) gLock = [NSRecursiveLock new]; return @"serial"; }
dispatch_queue_t dispatch_get_main_queue(void) { return gMain; }
void dispatch_async(dispatch_queue_t q, void (^b)(void)) { if (q == gMain) [Runner performSelectorOnMainThread:@selector(run:) withObject:[b copy] waitUntilDone:NO]; else dispatch_sync(q, b); }
void dispatch_sync(dispatch_queue_t q, void (^b)(void)) { [gLock lock]; b(); [gLock unlock]; }
void dispatch_once(dispatch_once_t *o, void (^b)(void)) { @synchronized([Runner class]) { if (!*o) { *o = 1; b(); } } }
dispatch_time_t dispatch_time(int64_t base, int64_t ns) { return base + ns; }
void dispatch_after(dispatch_time_t t, dispatch_queue_t q, void (^b)(void)) { [Runner performSelectorOnMainThread:@selector(later:) withObject:@[[b copy], @((double)t / 1e9)] waitUntilDone:NO]; }

NSString *const EAAccessoryDidConnectNotification = @"con", *const EAAccessoryDidDisconnectNotification = @"dis", *const EAAccessoryKey = @"key";
@implementation EAAccessoryInternal @end
@implementation EAAccessory
- (id)init { if ((self = [super init])) _internal = [EAAccessoryInternal new]; return self; }
- (void)setProtocolStrings:(NSArray *)p { _internal->_protocols = p; }
- (NSArray *)protocolStrings { return _internal->_protocols; }
@end
@implementation EAAccessoryManager
+ (EAAccessoryManager *)sharedAccessoryManager { static EAAccessoryManager *m; if (!m) m = [self new]; return m; }
- (void)registerForLocalNotifications {}
- (NSArray *)connectedAccessories { return gAccessories ?: @[]; }
@end

sim_dongle *gSim; NSMutableData *gRx; int gOpen, gSessions; NSObject *gGuard; BOOL gRefuse; NSArray *gAccessories; static id gIn;
@interface FakeStream : NSObject { @public __weak id _d; NSThread *_t; BOOL _isOut, _open; } @end
@implementation FakeStream
- (void)setDelegate:(id)d { _d = d; } - (id)delegate { return _d; }
- (void)scheduleInRunLoop:(NSRunLoop *)r forMode:(NSString *)m { _t = [NSThread currentThread]; }
- (void)removeFromRunLoop:(NSRunLoop *)r forMode:(NSString *)m { _t = nil; }
- (void)fire:(NSNumber *)e { if (_open && _d) [_d stream:(id)self handleEvent:[e unsignedIntegerValue]]; }
- (void)post:(NSStreamEvent)e { if (_t) [self performSelector:@selector(fire:) onThread:_t withObject:@(e) waitUntilDone:NO]; }
- (void)open { _open = YES; @synchronized(gGuard) { gOpen++; } [self post:NSStreamEventOpenCompleted]; if (_isOut) [self post:NSStreamEventHasSpaceAvailable]; }
- (void)close { if (_open) @synchronized(gGuard) { gOpen--; } _open = NO; }
- (NSError *)streamError { return nil; }
- (BOOL)hasSpaceAvailable { return _open; }
- (NSInteger)write:(const uint8_t *)b maxLength:(NSUInteger)n { if (n > 61) n = 61; @synchronized(gGuard) { if (gSim) sim_write(gSim, b, (int)n); } return (NSInteger)n; }   // aceita aos pedacos
- (BOOL)hasBytesAvailable { @synchronized(gGuard) { return _open && gRx.length > 0; } }
- (NSInteger)read:(uint8_t *)b maxLength:(NSUInteger)n { @synchronized(gGuard) { if (n > gRx.length) n = gRx.length; if (n > 777) n = 777; [gRx getBytes:b length:n]; [gRx replaceBytesInRange:NSMakeRange(0, n) withBytes:NULL length:0]; return (NSInteger)n; } }
@end
@implementation EASession { FakeStream *_i, *_o; }
- (id)initWithAccessory:(EAAccessory *)a forProtocol:(NSString *)p {
  if (gRefuse) return nil;
  if ((self = [super init])) { _i = [FakeStream new]; _o = [FakeStream new]; _o->_isOut = YES; @synchronized(gGuard) { gSessions++; gRx.length = 0; gIn = _i; if (gSim) sim_reopen(gSim); } }
  return self;
}
- (NSInputStream *)inputStream { return (id)_i; } - (NSOutputStream *)outputStream { return (id)_o; }
@end
void simOut(void *c, const uint8_t *d, int n) { [gRx appendBytes:d length:(NSUInteger)n]; }
@interface SimThread : NSObject @end
@implementation SimThread
- (void)go { while (1) @autoreleasepool { id i = nil; @synchronized(gGuard) { if (gSim) sim_tick(gSim, (uint32_t)([[NSProcessInfo processInfo] systemUptime] * 1000)); if (gRx.length) i = gIn; } if (i) [i post:NSStreamEventHasBytesAvailable]; usleep(20000); } }
@end

void plug(sim_kind k, NSData *clip, NSData *fw) {
  sim_config c; memset(&c, 0, sizeof c); c.kind = k; c.ts = clip.bytes; c.ts_n = (int)clip.length; c.ts_ms = 20000; c.channels[0] = channel_freq_hz(16); c.channels[1] = channel_freq_hz(19);
  @synchronized(gGuard) { sim_free(gSim); gSim = sim_new(&c, simOut, NULL); sim_expect_firmware(gSim, fw.bytes, (int)fw.length); gRx.length = 0; }
  EAAccessory *a = [EAAccessory new]; static NSUInteger cid; a.connectionID = ++cid; a.name = @"tivizen"; a.manufacturer = @"iCube"; a.modelNumber = @"iBZ-100"; a.protocolStrings = @[@"com.exemplo.tivizen"]; a.connected = YES;
  gAccessories = @[a]; [[NSNotificationCenter defaultCenter] postNotificationName:EAAccessoryDidConnectNotification object:nil userInfo:@{ EAAccessoryKey: a }];
}
void unplug(void) { EAAccessory *a = gAccessories[0]; gAccessories = nil; [[NSNotificationCenter defaultCenter] postNotificationName:EAAccessoryDidDisconnectNotification object:nil userInfo:@{ EAAccessoryKey: a }]; }
void fakes_start(void) { gGuard = [NSObject new]; gRx = [NSMutableData data]; [NSThread detachNewThreadSelector:@selector(go) toTarget:[SimThread new] withObject:nil]; }
