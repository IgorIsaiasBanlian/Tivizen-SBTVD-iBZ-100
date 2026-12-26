#import "TVZReceiver.h"
#import "TVZInspector.h"
#import "TVZLog.h"
#import <UIKit/UIKit.h>
#include "channels.h"
#include "dongle.h"
#include "hls_server.h"
#include "sim_dongle.h"
#include "ts_hls.h"

#define CAPTURE_LIMIT (6 * 1024 * 1024)
#define MIN_FREE_DISK (200LL * 1024 * 1024)

@interface TVZReceiver () <NSStreamDelegate>
@property (nonatomic, readwrite) TVZPhase phase;
@property (nonatomic, readwrite) int channel, signalPercent, battery;
@property (nonatomic, readwrite, copy) NSArray *channels;
@property (nonatomic, readwrite, copy) NSString *nowText, *nextText, *deviceInfo;
@property (nonatomic, readwrite) BOOL demo, scanning, recording;
@end

@implementation TVZReceiver {
  // ---- daqui para baixo, so a thread de trabalho ----
  NSThread *_thread;
  dongle *_dg; ts_hls *_ts; hls_server *_hls; NSData *_firmware;
  EASession *_session; EAAccessory *_acc; NSInputStream *_in; NSOutputStream *_out;
  NSMutableData *_tx; NSArray *_candidates; NSUInteger _candidate; BOOL _started, _wantReopen, _wantNext, _wantClose; uint32_t _tOpen;
  sim_dongle *_sim; NSData *_clip; NSMutableData *_simRx;
  int _tuned, _wanted; BOOL _live, _announced;
  NSArray *_scanList; int _scanIndex; NSMutableArray *_scanFound; uint32_t _scanUntil; BOOL _scanLocked;
  char _name[160]; int _key; BOOL _isDemo;
  FILE *_rec; FILE *_cap; long _capBytes; int _reconnects;
}

static uint32_t nowMs(void) { return (uint32_t)(unsigned long long)([[NSProcessInfo processInfo] systemUptime] * 1000.0); }
#define SELF ((__bridge TVZReceiver *)ctx)

#pragma mark - callbacks do nucleo C
static void cbWrite(void *ctx, const uint8_t *d, int n) { [SELF transmit:d length:n]; }
static void cbLog(void *ctx, const char *l) { (void)ctx; NSString *s = [NSString stringWithUTF8String:l]; if (s) TVZLogLine(s); }
static void cbState(void *ctx, dongle_state s) { [SELF dongleState:s]; }
static void cbTuned(void *ctx, uint32_t hz, int ok) { [SELF tunedHz:hz ok:ok]; }
static void cbSignal(void *ctx, const dongle_signal *s) { int p = s->percent, b = s->battery; TVZReceiver *r = SELF; [r main:^{ r.signalPercent = p; r.battery = b; [r.delegate receiverSignalChanged:r]; }]; }
static void cbTS(void *ctx, const uint8_t *d, int n) { TVZReceiver *r = SELF; ts_hls_feed(r->_ts, d, n); }
static void cbReopen(void *ctx) { SELF->_wantReopen = YES; }
static void cbService(void *ctx, const psi_pmt *p) { (void)ctx; TVZLog(@"Servico 0x%x: video 0x%x, audio 0x%x (tipo 0x%x)", p->service_id, p->vpid, p->apid, p->atype); }
static void cbName(void *ctx, const char *n, int key) { [SELF gotName:n key:key]; }
static void cbEvent(void *ctx, const psi_event *e) { [SELF gotEvent:e]; }
static void cbSegment(void *ctx, const uint8_t *d, int n, double dur, int disc) { [SELF segment:d length:n duration:dur discontinuity:disc]; }
static void cbSim(void *ctx, const uint8_t *d, int n) { [SELF->_simRx appendBytes:d length:(NSUInteger)n]; }

#pragma mark - criacao
- (id)init {
  if ((self = [super init])) {
    _signalPercent = _battery = -1;
    _channels = [[NSUserDefaults standardUserDefaults] arrayForKey:@"channels"] ?: @[];
    static const dongle_cb dc = { cbWrite, cbLog, cbState, cbTuned, cbSignal, cbTS, cbReopen };
    static const ts_hls_cb tc = { cbService, cbName, cbEvent, cbSegment };
    void *ctx = (__bridge void *)self;
    _dg = dongle_new(&dc, ctx); _ts = ts_hls_new(&tc, ctx); _hls = hls_new();
    if (hls_start(_hls) != 0) TVZLog(@"ERRO: o servidor de video local nao abriu.");
    _firmware = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"isdbt_rio" ofType:@"inp"]];
    dongle_set_firmware(_dg, _firmware.bytes, (int)_firmware.length);
    if (!_firmware) TVZLog(@"ERRO: isdbt_rio.inp nao esta no app.");
    _tx = [NSMutableData data]; _simRx = [NSMutableData data];
    _thread = [[NSThread alloc] initWithTarget:self selector:@selector(threadMain) object:nil];
    _thread.name = @"tvz.receiver"; _thread.stackSize = 1 << 20; [_thread start];
    NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
    [nc addObserver:self selector:@selector(accessoryArrived:) name:EAAccessoryDidConnectNotification object:nil];
    [nc addObserver:self selector:@selector(accessoryLeft:) name:EAAccessoryDidDisconnectNotification object:nil];
    [[EAAccessoryManager sharedAccessoryManager] registerForLocalNotifications];
  }
  return self;
}
- (void)threadMain {
  @autoreleasepool {
    [NSThread setThreadPriority:0.7];
    NSTimer *t = [NSTimer timerWithTimeInterval:0.05 target:self selector:@selector(tick) userInfo:nil repeats:YES];
    [[NSRunLoop currentRunLoop] addTimer:t forMode:NSDefaultRunLoopMode];
  }
  while (1) @autoreleasepool { [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate distantFuture]]; }
}
- (void)runBlock:(void (^)(void))b { @autoreleasepool { b(); [self settle]; } }
- (void)work:(void (^)(void))b { [self performSelector:@selector(runBlock:) onThread:_thread withObject:[b copy] waitUntilDone:NO]; }
- (void)main:(void (^)(void))b { dispatch_async(dispatch_get_main_queue(), b); }
- (void)publishPhase:(TVZPhase)p {
  int ch = _tuned; NSString *info = [NSString stringWithUTF8String:dongle_info(_dg)] ?: @"";
  [self main:^{
    self.phase = p; self.channel = p == TVZPhaseLive || p == TVZPhaseTuning ? ch : 0; self.deviceInfo = info;
    if (p < TVZPhaseTuning) self.signalPercent = -1;
    [self.delegate receiverPhaseChanged:self];
  }];
}

#pragma mark - interface publica
- (void)connect { [self work:^{ self->_reconnects = 0; if (!self->_sim && !self->_session) [self openAccessory]; }]; }
- (void)disconnect { [self work:^{ [self closeAll:YES]; [self publishPhase:TVZPhaseIdle]; }]; }
- (void)setDemoMode:(BOOL)on {
  self.demo = on; NSArray *saved = [[NSUserDefaults standardUserDefaults] arrayForKey:on ? @"channelsDemo" : @"channels"] ?: @[];
  self.channels = saved; [self.delegate receiverChannelsChanged:self];
  [self work:^{
    [self closeAll:YES]; self->_isDemo = on;
    if (on) [self openDemo]; else [self openAccessory];
  }];
}
- (void)tune:(int)ch { [self work:^{ [self endScan:NO]; [self tuneNow:ch]; }]; }
- (void)stopTV { [self work:^{ self->_live = NO; self->_wanted = 0; [self stopRecording]; dongle_stop(self->_dg, nowMs()); }]; }
- (void)scanFrom:(int)a to:(int)b {
  NSMutableArray *l = [NSMutableArray array]; for (int c = a; c <= b; c++) [l addObject:@(c)];
  [self work:^{
    if (dongle_get_state(self->_dg) < DG_READY || dongle_get_state(self->_dg) == DG_FAILED) return;
    [self stopRecording]; self->_scanList = l; self->_scanIndex = -1; self->_scanFound = [NSMutableArray array]; self->_scanLocked = NO;
    [self main:^{ self.scanning = YES; }]; [self scanNext];
  }];
}
- (void)cancelScan { [self work:^{ [self endScan:YES]; self->_wanted = 0; dongle_stop(self->_dg, nowMs()); }]; }
- (void)removeChannelAtIndex:(NSUInteger)i {
  NSMutableArray *a = [self.channels mutableCopy]; if (i >= a.count) return;
  [a removeObjectAtIndex:i]; [self saveChannels:a];
}
- (void)saveChannels:(NSArray *)a {                               // thread principal
  self.channels = a; NSUserDefaults *u = [NSUserDefaults standardUserDefaults];
  [u setObject:a forKey:self.demo ? @"channelsDemo" : @"channels"]; [u synchronize];
  [self.delegate receiverChannelsChanged:self];
}
- (void)setRecordingOn:(BOOL)on { [self work:^{ if (on) [self startRecording]; else [self stopRecording]; }]; }
- (void)becameActive {
  [self work:^{
    int moved = hls_revive(self->_hls); if (moved) TVZLog(@"Servidor de video reaberto em outra porta.");
    if (moved && self->_live) self->_announced = NO;                // recria o player com a URL nova
    if (!self->_sim && !self->_session) [self openAccessory];
  }];
}

#pragma mark - sessao com o dongle
- (void)accessoryArrived:(NSNotification *)n {
  EAAccessory *a = n.userInfo[EAAccessoryKey]; TVZLog(@"Acessorio conectado: %@", a.name);
  // o iOS as vezes avisa antes de terminar de identificar o acessorio
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 700 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{ [self connect]; });
}
- (void)accessoryLeft:(NSNotification *)n {
  EAAccessory *a = n.userInfo[EAAccessoryKey]; NSUInteger cid = a.connectionID; TVZLog(@"Acessorio desconectado: %@", a.name);
  [self work:^{ if (self->_acc && self->_acc.connectionID == cid) { [self closeAll:NO]; [self publishPhase:TVZPhaseNoAccessory]; } }];
}
- (void)openAccessory {
  NSArray *all = [TVZInspector accessories], *declared = [TVZInspector declaredProtocols];
  NSMutableArray *known = [NSMutableArray array], *unknown = [NSMutableArray array], *names = [NSMutableArray array];
  for (EAAccessory *a in all) {
    NSArray *p = [TVZInspector protocolsOfAccessory:a];
    TVZLog(@"Acessorio: %@ (%@, modelo %@) protocolos: %@", a.name, a.manufacturer, a.modelNumber, [p componentsJoinedByString:@", "]);
    for (NSString *s in p) {
      if ([declared containsObject:s]) [known addObject:@{ @"a": a, @"p": s }];
      else { [unknown addObject:@{ @"a": a, @"p": s }]; [names addObject:s]; }
    }
  }
  if (names.count) {                                                // achamos a string que faltava
    BOOL ok = [TVZInspector declareProtocols:names]; NSArray *copy = [names copy];
    [self main:^{ [self.delegate receiver:self discoveredProtocols:copy saved:ok]; }];
  }
  _candidates = [known arrayByAddingObjectsFromArray:unknown]; _candidate = 0;
  if (_session) return;
  if (!_candidates.count) { TVZLog(all.count ? @"O acessorio nao informou nenhum protocolo." : @"Nenhum acessorio visivel."); [self publishPhase:TVZPhaseNoAccessory]; return; }
  dongle_start(_dg); [self openCandidate];
}
- (void)openCandidate {
  [self closeStreams];
  while (_candidate < _candidates.count) {
    NSDictionary *c = _candidates[_candidate]; EAAccessory *a = c[@"a"]; NSString *p = c[@"p"];
    _session = [[EASession alloc] initWithAccessory:a forProtocol:p];
    if (_session) {
      TVZLog(@"Sessao aberta: %@", p);
      _acc = a; _in = _session.inputStream; _out = _session.outputStream; _started = NO; _tOpen = nowMs(); [_tx setLength:0];
      for (NSStream *s in @[_in, _out]) { s.delegate = self; [s scheduleInRunLoop:[NSRunLoop currentRunLoop] forMode:NSDefaultRunLoopMode]; [s open]; }
      if (!_cap) [self openCapture];
      [self publishPhase:TVZPhaseConnecting]; return;
    }
    TVZLog(@"O iOS recusou a sessao com %@.", p); _candidate++;
  }
  [self publishPhase:TVZPhaseFailed];
}
- (void)closeStreams {
  for (NSStream *s in @[_in ?: (id)[NSNull null], _out ?: (id)[NSNull null]]) {
    if ((id)s == [NSNull null]) continue;
    s.delegate = nil; [s close]; [s removeFromRunLoop:[NSRunLoop currentRunLoop] forMode:NSDefaultRunLoopMode];
  }
  _in = nil; _out = nil; _session = nil; [_tx setLength:0];
}
- (void)closeAll:(BOOL)polite {
  [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(openCandidate) object:nil];
  [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(openAccessory) object:nil];
  [self endScan:NO]; [self stopRecording];
  if (polite && (_session || _sim)) { dongle_goodbye(_dg); [self flushTX]; }
  dongle_closed(_dg); [self closeStreams]; _acc = nil; _live = NO; _tuned = _wanted = 0; _wantReopen = _wantNext = _wantClose = NO;
  if (_sim) { sim_free(_sim); _sim = NULL; [_simRx setLength:0]; }
  if (_cap) { fclose(_cap); _cap = NULL; }
  hls_reset(_hls);
}
- (void)startIfNeeded { if (!_started && _session) { _started = YES; dongle_opened(_dg, nowMs()); } }
- (void)stream:(NSStream *)s handleEvent:(NSStreamEvent)e {
  @autoreleasepool {
    switch (e) {
      case NSStreamEventOpenCompleted: if (s == _out) [self startIfNeeded]; break;
      case NSStreamEventHasSpaceAvailable: [self startIfNeeded]; [self flushTX]; break;
      case NSStreamEventHasBytesAvailable: {
        uint8_t b[8192]; [self startIfNeeded];
        while (_in.hasBytesAvailable) { NSInteger n = [_in read:b maxLength:sizeof b]; if (n <= 0) break; [self capture:b length:(int)n direction:'R']; dongle_rx(_dg, b, (int)n, nowMs()); }
        break;
      }
      case NSStreamEventErrorOccurred: TVZLog(@"Erro na sessao: %@", s.streamError); _wantClose = YES; break;
      case NSStreamEventEndEncountered: TVZLog(@"O dongle encerrou a sessao."); _wantClose = YES; break;
      default: break;
    }
  }                                                                 // fechar/reabrir fica para o tick: nunca dentro do evento
}
- (void)transmit:(const uint8_t *)d length:(int)n {
  [self capture:d length:n direction:'T'];
  if (_sim) { sim_write(_sim, d, n); return; }                      // a resposta vai para _simRx e e entregue em settle
  if (!_out) return;
  [_tx appendBytes:d length:(NSUInteger)n]; [self flushTX];
}
- (void)flushTX {
  while (_tx.length && _out.hasSpaceAvailable) { NSInteger w = [_out write:_tx.bytes maxLength:_tx.length]; if (w <= 0) break; [_tx replaceBytesInRange:NSMakeRange(0, (NSUInteger)w) withBytes:NULL length:0]; }
}
// O que nao pode ser feito dentro de um callback do nucleo ou de um stream e feito aqui, na saida.
- (void)settle {
  while (_sim && _simRx.length) { NSData *d = _simRx; _simRx = [NSMutableData data]; [self capture:d.bytes length:(int)d.length direction:'R']; dongle_rx(_dg, d.bytes, (int)d.length, nowMs()); }
  if (_wantClose) { _wantClose = NO; [self closeAll:NO]; [self publishPhase:TVZPhaseNoAccessory]; if (_reconnects++ < 3) [self performSelector:@selector(openAccessory) withObject:nil afterDelay:1.5]; return; }
  if (_wantNext && !_sim) {
    _wantNext = _wantReopen = NO;
    if (++_candidate < _candidates.count) { dongle_start(_dg); [self closeStreams]; [self performSelector:@selector(openCandidate) withObject:nil afterDelay:0.3]; }
    else [self publishPhase:TVZPhaseFailed];
  } else if (_wantReopen) {
    _wantReopen = NO;
    if (_sim) { sim_reopen(_sim); dongle_opened(_dg, nowMs()); }
    else { [self closeStreams]; [self performSelector:@selector(openCandidate) withObject:nil afterDelay:0.3]; }
  }
}
- (void)tick {
  @autoreleasepool {
    uint32_t t = nowMs();
    if (_session && !_started && (int32_t)(t - _tOpen) > 1500) [self startIfNeeded];
    if (_sim) { sim_tick(_sim, t); [self settle]; }
    if (_session || _sim) dongle_tick(_dg, t);
    [self settle];
    if (_scanList && _scanLocked) {                                 // espera a emissora se identificar
      BOOL done = ts_hls_has_service(_ts) && _name[0];
      if (done || (int32_t)(t - _scanUntil) >= 0) {
        if (ts_hls_has_service(_ts)) [_scanFound addObject:[self entryFor:_tuned]];
        else TVZLog(@"Canal %d tem sinal, mas nenhum servico 1seg.", _tuned);
        [self scanNext]; [self settle];
      }
    }
    if (_live && !_announced && hls_ready(_hls)) {
      _announced = YES; char u[100]; hls_live_url(_hls, u, sizeof u); NSURL *url = [NSURL URLWithString:@(u)]; int ch = _tuned;
      TVZLog(@"Video pronto: %s", u); [self main:^{ if (self.channel == ch) [self.delegate receiver:self streamReady:url]; }];
    }
  }
}

#pragma mark - eventos do dongle
- (void)dongleState:(dongle_state)s {
  switch (s) {
    case DG_PROBING: [self publishPhase:TVZPhaseConnecting]; break;
    case DG_FIRMWARE: [self publishPhase:TVZPhaseFirmware]; break;
    case DG_READY: _reconnects = 0; if (!_scanList) [self publishPhase:TVZPhaseReady]; break;
    case DG_TUNING: if (!_scanList) [self publishPhase:TVZPhaseTuning]; break;
    case DG_TUNED: break;                                           // publicado em tunedHz:ok:
    case DG_FAILED: _wantNext = YES; if (_sim) [self publishPhase:TVZPhaseFailed]; break;
    case DG_CLOSED: break;
  }
}
- (void)tuneNow:(int)ch {
  if (ch < CH_FIRST || ch > CH_LAST_OLD) return;
  [self stopRecording]; _live = NO; _tuned = _wanted = ch;
  [self main:^{ self.nowText = self.nextText = nil; [self.delegate receiverProgramChanged:self]; }];
  if (dongle_tune(_dg, channel_freq_hz(ch), nowMs()) != 0) { TVZLog(@"Canal %d ignorado: dongle nao esta pronto.", ch); _tuned = 0; [self main:^{ [self.delegate receiver:self tuneFailed:ch]; }]; }
}
- (void)tunedHz:(uint32_t)hz ok:(int)ok {
  int ch = channel_from_freq(hz);
  if (!_scanList && ch != _wanted) { if (ok) dongle_stop(_dg, nowMs()); return; }   // resposta atrasada de algo ja cancelado
  _tuned = ch; _name[0] = 0; _key = 0; ts_hls_reset(_ts); hls_reset(_hls); _announced = NO;
  if (_scanList) {
    _scanLocked = ok; _scanUntil = nowMs() + 4500;
    if (!ok) [self performSelector:@selector(scanStep) withObject:nil afterDelay:0];
    return;
  }
  _live = ok; TVZLog(@"Canal %d: %@", ch, ok ? @"sintonizado" : @"sem sinal");
  if (ok) [self publishPhase:TVZPhaseLive]; else [self main:^{ [self.delegate receiver:self tuneFailed:ch]; }];
}
- (NSDictionary *)entryFor:(int)ch {
  NSString *n = _name[0] ? [NSString stringWithUTF8String:_name] : nil;
  return @{ @"ch": @(ch), @"name": n ?: [NSString stringWithFormat:@"Canal %d", ch], @"key": @(_key) };
}
- (void)gotName:(const char *)n key:(int)key {
  snprintf(_name, sizeof _name, "%s", n); _key = key; if (_scanList) return;
  NSDictionary *e = [self entryFor:_tuned];
  [self main:^{                                                     // corrige o nome na lista salva
    NSMutableArray *a = [self.channels mutableCopy]; NSUInteger i = 0;
    for (; i < a.count; i++) if ([a[i][@"ch"] isEqual:e[@"ch"]]) break;
    if (i == a.count) [a addObject:e]; else if ([a[i] isEqual:e]) return; else a[i] = e;
    [self saveChannels:a];
  }];
}
- (void)gotEvent:(const psi_event *)e {
  NSString *t = [NSString stringWithUTF8String:e->title]; if (!t || _scanList) return;
  if (e->start_min >= 0) t = [NSString stringWithFormat:@"%02d:%02d  %@", e->start_min / 60, e->start_min % 60, t];
  BOOL next = e->following; [self main:^{ if (next) self.nextText = t; else self.nowText = t; [self.delegate receiverProgramChanged:self]; }];
}
- (void)segment:(const uint8_t *)d length:(int)n duration:(double)dur discontinuity:(int)disc {
  if (!_live) return;
  hls_add(_hls, d, n, dur, disc);
  if (_rec && fwrite(d, 1, (size_t)n, _rec) != (size_t)n) { TVZLog(@"Gravacao interrompida: disco cheio?"); [self stopRecording]; }
}

#pragma mark - busca de canais
- (void)scanStep { if (_scanList) { [self scanNext]; [self settle]; } }
- (void)scanNext {
  _scanLocked = NO; _scanIndex++;
  int n = (int)_scanList.count, i = _scanIndex, found = (int)_scanFound.count;
  if (i >= n) { TVZLog(@"Busca concluida: %d canal(is).", found); dongle_stop(_dg, nowMs()); [self endScan:YES]; return; }
  int ch = [_scanList[(NSUInteger)i] intValue]; [self main:^{ [self.delegate receiver:self scanningChannel:ch index:i of:n found:found]; }];
  if (dongle_tune(_dg, channel_freq_hz(ch), nowMs()) != 0) [self endScan:YES];
}
- (void)endScan:(BOOL)save {                                       // salva o que ja achou, mesmo se cancelada
  if (!_scanList) return;
  [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(scanStep) object:nil];
  int total = (int)_scanList.count; BOOL whole = _scanIndex >= total; NSArray *found = [_scanFound copy], *range = _scanList; _scanList = nil; _scanLocked = NO;
  [self main:^{
    self.scanning = NO;
    if (save && found.count) {                                      // busca vazia (sem antena?) nao apaga a lista
      NSMutableArray *a = [NSMutableArray arrayWithArray:found]; NSArray *fresh = [found valueForKey:@"ch"];
      for (NSDictionary *old in self.channels) if (![fresh containsObject:old[@"ch"]] && (!whole || ![range containsObject:old[@"ch"]])) [a addObject:old];
      [a sortUsingComparator:^NSComparisonResult(NSDictionary *x, NSDictionary *y) {
        int kx = [x[@"key"] intValue] ?: 1000 + [x[@"ch"] intValue], ky = [y[@"key"] intValue] ?: 1000 + [y[@"ch"] intValue];
        return kx < ky ? NSOrderedAscending : kx > ky ? NSOrderedDescending : NSOrderedSame;
      }];
      [self saveChannels:a];
    }
    [self.delegate receiver:self scanningChannel:0 index:total of:total found:(int)found.count];
  }];
  if (dongle_get_state(_dg) >= DG_READY && dongle_get_state(_dg) != DG_FAILED) [self publishPhase:TVZPhaseReady];
}

#pragma mark - gravacao e captura
- (void)startRecording {
  if (_rec || !_live) return;
  NSDictionary *fs = [[NSFileManager defaultManager] attributesOfFileSystemForPath:TVZDocumentsPath(@"") error:NULL];
  if (fs && [fs[NSFileSystemFreeSize] longLongValue] < MIN_FREE_DISK) { TVZLog(@"Pouco espaco livre para gravar."); return; }
  NSDateFormatter *f = [[NSDateFormatter alloc] init]; f.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"]; f.dateFormat = @"yyyy-MM-dd_HH-mm-ss";
  NSString *p = TVZDocumentsPath([NSString stringWithFormat:@"TV_canal%d_%@.ts", _tuned, [f stringFromDate:[NSDate date]]]);
  _rec = fopen(p.fileSystemRepresentation, "wb"); TVZLog(@"Gravando em %@", p); BOOL ok = _rec != NULL;
  [self main:^{ self.recording = ok; [self.delegate receiverPhaseChanged:self]; }];
}
- (void)stopRecording {
  if (!_rec) return;
  fclose(_rec); _rec = NULL; TVZLog(@"Gravacao encerrada."); [self main:^{ self.recording = NO; [self.delegate receiverPhaseChanged:self]; }];
}
- (void)openCapture {                                              // conversa crua com o dongle, para analise posterior
  NSString *p = TVZDocumentsPath(@"captura.bin"); rename(p.fileSystemRepresentation, TVZDocumentsPath(@"captura_anterior.bin").fileSystemRepresentation);
  _cap = fopen(p.fileSystemRepresentation, "wb"); _capBytes = 0;
}
- (void)capture:(const uint8_t *)d length:(int)n direction:(char)dir {   // registro: 'R'/'T', u32 ms, u32 tamanho (LE), dados
  if (!_cap || n <= 0) return;
  uint32_t h[2] = { nowMs(), (uint32_t)n }; fputc(dir, _cap); fwrite(h, 4, 2, _cap); fwrite(d, 1, (size_t)n, _cap); _capBytes += n + 9;
  if (_capBytes < 65536) fflush(_cap);
  if (_capBytes > CAPTURE_LIMIT) { fclose(_cap); _cap = NULL; TVZLog(@"Captura encerrada no limite de 6 MB."); }
}

#pragma mark - demonstracao
- (void)openDemo {
  if (!_clip) _clip = [NSData dataWithContentsOfFile:[[NSBundle mainBundle] pathForResource:@"demo" ofType:@"ts"]];
  if (!_clip.length) { TVZLog(@"demo.ts nao esta no app."); [self publishPhase:TVZPhaseFailed]; return; }
  sim_config c; memset(&c, 0, sizeof c);
  c.kind = SIM_TVNB; c.ts = _clip.bytes; c.ts_n = (int)_clip.length; c.ts_ms = 20000; c.channels[0] = channel_freq_hz(20); c.channels[1] = channel_freq_hz(33);
  _sim = sim_new(&c, cbSim, (__bridge void *)self); TVZLog(@"Modo demonstracao: dongle simulado nos canais 20 e 33.");
  if (!_sim) { [self publishPhase:TVZPhaseFailed]; return; }
  dongle_start(_dg); dongle_opened(_dg, nowMs());
}
@end
