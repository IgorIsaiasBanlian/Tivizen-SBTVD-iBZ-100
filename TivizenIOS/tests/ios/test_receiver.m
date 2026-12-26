// Executa a camada Objective-C do app (threads, sessao, busca, gravacao) com um acessorio falso ligado ao simulador.
#import "TVZInspector.h"
#import "TVZLog.h"
#import "TVZReceiver.h"
#include "channels.h"
#include "sim_dongle.h"

#pragma mark - remendos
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
@implementation EAAccessory @end
@implementation EAAccessoryManager
+ (EAAccessoryManager *)sharedAccessoryManager { static EAAccessoryManager *m; if (!m) m = [self new]; return m; }
- (void)registerForLocalNotifications {}
@end

static sim_dongle *gSim; static NSMutableData *gRx; static id gIn; static int gOpen, gSessions; static NSObject *gGuard; static BOOL gRefuse;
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
static NSArray *gAccessories; static NSArray *gDeclared; static NSArray *gRegistered;
@implementation TVZInspector
+ (NSArray *)accessories { return gAccessories ?: @[]; }
+ (NSArray *)protocolsOfAccessory:(EAAccessory *)a { return a.protocolStrings; }
+ (NSArray *)declaredProtocols { return gDeclared; }
+ (BOOL)declareProtocols:(NSArray *)p { gRegistered = p; return YES; }
+ (NSString *)report { return @""; }
@end
static void simOut(void *c, const uint8_t *d, int n) { [gRx appendBytes:d length:(NSUInteger)n]; }
@interface SimThread : NSObject @end
@implementation SimThread
- (void)go { while (1) @autoreleasepool { id i = nil; @synchronized(gGuard) { if (gSim) sim_tick(gSim, (uint32_t)([[NSProcessInfo processInfo] systemUptime] * 1000)); if (gRx.length) i = gIn; } if (i) [i post:NSStreamEventHasBytesAvailable]; usleep(20000); } }
@end

#pragma mark - testes
static int fails, checks;
#define CHECK(c, ...) do { checks++; if (!(c)) { fails++; printf("  FALHOU (linha %d) ", __LINE__); printf(__VA_ARGS__); printf("\n"); } } while (0)
@interface Watcher : NSObject <TVZReceiverDelegate> { @public NSURL *_url; int _failed, _scanEnds, _scanFound, _offMain; NSArray *_disc; } @end
@implementation Watcher
- (void)m { if (![NSThread isMainThread]) _offMain++; }
- (void)receiverPhaseChanged:(TVZReceiver *)r { [self m]; } - (void)receiverSignalChanged:(TVZReceiver *)r { [self m]; }
- (void)receiverChannelsChanged:(TVZReceiver *)r { [self m]; } - (void)receiverProgramChanged:(TVZReceiver *)r { [self m]; }
- (void)receiver:(TVZReceiver *)r streamReady:(NSURL *)u { [self m]; _url = u; }
- (void)receiver:(TVZReceiver *)r tuneFailed:(int)c { [self m]; _failed = c; }
- (void)receiver:(TVZReceiver *)r scanningChannel:(int)c index:(int)i of:(int)n found:(int)f { [self m]; if (!c) { _scanEnds++; _scanFound = f; } }
- (void)receiver:(TVZReceiver *)r discoveredProtocols:(NSArray *)p saved:(BOOL)s { [self m]; _disc = p; }
@end
static BOOL until(double secs, BOOL (^ok)(void)) {
  NSDate *end = [NSDate dateWithTimeIntervalSinceNow:secs];
  while (!ok() && [end timeIntervalSinceNow] > 0) @autoreleasepool { [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.02]]; }
  return ok();
}
static void plug(sim_kind k, NSData *clip, NSData *fw) {
  sim_config c; memset(&c, 0, sizeof c); c.kind = k; c.ts = clip.bytes; c.ts_n = (int)clip.length; c.ts_ms = 20000; c.channels[0] = channel_freq_hz(16); c.channels[1] = channel_freq_hz(19);
  @synchronized(gGuard) { sim_free(gSim); gSim = sim_new(&c, simOut, NULL); sim_expect_firmware(gSim, fw.bytes, (int)fw.length); gRx.length = 0; }
  EAAccessory *a = [EAAccessory new]; static NSUInteger cid; a.connectionID = ++cid; a.name = @"tivizen"; a.manufacturer = @"iCube"; a.modelNumber = @"iBZ-100"; a.protocolStrings = @[@"com.exemplo.tivizen"];
  gAccessories = @[a]; [[NSNotificationCenter defaultCenter] postNotificationName:EAAccessoryDidConnectNotification object:nil userInfo:@{ EAAccessoryKey: a }];
}
static void unplug(void) { EAAccessory *a = gAccessories[0]; gAccessories = nil; [[NSNotificationCenter defaultCenter] postNotificationName:EAAccessoryDidDisconnectNotification object:nil userInfo:@{ EAAccessoryKey: a }]; }
static BOOL hasSync(NSData *d) { return d.length > 188 * 10 && ((const uint8_t *)d.bytes)[0] == 0x47 && d.length % 188 == 0; }

int main(void) {
  @autoreleasepool {
    gGuard = [NSObject new]; gRx = [NSMutableData data]; gDeclared = @[@"com.outro"];
    for (NSString *k in @[@"channels", @"channelsDemo"]) [[NSUserDefaults standardUserDefaults] removeObjectForKey:k];
    NSData *fw = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"isdbt_rio" ofType:@"inp"]], *clip = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"demo" ofType:@"ts"]];
    CHECK(fw.length && clip.length, "recursos nao encontrados em %s", [[NSBundle mainBundle] resourcePath].UTF8String);
    SimThread *st = [SimThread new]; [NSThread detachNewThreadSelector:@selector(go) toTarget:st withObject:nil];
    TVZReceiver *r = [TVZReceiver new]; Watcher *w = [Watcher new]; r.delegate = w;

    printf("- sem dongle\n"); [r connect]; CHECK(until(3, ^{ return (BOOL)(r.phase == TVZPhaseNoAccessory); }), "fase %d", r.phase);

    printf("- dongle encaixado, protocolo nao declarado\n"); plug(SIM_TVNB, clip, fw);
    CHECK(until(15, ^{ return (BOOL)(r.phase == TVZPhaseReady); }), "nao ficou pronto: fase %d", r.phase);
    CHECK([gRegistered isEqual:@[@"com.exemplo.tivizen"]] && [w->_disc isEqual:gRegistered], "protocolo descoberto nao foi registrado"); CHECK([r.deviceInfo hasPrefix:@"tivizen SIMULADO"], "info: %s", r.deviceInfo.UTF8String);
    sim_report rep; @synchronized(gGuard) { sim_get_report(gSim, &rep); } CHECK(rep.ucode_crc_ok, "microcodigo diferente");

    printf("- busca de canais\n"); [r scanFrom:14 to:20]; CHECK(until(30, ^{ return (BOOL)(w->_scanEnds == 1); }), "busca nao terminou");
    until(0.3, ^{ return NO; }); CHECK(r.channels.count == 2 && !r.scanning, "achou %d canais", (int)r.channels.count);
    if (r.channels.count == 2) CHECK([r.channels[0][@"ch"] intValue] == 16 && [r.channels[0][@"name"] hasPrefix:@"TV Demonstra"] && [r.channels[0][@"key"] intValue] == 5, "lista: %s", [r.channels description].UTF8String);

    printf("- assistir, gravar, trocar\n"); [r tune:16]; CHECK(until(12, ^{ return (BOOL)(w->_url != nil); }), "video nao ficou pronto"); CHECK(r.phase == TVZPhaseLive && r.channel == 16, "fase %d canal %d", r.phase, r.channel);
    NSData *pl = [NSData dataWithContentsOfURL:w->_url]; CHECK([[[NSString alloc] initWithData:pl encoding:NSASCIIStringEncoding] hasPrefix:@"#EXTM3U"], "playlist");
    [r setRecordingOn:YES]; CHECK(until(2, ^{ return r.recording; }), "nao gravou"); until(4, ^{ return NO; }); CHECK(r.nowText && r.nextText && r.signalPercent == 80 && r.battery == 80, "agora=%s sinal=%d bateria=%d", r.nowText.UTF8String, r.signalPercent, r.battery);
    NSURL *old = w->_url; w->_url = nil; [r tune:19]; CHECK(until(12, ^{ return (BOOL)(w->_url && ![w->_url isEqual:old]); }), "troca de canal"); CHECK(!r.recording, "gravacao deveria parar na troca");
    NSString *dir = TVZDocumentsPath(@""); NSString *rec = nil; for (NSString *f in [[NSFileManager defaultManager] contentsOfDirectoryAtPath:dir error:NULL]) if ([f hasPrefix:@"TV_canal16"]) rec = f;
    CHECK(rec && hasSync([NSData dataWithContentsOfFile:[dir stringByAppendingPathComponent:rec]]), "arquivo da gravacao");
    [r tune:18]; CHECK(until(8, ^{ return (BOOL)(w->_failed == 18); }), "canal vazio deveria avisar"); CHECK(until(1, ^{ return (BOOL)(r.phase == TVZPhaseReady); }), "fase %d", r.phase);

    printf("- cancelar busca no meio nao sintoniza sozinho\n"); w->_url = nil; [r scanFrom:15 to:30]; until(0.6, ^{ return NO; }); [r cancelScan]; until(4, ^{ return NO; }); CHECK(r.phase == TVZPhaseReady && !w->_url && !r.scanning, "fase %d", r.phase); CHECK(r.channels.count == 2, "a lista encolheu para %d", (int)r.channels.count);

    printf("- puxar o dongle durante a TV e encaixar um que fala Siano\n"); [r tune:16]; until(12, ^{ return (BOOL)(w->_url != nil); }); unplug(); CHECK(until(3, ^{ return (BOOL)(r.phase == TVZPhaseNoAccessory); }), "fase %d", r.phase); until(0.2, ^{ return NO; }); CHECK(gOpen == 0, "streams abertos: %d", gOpen);
    int before = gSessions; plug(SIM_SMS, clip, fw); CHECK(until(30, ^{ return (BOOL)(r.phase == TVZPhaseReady); }), "Siano: fase %d", r.phase); CHECK(gSessions - before == 3, "sessoes: %d", gSessions - before);
    w->_url = nil; [r tune:19]; CHECK(until(12, ^{ return (BOOL)(w->_url != nil); }), "Siano: video");

    printf("- demonstracao e volta\n"); w->_url = nil; [r setDemoMode:YES]; CHECK(until(10, ^{ return (BOOL)(r.phase == TVZPhaseReady && r.demo); }), "demo: fase %d", r.phase); [r tune:33]; CHECK(until(12, ^{ return (BOOL)(w->_url != nil); }), "demo: video");
    [r setDemoMode:NO]; CHECK(until(30, ^{ return (BOOL)(r.phase == TVZPhaseReady); }), "volta da demo: fase %d", r.phase); CHECK(r.channels.count == 2, "canais reais preservados");

    printf("- dongle mudo e sessao recusada\n"); unplug(); until(1, ^{ return NO; }); plug(SIM_MUDO, clip, fw); CHECK(until(20, ^{ return (BOOL)(r.phase == TVZPhaseFailed); }), "mudo: fase %d", r.phase);
    unplug(); until(1, ^{ return NO; }); gRefuse = YES; plug(SIM_TVNB, clip, fw); CHECK(until(5, ^{ return (BOOL)(r.phase == TVZPhaseFailed); }), "recusa: fase %d", r.phase);
    CHECK(w->_offMain == 0, "avisos fora da thread principal: %d", w->_offMain);
    printf("%d verificacoes, %d falhas\n", checks, fails); if (fails) printf("%s\n", TVZLogText().UTF8String); fflush(stdout); _exit(fails != 0);
  }
}
