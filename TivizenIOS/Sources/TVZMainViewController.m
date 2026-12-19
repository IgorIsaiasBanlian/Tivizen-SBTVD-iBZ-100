#import "TVZMainViewController.h"
#import "TVZChannels.h"
#import <MediaPlayer/MediaPlayer.h>
#import <AVFoundation/AVFoundation.h>

@interface TVZMainViewController () {
  TVZDongle *_dongle; UILabel *_status; UIView *_videoBox; UILabel *_videoHint;
  UIButton *_btnConnect, *_btnScan, *_btnLog; UITableView *_table; UITextView *_logView;
  NSArray *_channels; MPMoviePlayerController *_player; NSTimer *_waitTimer; NSMutableString *_log;
  int _scanCh;
}
@end

@implementation TVZMainViewController

- (UIButton *)button:(NSString *)t frame:(CGRect)f action:(SEL)a {
  UIButton *b = [UIButton buttonWithType:UIButtonTypeRoundedRect]; b.frame = f; [b setTitle:t forState:UIControlStateNormal];
  [b addTarget:self action:a forControlEvents:UIControlEventTouchUpInside]; [self.view addSubview:b]; return b;
}
- (void)loadView {
  UIView *v = [[UIView alloc] initWithFrame:[[UIScreen mainScreen] applicationFrame]];
  v.backgroundColor = [UIColor blackColor]; v.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight; self.view = v;
}
- (void)viewDidLoad {
  [super viewDidLoad];
  CGFloat W = self.view.bounds.size.width, H = self.view.bounds.size.height;
  _log = [NSMutableString string];
  _status = [[UILabel alloc] initWithFrame:CGRectMake(8, 2, W - 16, 20)];
  _status.backgroundColor = [UIColor clearColor]; _status.textColor = [UIColor whiteColor]; _status.font = [UIFont boldSystemFontOfSize:13];
  _status.text = @"Tivizen SBTVD iBZ-100"; [self.view addSubview:_status];
  _videoBox = [[UIView alloc] initWithFrame:CGRectMake(0, 24, W, W * 9 / 16)]; _videoBox.backgroundColor = [UIColor colorWithWhite:0.1 alpha:1];
  _videoHint = [[UILabel alloc] initWithFrame:_videoBox.bounds]; _videoHint.textAlignment = (NSTextAlignment)1;   /* centro (igual em UITextAlignment e NSTextAlignment no iOS 6) */
  _videoHint.backgroundColor = [UIColor clearColor]; _videoHint.textColor = [UIColor grayColor]; _videoHint.font = [UIFont systemFontOfSize:14];
  _videoHint.text = @"Conecte o dongle e escolha um canal"; [_videoBox addSubview:_videoHint]; [self.view addSubview:_videoBox];
  CGFloat y = CGRectGetMaxY(_videoBox.frame) + 4, bw = (W - 16) / 3 - 4;
  _btnConnect = [self button:@"Conectar" frame:CGRectMake(8, y, bw, 34) action:@selector(onConnect)];
  _btnScan = [self button:@"Buscar canais" frame:CGRectMake(8 + bw + 6, y, bw, 34) action:@selector(onScan)];
  _btnLog = [self button:@"Log" frame:CGRectMake(8 + 2 * (bw + 6), y, bw, 34) action:@selector(onLog)];
  y += 40;
  _table = [[UITableView alloc] initWithFrame:CGRectMake(0, y, W, H - y) style:UITableViewStylePlain];
  _table.dataSource = self; _table.delegate = self; _table.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
  [self.view addSubview:_table];
  _logView = [[UITextView alloc] initWithFrame:_table.frame]; _logView.editable = NO; _logView.font = [UIFont fontWithName:@"Courier" size:10];
  _logView.hidden = YES; _logView.autoresizingMask = _table.autoresizingMask; [self.view addSubview:_logView];
  _channels = [TVZChannels savedChannels];
  [[AVAudioSession sharedInstance] setCategory:AVAudioSessionCategoryPlayback error:NULL];
  [[AVAudioSession sharedInstance] setActive:YES error:NULL];
  _dongle = [[TVZDongle alloc] init]; _dongle.delegate = self;
  [self dongleStateChanged:_dongle];
  [self onConnect];
}

#pragma mark - acoes
- (void)onConnect { if (_dongle.state == TVZStateIdle || _dongle.state == TVZStateNoAccessory) [_dongle connect]; else [_dongle disconnect]; }
- (void)onScan {
  if (_dongle.state == TVZStateTuning && _scanCh) { [_dongle stopScan]; return; }
  [self stopPlayer]; _channels = [NSArray array]; [_table reloadData]; [_dongle startScan];
}
- (void)onLog {
  _logView.hidden = !_logView.hidden; _table.hidden = !_logView.hidden;
  if (!_logView.hidden) { _logView.text = _log; [_logView scrollRangeToVisible:NSMakeRange([_log length], 0)]; [UIPasteboard generalPasteboard].string = _log; }
  [_btnLog setTitle:_logView.hidden ? @"Log" : @"Canais" forState:UIControlStateNormal];
}

#pragma mark - delegate do dongle
- (void)dongle:(TVZDongle *)d log:(NSString *)line {
  [_log appendFormat:@"%@\n", line]; if ([_log length] > 60000) [_log deleteCharactersInRange:NSMakeRange(0, 20000)];
  if (!_logView.hidden) { _logView.text = _log; [_logView scrollRangeToVisible:NSMakeRange([_log length], 0)]; }
}
- (void)dongleStateChanged:(TVZDongle *)d {
  _status.text = [d stateText];
  BOOL on = !(d.state == TVZStateIdle || d.state == TVZStateNoAccessory);
  [_btnConnect setTitle:on ? @"Desconectar" : @"Conectar" forState:UIControlStateNormal];
  _btnScan.enabled = (d.state >= TVZStateReady);
}
- (void)dongle:(TVZDongle *)d scanFoundChannel:(int)ch {
  NSMutableArray *tmp = [NSMutableArray arrayWithArray:_channels];
  [tmp addObject:[NSDictionary dictionaryWithObjectsAndKeys:[NSNumber numberWithInt:ch], @"ch", [NSString stringWithFormat:@"Canal %d", ch], @"name", nil]];
  _channels = tmp; [_table reloadData];
}
- (void)dongle:(TVZDongle *)d scanProgress:(int)ch {
  _scanCh = ch;
  if (ch) { _status.text = [NSString stringWithFormat:@"Buscando... canal %d de 69", ch]; [_btnScan setTitle:@"Parar" forState:UIControlStateNormal]; }
  else { [_btnScan setTitle:@"Buscar canais" forState:UIControlStateNormal]; _channels = [TVZChannels savedChannels]; [_table reloadData]; }
}

#pragma mark - tabela
- (NSInteger)tableView:(UITableView *)t numberOfRowsInSection:(NSInteger)s { return [_channels count] ? [_channels count] : 1; }
- (UITableViewCell *)tableView:(UITableView *)t cellForRowAtIndexPath:(NSIndexPath *)ip {
  UITableViewCell *c = [t dequeueReusableCellWithIdentifier:@"c"];
  if (!c) c = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:@"c"];
  if ([_channels count]) c.textLabel.text = [[_channels objectAtIndex:ip.row] objectForKey:@"name"];
  else c.textLabel.text = @"Nenhum canal. Toque em \"Buscar canais\".";
  return c;
}
- (void)tableView:(UITableView *)t didSelectRowAtIndexPath:(NSIndexPath *)ip {
  [t deselectRowAtIndexPath:ip animated:YES];
  if (![_channels count]) return;
  int ch = [[[_channels objectAtIndex:ip.row] objectForKey:@"ch"] intValue];
  [self stopPlayer]; _videoHint.hidden = NO; _videoHint.text = @"Sintonizando... (aguarde alguns segundos)";
  [_dongle tuneChannel:ch];
  _waitTimer = [NSTimer scheduledTimerWithTimeInterval:0.5 target:self selector:@selector(pollSegments) userInfo:nil repeats:YES];
}

#pragma mark - player
- (void)pollSegments {
  if (_dongle.server.segmentCount < 2) return;
  [_waitTimer invalidate]; _waitTimer = nil; [self startPlayer];
}
- (void)startPlayer {
  _player = [[MPMoviePlayerController alloc] initWithContentURL:[_dongle.server playlistURL]];
  _player.movieSourceType = MPMovieSourceTypeStreaming; _player.controlStyle = MPMovieControlStyleEmbedded;
  _player.view.frame = _videoBox.bounds; [_videoBox addSubview:_player.view]; _videoHint.hidden = YES;
  [_player prepareToPlay]; [_player play];
}
- (void)stopPlayer {
  [_waitTimer invalidate]; _waitTimer = nil;
  if (_player) { [_player stop]; [_player.view removeFromSuperview]; _player = nil; }
}
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)o { return o == UIInterfaceOrientationPortrait; }
@end
