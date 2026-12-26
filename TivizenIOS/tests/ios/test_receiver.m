// Executa a camada Objective-C do app (threads, sessao, busca, gravacao) com um acessorio falso ligado ao simulador.
#import "TVZInspector.h"
#import "TVZLog.h"
#import "TVZReceiver.h"
#include "channels.h"
#include "sim_dongle.h"

#include "fakes.h"

static NSArray *gDeclared; static NSArray *gRegistered;
@implementation TVZInspector
+ (NSArray *)accessories { return gAccessories ?: @[]; }
+ (NSArray *)protocolsOfAccessory:(EAAccessory *)a { return a.protocolStrings; }
+ (NSArray *)declaredProtocols { return gDeclared; }
+ (BOOL)declareProtocols:(NSArray *)p { gRegistered = p; return YES; }
+ (NSString *)report { return @""; }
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
static BOOL hasSync(NSData *d) { return d.length > 188 * 10 && ((const uint8_t *)d.bytes)[0] == 0x47 && d.length % 188 == 0; }

int main(void) {
  @autoreleasepool {
    gDeclared = @[@"com.outro"];
    for (NSString *k in @[@"channels", @"channelsDemo"]) [[NSUserDefaults standardUserDefaults] removeObjectForKey:k];
    NSData *fw = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"isdbt_rio" ofType:@"inp"]], *clip = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"demo" ofType:@"ts"]];
    CHECK(fw.length && clip.length, "recursos nao encontrados em %s", [[NSBundle mainBundle] resourcePath].UTF8String);
    fakes_start();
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
