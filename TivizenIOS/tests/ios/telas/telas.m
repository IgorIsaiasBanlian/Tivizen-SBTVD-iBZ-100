// Abre a interface real do app, aperta os botoes e fotografa cada tela. Uso: telas PASTA
#import <UIKit/UIKit.h>
#import "TVZMainViewController.h"
#import "TVZLog.h"
#import "TVZReceiver.h"
#include "../fakes.h"

@implementation NSDateFormatter (SemICU)                 // o GNUstep daqui nao tem ICU; so os formatos que o app usa
- (NSString *)stringFromDate:(NSDate *)d {
  double t = d.timeIntervalSince1970; time_t s = (time_t)t; struct tm m; localtime_r(&s, &m); char b[64];
  if ([self.dateFormat hasPrefix:@"HH"]) { strftime(b, sizeof b, "%H:%M:%S", &m); return [NSString stringWithFormat:@"%s.%03d", b, (int)((t - (double)s) * 1000)]; }
  strftime(b, sizeof b, "%Y-%m-%d_%H-%M-%S", &m); return @(b);
}
@end
static UIWindow *W; static TVZMainViewController *V; static TVZReceiver *R; static NSString *gOut; static int gFail;
static BOOL until(double secs, BOOL (^ok)(void)) {
  NSDate *end = [NSDate dateWithTimeIntervalSinceNow:secs];
  while (!ok() && [end timeIntervalSinceNow] > 0) @autoreleasepool { [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.02]]; [W layoutIfNeeded]; }
  return ok();
}
static void need(BOOL c, const char *what) { if (!c) { gFail++; printf("  FALHOU: %s (fase %d)\n", what, R.phase); } }
static void shot(NSString *n) { ui_snapshot(W, [gOut stringByAppendingPathComponent:n]); }
static UITableView *table(UIView *v) { if ([v isKindOfClass:[UITableView class]]) return (UITableView *)v; for (UIView *s in v.subviews) { UITableView *t = table(s); if (t) return t; } return nil; }
static BOOL playing(void) { id p = [V valueForKey:@"player"]; double t = p ? [[p valueForKey:@"currentPlaybackTime"] doubleValue] : NAN; return t == t; }
static void pick(int row) { NSUInteger ix[2] = { 0, (NSUInteger)row }; UITableView *t = table(V.view); [t.delegate tableView:t didSelectRowAtIndexPath:[NSIndexPath indexPathWithIndexes:ix length:2]]; }

int main(int ac, char **av) {
  @autoreleasepool {
    gOut = @(av[1]); fakes_start(); for (NSString *k in @[@"channels", @"channelsDemo", @"last"]) [[NSUserDefaults standardUserDefaults] removeObjectForKey:k];
    TVZLog(@"Tivizen %@ em iOS %@", [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"], [UIDevice currentDevice].systemVersion);
    W = [[UIWindow alloc] initWithFrame:CGRectMake(0, 0, 320, 480)]; W.rootViewController = V = [TVZMainViewController new]; [W makeKeyAndVisible]; R = [V valueForKey:@"rx"]; UIView *v = V.view;

    need(until(3, ^{ return (BOOL)(R.phase == TVZPhaseNoAccessory); }), "sem dongle"); until(.2, ^{ return NO; }); shot(@"1-sem-dongle.png");
    need(ui_press(v, @"Mais"), "botao Mais"); shot(@"2-menu.png"); ui_choose(3);
    need(until(12, ^{ return (BOOL)(R.phase == TVZPhaseReady && R.demo); }), "demonstracao"); until(.2, ^{ return NO; }); shot(@"3-pronto.png");
    need(ui_press(v, @"Buscar canais"), "botao Buscar"); need(until(40, ^{ return (BOOL)([[[V valueForKey:@"status"] text] rangeOfString:@"canal 27"].length > 0); }), "busca"); shot(@"4-buscando.png");
    need(until(60, ^{ return (BOOL)(!R.scanning && R.channels.count == 2); }), "fim da busca"); until(.3, ^{ return NO; }); shot(@"5-canais.png");
    pick(0); need(until(20, ^{ return (BOOL)(R.phase == TVZPhaseLive); }), "ao vivo"); shot(@"6-carregando.png"); need(until(25, ^{ return playing(); }), "video"); need(until(5, ^{ return (BOOL)(R.nextText != nil && R.signalPercent > 0); }), "programacao"); until(4, ^{ return NO; }); shot(@"7-assistindo.png");
    need(ui_press(v, @"Gravar"), "botao Gravar"); need(until(3, ^{ return R.recording; }), "gravacao"); until(2.5, ^{ return NO; }); shot(@"8-gravando.png"); ui_press(v, @"Encerrar");
    ui_rotate(V, UIInterfaceOrientationLandscapeRight); until(3, ^{ return NO; }); shot(@"9-tela-cheia.png");
    ui_rotate(V, UIInterfaceOrientationPortrait); until(.3, ^{ return NO; }); shot(@"10-de-volta.png");
    need(ui_press(v, @"Parar"), "botao Parar"); need(until(4, ^{ return (BOOL)(R.phase == TVZPhaseReady); }), "parou"); ui_rotate(V, UIInterfaceOrientationLandscapeRight); shot(@"11-deitado.png"); ui_press(v, @"Mais"); shot(@"12-menu-deitado.png"); ui_choose(6); ui_rotate(V, UIInterfaceOrientationPortrait);
    ui_press(v, @"Mais"); ui_choose(1); until(.2, ^{ return NO; }); shot(@"13-log.png"); ui_press(W, @"Fechar"); ui_press(v, @"Mais"); ui_choose(0); until(.2, ^{ return NO; }); shot(@"14-diagnostico.png"); ui_press(W, @"Fechar");
    // cancelar a busca no meio tem que devolver a tela ao normal e manter a lista
    ui_press(v, @"Buscar canais"); need(until(5, ^{ return (BOOL)(R.scanning && [[[V valueForKey:@"hint"] text] hasPrefix:@"Buscando"]); }), "aviso de busca"); need(ui_press(v, @"Cancelar"), "botao Cancelar");
    need(until(8, ^{ return (BOOL)(!R.scanning && R.phase == TVZPhaseReady && ![[[V valueForKey:@"hint"] text] hasPrefix:@"Buscando"]); }), "busca cancelada"); need([table(v).dataSource tableView:table(v) numberOfRowsInSection:0] == 2, "lista preservada");
    ui_press(v, @"Mais"); ui_choose(4); gAlert->_field.text = @"25"; shot(@"15-sintonizar.png"); ui_choose(1); need(until(8, ^{ return (BOOL)([[[V valueForKey:@"hint"] text] hasPrefix:@"Sem sinal"]); }), "aviso de sem sinal"); shot(@"16-sem-sinal.png");
    ui_press(v, @"Mais"); ui_choose(3); need(until(8, ^{ return (BOOL)(!R.demo && R.phase == TVZPhaseNoAccessory); }), "sair da demonstracao");
    NSString *res = [NSBundle mainBundle].resourcePath; plug(SIM_TVNB, [NSData dataWithContentsOfFile:[res stringByAppendingPathComponent:@"demo.ts"]], [NSData dataWithContentsOfFile:[res stringByAppendingPathComponent:@"isdbt_rio.inp"]]);
    need(until(20, ^{ return (BOOL)(gAlert != nil && R.phase == TVZPhaseReady); }), "protocolo descoberto"); until(.3, ^{ return NO; }); shot(@"17-protocolo.png"); ui_choose(0);
    ui_press(v, @"Mais"); ui_choose(0); until(.2, ^{ return NO; }); shot(@"18-diagnostico-dongle.png"); ui_press(W, @"Fechar");
    NSDictionary *pl = [NSDictionary dictionaryWithContentsOfFile:[res stringByAppendingPathComponent:@"Info.plist"]]; need([pl[@"UISupportedExternalAccessoryProtocols"][0] isEqual:@"com.exemplo.tivizen"], "Info.plist nao recebeu o protocolo");
    unplug(); until(1.5, ^{ return NO; }); plug(SIM_MUDO, nil, nil); need(until(25, ^{ return (BOOL)(R.phase == TVZPhaseFailed); }), "dongle mudo"); until(.2, ^{ return NO; }); shot(@"19-sem-resposta.png");
    printf("%d falha(s), %d texto(s) cortado(s) ou barra(s) estourada(s)\n", gFail, gTruncated); fflush(stdout); _exit(gFail || gTruncated);
  }
}
