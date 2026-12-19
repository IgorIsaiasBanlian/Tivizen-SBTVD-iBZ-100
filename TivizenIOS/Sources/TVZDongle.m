#import "TVZDongle.h"
#import "TVZChannels.h"
#import <ExternalAccessory/ExternalAccessory.h>
#include "sms_proto.h"
#include "ts_hls.h"

static void sms_dispatch(const sms_msg *m, void *ctx);
static void ts_on_pids(void *ctx, int pmt, int v, int a, int pcr);
static void ts_on_segment(void *ctx, const uint8_t *d, int n, double dur);

@interface TVZDongle () {
  EASession *_session; NSInputStream *_in; NSOutputStream *_out;
  NSMutableData *_txq; NSString *_protocol;
  sms_parser _parser; sms_fw _fw; NSData *_fwFile;
  tvz_ts *_ts; TVZHLSServer *_server;
  NSTimer *_timer; NSMutableSet *_pids; BOOL _basePidsSent;
  BOOL _scanning; NSMutableArray *_scanQueue; int _scanCur; NSMutableArray *_found;
  int _currentChannel; unsigned long _rxBytes; int _rxLogged; unsigned long _tsBytes;
}
@end

@implementation TVZDongle
@synthesize delegate = _delegate, state = _state, server = _server;

- (id)init {
  if ((self = [super init])) {
    _txq = [[NSMutableData alloc] init]; _pids = [[NSMutableSet alloc] init];
    _server = [[TVZHLSServer alloc] init]; [_server start];
    tvz_ts_cb cb = { ts_on_pids, ts_on_segment, (__bridge void *)self };
    _ts = tvz_ts_new(&cb);
    sms_parser_init(&_parser);
    [[EAAccessoryManager sharedAccessoryManager] registerForLocalNotifications];
    NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
    [nc addObserver:self selector:@selector(accessoryEvent:) name:EAAccessoryDidConnectNotification object:nil];
    [nc addObserver:self selector:@selector(accessoryEvent:) name:EAAccessoryDidDisconnectNotification object:nil];
  }
  return self;
}
- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; tvz_ts_free(_ts); }

#pragma mark - util
- (void)log:(NSString *)s { NSLog(@"TVZ: %@", s); [_delegate dongle:self log:s]; }
- (void)setState:(TVZState)s { _state = s; [_delegate dongleStateChanged:self]; }
- (NSString *)stateText {
  switch (_state) {
    case TVZStateIdle: return @"Desconectado";
    case TVZStateNoAccessory: return @"Dongle nao encontrado";
    case TVZStateProbing: return @"Consultando dongle...";
    case TVZStateFirmware: return @"Carregando firmware do sintonizador...";
    case TVZStateReady: return @"Dongle pronto";
    case TVZStateTuning: return @"Sintonizando...";
    case TVZStateStreaming: return @"Recebendo TV";
  }
  return @"";
}
static NSString *hex(const uint8_t *p, int n) {
  NSMutableString *s = [NSMutableString string]; if (n > 40) n = 40;
  for (int i = 0; i < n; i++) [s appendFormat:@"%02x ", p[i]];
  return s;
}
- (NSArray *)candidateProtocols {
  return [[NSBundle mainBundle] objectForInfoDictionaryKey:@"UISupportedExternalAccessoryProtocols"];
}
- (void)accessoryEvent:(NSNotification *)n {
  EAAccessory *a = [[n userInfo] objectForKey:EAAccessoryKey];
  [self log:[NSString stringWithFormat:@"Evento de acessorio: %@ (%@) protocolos=%@", [a name], [a manufacturer], [a protocolStrings]]];
  if ([[n name] isEqualToString:EAAccessoryDidDisconnectNotification]) { if (_session) [self closeSession]; [self setState:TVZStateNoAccessory]; }
  else if (_state == TVZStateIdle || _state == TVZStateNoAccessory) [self connect];
}

#pragma mark - sessao EA
- (void)connect {
  if (_session) return;
  NSArray *list = [[EAAccessoryManager sharedAccessoryManager] connectedAccessories];
  [self log:[NSString stringWithFormat:@"%lu acessorio(s) visivel(is) para este app.", (unsigned long)[list count]]];
  EAAccessory *acc = nil; NSString *proto = nil;
  for (EAAccessory *a in list) {
    [self log:[NSString stringWithFormat:@"  - %@ | fab=%@ | modelo=%@ | fw=%@ | protocolos=%@", [a name], [a manufacturer], [a modelNumber], [a firmwareRevision], [a protocolStrings]]];
    for (NSString *p in [a protocolStrings]) if ([[self candidateProtocols] containsObject:p]) { acc = a; proto = p; break; }
    if (acc) break;
  }
  if (!acc) {
    [self log:@"Nenhum acessorio com protocolo conhecido. Confira se o dongle esta encaixado e se a string do protocolo esta no Info.plist (veja README)."];
    [self setState:TVZStateNoAccessory]; return;
  }
  _session = [[EASession alloc] initWithAccessory:acc forProtocol:proto];
  if (!_session) { [self log:@"Falha ao abrir EASession."]; [self setState:TVZStateNoAccessory]; return; }
  _protocol = proto; _in = [_session inputStream]; _out = [_session outputStream];
  for (NSStream *s in [NSArray arrayWithObjects:_in, _out, nil]) {
    [s setDelegate:(id)self]; [s scheduleInRunLoop:[NSRunLoop mainRunLoop] forMode:NSDefaultRunLoopMode]; [s open];
  }
  [self log:[NSString stringWithFormat:@"Sessao aberta no protocolo %@.", proto]];
  sms_parser_init(&_parser); [_txq setLength:0]; _rxBytes = 0; _rxLogged = 0;
  [self setState:TVZStateProbing];
  uint8_t b[64]; int n = sms_make_get_version(b); [self send:b len:n tag:@"GET_VERSION"];
  [self startTimer:2.5 sel:@selector(probeTimeout)];
}
- (void)closeSession {
  [self stopTimer];
  for (NSStream *s in [NSArray arrayWithObjects:_in, _out, nil]) { [s close]; [s removeFromRunLoop:[NSRunLoop mainRunLoop] forMode:NSDefaultRunLoopMode]; [s setDelegate:nil]; }
  _session = nil; _in = nil; _out = nil; [_pids removeAllObjects]; _scanning = NO;
}
- (void)disconnect { [self closeSession]; [self setState:TVZStateIdle]; }

- (void)send:(const uint8_t *)b len:(int)n tag:(NSString *)tag {
  if (!_out) return;
  if (tag) [self log:[NSString stringWithFormat:@"TX %@ [%d] %@", tag, n, hex(b, n)]];
  [_txq appendBytes:b length:n]; [self pump];
}
- (void)pump {
  while ([_txq length] > 0 && [_out hasSpaceAvailable]) {
    NSInteger w = [_out write:[_txq bytes] maxLength:[_txq length]];
    if (w <= 0) break; [_txq replaceBytesInRange:NSMakeRange(0, w) withBytes:NULL length:0];
  }
}
- (void)stream:(NSStream *)s handleEvent:(NSStreamEvent)e {
  switch (e) {
    case NSStreamEventHasBytesAvailable: {
      uint8_t buf[4096];
      while ([_in hasBytesAvailable]) {
        NSInteger n = [_in read:buf maxLength:sizeof buf]; if (n <= 0) break;
        _rxBytes += n;
        if (_rxLogged < 12) { _rxLogged++; [self log:[NSString stringWithFormat:@"RX bruto [%ld] %@", (long)n, hex(buf, (int)n)]]; }
        sms_parser_feed(&_parser, buf, (int)n, sms_dispatch, (__bridge void *)self);
      }
      break; }
    case NSStreamEventHasSpaceAvailable: [self pump]; break;
    case NSStreamEventErrorOccurred: [self log:[NSString stringWithFormat:@"Erro de stream: %@", [s streamError]]]; break;
    case NSStreamEventEndEncountered: [self log:@"Stream encerrado pelo acessorio."]; [self closeSession]; [self setState:TVZStateNoAccessory]; break;
    default: break;
  }
}

#pragma mark - timers
- (void)startTimer:(NSTimeInterval)t sel:(SEL)s { [self stopTimer]; _timer = [NSTimer scheduledTimerWithTimeInterval:t target:self selector:s userInfo:nil repeats:NO]; }
- (void)stopTimer { [_timer invalidate]; _timer = nil; }

- (void)probeTimeout {
  if (_state != TVZStateProbing) return;
  NSString *path = [[NSBundle mainBundle] pathForResource:@"isdbt_rio" ofType:@"inp"];
  _fwFile = [NSData dataWithContentsOfFile:path];
  if (sms_fw_open(&_fw, [_fwFile bytes], (int)[_fwFile length]) != 0) { [self log:@"Firmware isdbt_rio.inp invalido/ausente."]; [self setState:TVZStateNoAccessory]; return; }
  [self log:[NSString stringWithFormat:@"Sem resposta (%lu bytes recebidos). Enviando firmware (%u bytes @0x%x).", _rxBytes, _fw.len, _fw.addr]];
  [self setState:TVZStateFirmware];
  uint8_t b[512]; int n = sms_fw_next(&_fw, b); [self send:b len:n tag:nil];
  [self startTimer:4.0 sel:@selector(firmwareTimeout)];
}
- (void)firmwareTimeout {
  if (_state != TVZStateFirmware) return;
  [self log:[NSString stringWithFormat:@"Firmware sem resposta (bytes recebidos=%lu). O dongle provavelmente usa outro protocolo; copie o log e envie.", _rxBytes]];
}

#pragma mark - mensagens SMS
- (void)handleType:(int)type payload:(const uint8_t *)p len:(int)n {
  uint8_t b[512]; int m;
  if (type != SMS_MSG_DATA_MSG) [self log:[NSString stringWithFormat:@"RX msg 0x%03x [%d] %@", type, n, hex(p, n)]];
  switch (type) {
    case SMS_MSG_GET_VERSION_EX_RES:
      if (_state == TVZStateProbing) { [self stopTimer]; [self log:@"Firmware ja esta rodando no dongle."]; [self setState:TVZStateReady]; }
      break;
    case SMS_MSG_DATA_DOWNLOAD_RES:
      if (_state != TVZStateFirmware) break;
      m = sms_fw_next(&_fw, b);
      if (!m) m = sms_make_validity(b, _fw.addr, _fw.len);
      [self send:b len:m tag:nil]; [self startTimer:4.0 sel:@selector(firmwareTimeout)]; break;
    case SMS_MSG_DATA_VALIDITY_RES:
      if (_state != TVZStateFirmware) break;
      [self log:@"Firmware enviado e validado."]; m = sms_make_trigger(b, _fw.addr); [self send:b len:m tag:@"SWDOWNLOAD_TRIGGER"]; break;
    case SMS_MSG_SWDOWNLOAD_TRIGGER_RES:
      if (_state != TVZStateFirmware) break;
      m = sms_make_init(b); [self send:b len:m tag:@"INIT_DEVICE"]; break;
    case SMS_MSG_INIT_DEVICE_RES:
      if (_state == TVZStateFirmware) { [self stopTimer]; [self log:@"Sintonizador inicializado."]; [self setState:TVZStateReady]; }
      break;
    case SMS_MSG_ISDBT_TUNE_RES: [self sendBasePids]; break;
    case SMS_MSG_DATA_MSG:
      if (_state == TVZStateTuning || _state == TVZStateStreaming) { _tsBytes += n; tvz_ts_feed(_ts, p, n); }
      break;
    default: break;
  }
}
- (void)sendBasePids {
  if (_basePidsSent) return; _basePidsSent = YES;
  static const int base[] = { 0x0000, 0x0010, 0x0011, 0x0012, 0x1FC8 };   /* PAT, NIT, SDT, EIT, PMT 1seg */
  for (unsigned i = 0; i < sizeof base / sizeof base[0]; i++) [self addPid:base[i]];
}
- (void)addPid:(int)pid {
  if (pid < 0) return; NSNumber *k = [NSNumber numberWithInt:pid]; if ([_pids containsObject:k]) return;
  [_pids addObject:k]; uint8_t b[32]; int n = sms_make_add_pid(b, pid); [self send:b len:n tag:[NSString stringWithFormat:@"ADD_PID 0x%x", pid]];
}
- (void)onPidsPMT:(int)pmt video:(int)v audio:(int)a pcr:(int)pcr {
  [self log:[NSString stringWithFormat:@"PMT: video=0x%x audio=0x%x pcr=0x%x", v, a, pcr]];
  [self addPid:v]; [self addPid:a]; [self addPid:pcr];
}
- (void)onSegment:(NSData *)d duration:(double)dur {
  if (_scanning) return;
  [_server addSegment:d duration:dur];
  if (_state == TVZStateTuning) [self setState:TVZStateStreaming];
}

#pragma mark - sintonia / varredura
- (void)resetReception {
  for (NSNumber *k in _pids) { uint8_t b[32]; int n = sms_make_remove_pid(b, [k intValue]); [self send:b len:n tag:nil]; }
  [_pids removeAllObjects]; _basePidsSent = NO; tvz_ts_reset(_ts); _tsBytes = 0;
}
- (void)tuneChannel:(int)ch {
  if (_state < TVZStateReady) { [self log:@"Dongle ainda nao esta pronto."]; return; }
  _scanning = NO; [self stopTimer]; [self doTune:ch]; [_server reset];
}
- (void)doTune:(int)ch {
  [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(sendBasePids) object:nil];
  [self resetReception]; _currentChannel = ch;
  uint32_t f = [TVZChannels frequencyHzForChannel:ch]; uint8_t b[64]; int n = sms_make_tune(b, f, 6000000);
  [self log:[NSString stringWithFormat:@"Sintonizando canal %d (%u Hz)", ch, f]];
  [self setState:TVZStateTuning]; [self send:b len:n tag:@"ISDBT_TUNE"];
  [self performSelector:@selector(sendBasePids) withObject:nil afterDelay:0.8];
}
- (void)startScan {
  if (_state < TVZStateReady) { [self log:@"Dongle ainda nao esta pronto."]; return; }
  _scanning = YES; _scanQueue = [[TVZChannels allChannelNumbers] mutableCopy]; _found = [NSMutableArray array];
  [self scanNext];
}
- (void)stopScan { _scanning = NO; [self stopTimer]; [_delegate dongle:self scanProgress:0]; [self setState:TVZStateReady]; }
- (void)scanNext {
  if (!_scanning) return;
  if ([_scanQueue count] == 0) {
    _scanning = NO; [TVZChannels saveChannels:_found]; [_delegate dongle:self scanProgress:0]; [self setState:TVZStateReady];
    [self log:[NSString stringWithFormat:@"Busca terminada: %lu canal(is).", (unsigned long)[_found count]]]; return;
  }
  _scanCur = [[_scanQueue objectAtIndex:0] intValue]; [_scanQueue removeObjectAtIndex:0];
  [_delegate dongle:self scanProgress:_scanCur]; [self doTune:_scanCur];
  [self startTimer:3.0 sel:@selector(scanCheck)];
}
- (void)scanCheck {
  if (tvz_ts_has_service(_ts)) {
    int v, a, at, np; tvz_ts_info(_ts, &v, &a, &at, &np);
    [self log:[NSString stringWithFormat:@"Canal %d: SINAL (video 0x%x, audio 0x%x tipo 0x%x, %d pacotes)", _scanCur, v, a, at, np]];
    [_found addObject:[NSDictionary dictionaryWithObjectsAndKeys:[NSNumber numberWithInt:_scanCur], @"ch",
                       [NSString stringWithFormat:@"Canal %d (%u MHz)", _scanCur, [TVZChannels frequencyHzForChannel:_scanCur] / 1000000], @"name", nil]];
    [_delegate dongle:self scanFoundChannel:_scanCur];
  }
  [self scanNext];
}
@end

static void sms_dispatch(const sms_msg *m, void *ctx) { [(__bridge TVZDongle *)ctx handleType:m->type payload:m->payload len:m->plen]; }
static void ts_on_pids(void *ctx, int pmt, int v, int a, int pcr) { [(__bridge TVZDongle *)ctx onPidsPMT:pmt video:v audio:a pcr:pcr]; }
static void ts_on_segment(void *ctx, const uint8_t *d, int n, double dur) { [(__bridge TVZDongle *)ctx onSegment:[NSData dataWithBytes:d length:n] duration:dur]; }
