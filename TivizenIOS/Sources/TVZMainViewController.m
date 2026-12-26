#import "TVZMainViewController.h"
#import "TVZInspector.h"
#import "TVZLog.h"
#import "TVZReceiver.h"
#import "TVZTextViewController.h"
#import <AVFoundation/AVFoundation.h>
#import <MediaPlayer/MediaPlayer.h>
#include "channels.h"

// Cinco barrinhas de sinal desenhadas a mao.
@interface TVZSignalView : UIView
@property (nonatomic) int percent;
@end
@implementation TVZSignalView
- (void)setPercent:(int)p { if (p != _percent) { _percent = p; self.accessibilityValue = p < 0 ? @"sem medida" : [NSString stringWithFormat:@"%d por cento", p]; [self setNeedsDisplay]; } }
- (void)drawRect:(CGRect)r {
  CGSize s = self.bounds.size; CGFloat w = s.width / 5;
  for (int i = 0; i < 5; i++) {
    [(_percent > i * 20 ? [UIColor colorWithRed:0.35 green:0.85 blue:0.35 alpha:1] : [UIColor colorWithWhite:0.3 alpha:1]) set];
    CGFloat h = s.height * (i + 2) / 6; UIRectFill(CGRectMake(i * w, s.height - h, w - 2, h));
  }
}
@end

enum { ALERT_TUNE = 1, ALERT_PROTOCOL };

@interface TVZMainViewController () <UITableViewDataSource, UITableViewDelegate, UIActionSheetDelegate, UIAlertViewDelegate, TVZReceiverDelegate>
@end

@implementation TVZMainViewController {
  TVZReceiver *_rx;
  UIView *_top, *_video; UILabel *_status, *_hint, *_program; TVZSignalView *_signal; UITableView *_table; UIToolbar *_bar;
  UIBarButtonItem *_scanItem, *_recItem, *_stopItem, *_moreItem; UIActivityIndicatorView *_busy;
  MPMoviePlayerController *_player; NSURL *_url; NSTimer *_watch; NSTimeInterval _lastTime, _stalled; int _restarts;
  BOOL _full, _resumed, _toldProtocol;
}

#pragma mark - montagem
- (id)init { if ((self = [super init])) self.wantsFullScreenLayout = YES; return self; }
- (UILabel *)label:(CGFloat)size color:(UIColor *)c in:(UIView *)v {
  UILabel *l = [[UILabel alloc] initWithFrame:CGRectZero]; l.backgroundColor = [UIColor clearColor]; l.textColor = c; l.font = [UIFont systemFontOfSize:size]; [v addSubview:l]; return l;
}
- (void)viewDidLoad {
  [super viewDidLoad]; self.view.backgroundColor = [UIColor blackColor];
  _top = [[UIView alloc] initWithFrame:CGRectZero]; [self.view addSubview:_top];
  _status = [self label:14 color:[UIColor whiteColor] in:_top]; _status.adjustsFontSizeToFitWidth = YES; _status.minimumScaleFactor = 0.7;
  _signal = [[TVZSignalView alloc] initWithFrame:CGRectZero]; _signal.backgroundColor = [UIColor blackColor]; _signal.percent = -1; _signal.isAccessibilityElement = YES; _signal.accessibilityLabel = @"Sinal"; [_top addSubview:_signal];
  _table = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain]; _table.dataSource = self; _table.delegate = self; [self.view addSubview:_table];
  _program = [self label:13 color:[UIColor lightGrayColor] in:self.view]; _program.numberOfLines = 2;
  _video = [[UIView alloc] initWithFrame:CGRectZero]; _video.backgroundColor = [UIColor colorWithWhite:0.08 alpha:1]; _video.clipsToBounds = YES; [self.view addSubview:_video];
  _hint = [self label:14 color:[UIColor grayColor] in:_video]; _hint.numberOfLines = 0; _hint.textAlignment = NSTextAlignmentCenter;
  _busy = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleWhite]; _busy.hidesWhenStopped = YES; [_video addSubview:_busy];
  [_video addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tapVideo)]];
  _bar = [[UIToolbar alloc] initWithFrame:CGRectZero]; _bar.barStyle = UIBarStyleBlack; [self.view addSubview:_bar];
  _scanItem = [[UIBarButtonItem alloc] initWithTitle:@"Buscar canais" style:UIBarButtonItemStyleBordered target:self action:@selector(scan)];
  _stopItem = [[UIBarButtonItem alloc] initWithTitle:@"Parar" style:UIBarButtonItemStyleBordered target:self action:@selector(stopTV)];
  _recItem = [[UIBarButtonItem alloc] initWithTitle:@"Gravar" style:UIBarButtonItemStyleBordered target:self action:@selector(record)];
  _moreItem = [[UIBarButtonItem alloc] initWithTitle:@"Mais" style:UIBarButtonItemStyleBordered target:self action:@selector(more)];
  _bar.items = @[_scanItem, _stopItem, _recItem, [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:NULL], _moreItem];

  NSError *e = nil; AVAudioSession *a = [AVAudioSession sharedInstance];
  if (![a setCategory:AVAudioSessionCategoryPlayback error:&e] || ![a setActive:YES error:&e]) TVZLog(@"Audio: %@", e.localizedDescription);
  NSNotificationCenter *nc = [NSNotificationCenter defaultCenter];
  [nc addObserver:self selector:@selector(playerFinished:) name:MPMoviePlayerPlaybackDidFinishNotification object:nil];
  [nc addObserver:self selector:@selector(playerLoaded:) name:MPMoviePlayerLoadStateDidChangeNotification object:nil];
  _watch = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(watchdog) userInfo:nil repeats:YES];
  [[NSRunLoop mainRunLoop] addTimer:_watch forMode:NSRunLoopCommonModes];
  _rx = [[TVZReceiver alloc] init]; _rx.delegate = self;
  [self refresh]; [_rx connect];
}
- (void)appBecameActive { [_rx becameActive]; }

#pragma mark - disposicao
- (void)viewWillLayoutSubviews {
  CGSize s = self.view.bounds.size; BOOL full = [self isFull];
  if (full) { _video.frame = self.view.bounds; }
  else if (s.width > s.height) {                                    // deitado sem TV no ar: video a esquerda, lista a direita
    CGFloat w = floorf((float)(s.width * 0.5)), h = floorf((float)(w * 9 / 16));
    _top.frame = CGRectMake(0, 20, w, 26); _status.frame = CGRectMake(8, 3, w - 60, 20); _signal.frame = CGRectMake(w - 44, 6, 36, 14);
    _video.frame = CGRectMake(0, 46, w, h); _program.frame = CGRectMake(8, 48 + h, w - 16, 34);
    _table.frame = CGRectMake(w, 20, s.width - w, s.height - 64); _bar.frame = CGRectMake(0, s.height - 44, s.width, 44);
  }
  else {
    CGFloat y = 20, vh = floorf((float)(s.width * 9 / 16)); if (vh > s.height * 0.55) vh = floorf((float)(s.height * 0.55));
    _top.frame = CGRectMake(0, y, s.width, 26); _status.frame = CGRectMake(8, 3, s.width - 60, 20); _signal.frame = CGRectMake(s.width - 44, 6, 36, 14); y += 26;
    _video.frame = CGRectMake(0, y, s.width, vh); y += vh;
    _program.frame = CGRectMake(8, y + 2, s.width - 16, 34); y += 38;
    _bar.frame = CGRectMake(0, s.height - 44, s.width, 44); _table.frame = CGRectMake(0, y, s.width, s.height - 44 - y);
  }
  _top.hidden = _table.hidden = _bar.hidden = _program.hidden = full;
  _player.view.frame = _video.bounds; _hint.frame = CGRectInset(_video.bounds, 20, 10);
  _busy.center = CGPointMake(CGRectGetMidX(_video.bounds), CGRectGetMidY(_video.bounds) + 34);
}
- (BOOL)isFull { return _full || (UIInterfaceOrientationIsLandscape(self.interfaceOrientation) && _rx.phase == TVZPhaseLive); }
- (void)applyFull {
  [[UIApplication sharedApplication] setStatusBarHidden:[self isFull] withAnimation:UIStatusBarAnimationFade];
  [UIView animateWithDuration:0.25 animations:^{ [self.view setNeedsLayout]; [self.view layoutIfNeeded]; }];
}
- (void)tapVideo { if (_full) _full = NO; else if (_rx.phase == TVZPhaseLive && !UIInterfaceOrientationIsLandscape(self.interfaceOrientation)) _full = YES; else return; [self applyFull]; }
- (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)o { [super didRotateFromInterfaceOrientation:o]; if (UIInterfaceOrientationIsPortrait(self.interfaceOrientation)) _full = NO; [self applyFull]; }
- (UIInterfaceOrientationMask)supportedInterfaceOrientations { return UIInterfaceOrientationMaskAllButUpsideDown; }
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)o { return o != UIInterfaceOrientationPortraitUpsideDown; }

- (void)refresh {
  NSString *t = @"", *h = nil; BOOL busy = NO;
  switch (_rx.phase) {
    case TVZPhaseIdle: t = @"Desconectado"; h = @"Toque em Mais > Reconectar"; break;
    case TVZPhaseNoAccessory: t = @"Dongle não encontrado"; h = @"Encaixe o Tivizen no iPhone.\nSe já encaixou, veja Mais > Diagnóstico."; break;
    case TVZPhaseConnecting: t = @"Conversando com o dongle…"; busy = YES; break;
    case TVZPhaseFirmware: t = @"Preparando o sintonizador…"; busy = YES; break;
    case TVZPhaseReady: t = @"Dongle pronto"; h = _rx.channels.count ? @"Escolha um canal" : @"Toque em Buscar canais"; break;
    case TVZPhaseTuning: t = [NSString stringWithFormat:@"Sintonizando canal %d…", _rx.channel]; busy = YES; break;
    case TVZPhaseLive: t = [NSString stringWithFormat:@"%@ · canal %d", [self nameOf:_rx.channel], _rx.channel]; busy = _player == nil; if (busy) h = @"Carregando vídeo…"; break;
    case TVZPhaseFailed: t = @"O dongle não respondeu"; h = @"Abra Mais > Diagnóstico e Mais > Log.\nOs detalhes ajudam a corrigir o app."; break;
  }
  if (_rx.scanning) { h = @"Buscando canais…\nPode levar alguns minutos."; busy = YES; }
  if (_rx.recording) t = [@"● REC  " stringByAppendingString:t];
  if (_rx.demo) t = [t stringByAppendingString:@"  [demo]"];
  if (!_rx.scanning) _status.text = t;
  _status.textColor = _rx.recording ? [UIColor redColor] : [UIColor whiteColor];
  _hint.text = h; _hint.hidden = _player != nil; if (busy) [_busy startAnimating]; else [_busy stopAnimating];
  _signal.percent = _rx.signalPercent;
  NSMutableArray *p = [NSMutableArray array]; if (_rx.phase == TVZPhaseLive) { if (_rx.nowText) [p addObject:_rx.nowText]; if (_rx.nextText) [p addObject:[@"A seguir: " stringByAppendingString:_rx.nextText]]; }
  _program.text = p.count ? [p componentsJoinedByString:@"\n"] : _rx.deviceInfo;
  BOOL up = _rx.phase >= TVZPhaseReady && _rx.phase <= TVZPhaseLive;
  _scanItem.enabled = up; _scanItem.title = _rx.scanning ? @"Cancelar" : @"Buscar canais";
  _stopItem.enabled = _rx.phase == TVZPhaseLive || _rx.phase == TVZPhaseTuning; _recItem.enabled = _rx.phase == TVZPhaseLive; _recItem.title = _rx.recording ? @"Encerrar" : @"Gravar";
  [UIApplication sharedApplication].idleTimerDisabled = _rx.phase == TVZPhaseLive || _rx.scanning || busy;
}
- (NSString *)nameOf:(int)ch { for (NSDictionary *d in _rx.channels) if ([d[@"ch"] intValue] == ch) return d[@"name"]; return @"TV"; }

#pragma mark - botoes
- (void)scan { if (_rx.scanning) { [_rx cancelScan]; return; } [self stopPlayer]; [_rx scanFrom:CH_FIRST to:CH_LAST_NOW]; }
- (void)stopTV { [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"last"]; [self stopPlayer]; [_rx stopTV]; }
- (void)record { [_rx setRecordingOn:!_rx.recording]; }
- (void)more {
  UIActionSheet *s = [[UIActionSheet alloc] initWithTitle:nil delegate:self cancelButtonTitle:nil destructiveButtonTitle:nil otherButtonTitles:
    @"Diagnóstico do dongle", @"Log", @"Reconectar", _rx.demo ? @"Sair da demonstração" : @"Modo demonstração", @"Sintonizar canal…", @"Busca completa (14 a 69)", nil];
  s.cancelButtonIndex = [s addButtonWithTitle:@"Cancelar"]; [s showFromBarButtonItem:_moreItem animated:YES];
}
- (void)actionSheet:(UIActionSheet *)s didDismissWithButtonIndex:(NSInteger)i {
  switch (i) {
    case 0: [self show:@"Diagnóstico" text:^NSString *{ return [TVZInspector report]; }]; break;
    case 1: [self show:@"Log" text:^NSString *{ return TVZLogText(); }]; break;
    case 2: if (_rx.demo) [self demo:NO]; else { [self stopPlayer]; [_rx disconnect]; [_rx connect]; } break;
    case 3: [self demo:!_rx.demo]; break;
    case 4: {
      UIAlertView *a = [[UIAlertView alloc] initWithTitle:@"Sintonizar" message:@"Canal físico UHF (14 a 69)" delegate:self cancelButtonTitle:@"Cancelar" otherButtonTitles:@"Ver", nil];
      a.alertViewStyle = UIAlertViewStylePlainTextInput; [a textFieldAtIndex:0].keyboardType = UIKeyboardTypeNumberPad; a.tag = ALERT_TUNE; [a show]; break;
    }
    case 5: [self stopPlayer]; [_rx scanFrom:CH_FIRST to:CH_LAST_OLD]; break;
    default: break;
  }
}
- (void)alertView:(UIAlertView *)a didDismissWithButtonIndex:(NSInteger)i {
  if (i == a.cancelButtonIndex) return;
  if (a.tag == ALERT_TUNE) { int c = [a textFieldAtIndex:0].text.intValue; if (c >= CH_FIRST && c <= CH_LAST_OLD) [self watch:c]; }
  else if (a.tag == ALERT_PROTOCOL) exit(0);
}
- (void)show:(NSString *)t text:(NSString *(^)(void))p { [self presentViewController:[[TVZTextViewController alloc] initWithTitle:t text:p] animated:YES completion:NULL]; }
- (void)demo:(BOOL)on { [self stopPlayer]; _resumed = on; [_rx setDemoMode:on]; }
- (void)watch:(int)ch { [self stopPlayer]; if (!_rx.demo) [[NSUserDefaults standardUserDefaults] setInteger:ch forKey:@"last"]; [_rx tune:ch]; }

#pragma mark - avisos do receptor
- (void)receiverPhaseChanged:(TVZReceiver *)r {
  if (r.phase != TVZPhaseLive) { [self stopPlayer]; if (_full || [UIApplication sharedApplication].statusBarHidden) { _full = NO; [self applyFull]; } }
  else if (UIInterfaceOrientationIsLandscape(self.interfaceOrientation)) [self applyFull];
  [self refresh]; [_table reloadData];
  if (r.phase == TVZPhaseReady && !_resumed && !r.scanning) {        // volta ao ultimo canal, uma vez por abertura
    _resumed = YES; NSInteger c = [[NSUserDefaults standardUserDefaults] integerForKey:@"last"]; if (c >= CH_FIRST) [self watch:(int)c];
  }
}
- (void)receiverSignalChanged:(TVZReceiver *)r { _signal.percent = r.signalPercent; }
- (void)receiverChannelsChanged:(TVZReceiver *)r { [_table reloadData]; [self refresh]; }
- (void)receiverProgramChanged:(TVZReceiver *)r { [self refresh]; }
- (void)receiver:(TVZReceiver *)r streamReady:(NSURL *)url { _url = url; _restarts = 0; [self startPlayer]; }
- (void)receiver:(TVZReceiver *)r tuneFailed:(int)ch { [self stopPlayer]; [self refresh]; _hint.text = [NSString stringWithFormat:@"Sem sinal no canal %d.\nTente outra posição da antena.", ch]; _hint.hidden = NO; }
- (void)receiver:(TVZReceiver *)r scanningChannel:(int)ch index:(int)i of:(int)n found:(int)f {
  if (ch) { _status.text = [NSString stringWithFormat:@"Buscando: canal %d (%d de %d) · %d achado%@", ch, i + 1, n, f, f == 1 ? @"" : @"s"]; if (![_scanItem.title isEqualToString:@"Cancelar"]) [self refresh]; return; }
  [self refresh];
  if (!f) _hint.text = @"Nenhum canal encontrado.\nEstenda a antena e tente perto de uma janela.";
}
- (void)receiver:(TVZReceiver *)r discoveredProtocols:(NSArray *)p saved:(BOOL)saved {
  if (_toldProtocol) return;
  _toldProtocol = YES;
  NSString *m = [NSString stringWithFormat:@"%@\n\n%@", [p componentsJoinedByString:@"\n"], saved ? @"Já registrei no app. Se a TV não funcionar agora, feche e abra de novo." : @"Não consegui gravar no Info.plist. Rode tools/registrar_protocolo.sh no Mac."];
  UIAlertView *a = [[UIAlertView alloc] initWithTitle:@"Protocolo do dongle descoberto!" message:m delegate:self cancelButtonTitle:@"Depois" otherButtonTitles:saved ? @"Fechar app" : nil, nil];
  a.tag = ALERT_PROTOCOL; [a show];
}

#pragma mark - player
- (void)startPlayer {
  [self stopPlayer]; if (!_url || _rx.phase != TVZPhaseLive) return;
  _player = [[MPMoviePlayerController alloc] initWithContentURL:_url]; _player.movieSourceType = MPMovieSourceTypeStreaming;
  _player.controlStyle = MPMovieControlStyleNone; _player.scalingMode = MPMovieScalingModeAspectFit; _player.allowsAirPlay = NO; _player.shouldAutoplay = YES;
  _player.view.userInteractionEnabled = NO; _player.view.frame = _video.bounds; _player.view.backgroundColor = [UIColor blackColor];
  [_video insertSubview:_player.view belowSubview:_busy]; _lastTime = -1; _stalled = 0; [_player prepareToPlay]; [_player play]; [self refresh]; [_busy startAnimating];
}
- (void)stopPlayer { if (!_player) return; MPMoviePlayerController *p = _player; _player = nil; [p stop]; [p.view removeFromSuperview]; }
- (void)playerLoaded:(NSNotification *)n { if (n.object == _player && (_player.loadState & MPMovieLoadStatePlayable)) [_busy stopAnimating]; }
- (void)playerFinished:(NSNotification *)n {
  if (!_player || n.object != _player) return;
  NSError *e = n.userInfo[@"error"]; TVZLog(@"Player terminou (motivo %@) %@", n.userInfo[MPMoviePlayerPlaybackDidFinishReasonUserInfoKey], e ?: @"");
  [self stopPlayer]; [self refresh]; [self retryPlayer];
}
- (void)retryPlayer {
  if (_rx.phase != TVZPhaseLive) return;
  if (++_restarts > 20) { _hint.text = @"O player do iOS não conseguiu tocar este canal.\nVeja Mais > Log."; _hint.hidden = NO; return; }
  [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(startPlayer) object:nil];
  [self performSelector:@selector(startPlayer) withObject:nil afterDelay:_restarts < 4 ? 1.5 : 5];
}
- (void)watchdog {                                                  // imagem parada ha 12 s: recomeca do ao vivo
  if (!_player || _rx.phase != TVZPhaseLive) return;
  if (_player.playbackState == MPMoviePlaybackStatePaused && [UIApplication sharedApplication].applicationState == UIApplicationStateActive) [_player play];
  NSTimeInterval t = _player.currentPlaybackTime;
  if (t == t && t != _lastTime) { _lastTime = t; if (_stalled > 0) [_busy stopAnimating]; _stalled = 0; if (t > 20) _restarts = 0; return; }
  if (++_stalled == 3) [_busy startAnimating];
  if (_stalled >= 12) { TVZLog(@"Video parado ha 12 s; reiniciando o player."); [self stopPlayer]; [self retryPlayer]; }
}

#pragma mark - lista de canais
- (NSInteger)tableView:(UITableView *)t numberOfRowsInSection:(NSInteger)s { return (NSInteger)_rx.channels.count; }
- (UITableViewCell *)tableView:(UITableView *)t cellForRowAtIndexPath:(NSIndexPath *)ip {
  UITableViewCell *c = [t dequeueReusableCellWithIdentifier:@"c"] ?: [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:@"c"];
  NSDictionary *d = _rx.channels[(NSUInteger)ip.row]; int ch = [d[@"ch"] intValue], key = [d[@"key"] intValue];
  c.textLabel.text = key ? [NSString stringWithFormat:@"%d  %@", key, d[@"name"]] : d[@"name"];
  c.detailTextLabel.text = [NSString stringWithFormat:@"Canal físico %d · %u MHz", ch, channel_freq_hz(ch) / 1000000];
  c.accessoryType = ch == _rx.channel ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone; return c;
}
- (void)tableView:(UITableView *)t didSelectRowAtIndexPath:(NSIndexPath *)ip { [t deselectRowAtIndexPath:ip animated:YES]; [self watch:[_rx.channels[(NSUInteger)ip.row][@"ch"] intValue]]; }
- (void)tableView:(UITableView *)t commitEditingStyle:(UITableViewCellEditingStyle)e forRowAtIndexPath:(NSIndexPath *)ip { if (e == UITableViewCellEditingStyleDelete) [_rx removeChannelAtIndex:(NSUInteger)ip.row]; }
@end
