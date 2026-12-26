#import "TVZTextViewController.h"
@implementation TVZTextViewController { NSString *_name; NSString *(^_provider)(void); UITextView *_text; UIToolbar *_bar; }
- (id)initWithTitle:(NSString *)t text:(NSString *(^)(void))p { if ((self = [super init])) { _name = [t copy]; _provider = [p copy]; } return self; }
- (void)viewDidLoad {
  [super viewDidLoad]; self.view.backgroundColor = [UIColor blackColor];
  _bar = [[UIToolbar alloc] initWithFrame:CGRectZero]; _bar.barStyle = UIBarStyleBlack;
  UIBarButtonItem *flex = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:NULL];
  _bar.items = @[[[UIBarButtonItem alloc] initWithTitle:@"Fechar" style:UIBarButtonItemStyleBordered target:self action:@selector(close)], flex,
                 [[UIBarButtonItem alloc] initWithTitle:@"Atualizar" style:UIBarButtonItemStyleBordered target:self action:@selector(reload)],
                 [[UIBarButtonItem alloc] initWithTitle:@"Copiar" style:UIBarButtonItemStyleBordered target:self action:@selector(copyAll)]];
  _text = [[UITextView alloc] initWithFrame:CGRectZero]; _text.editable = NO; _text.font = [UIFont fontWithName:@"Courier" size:11];
  _text.backgroundColor = [UIColor blackColor]; _text.textColor = [UIColor colorWithRed:0.6 green:1 blue:0.6 alpha:1]; _text.accessibilityLabel = _name;
  [self.view addSubview:_text]; [self.view addSubview:_bar]; [self reload];
}
- (void)viewWillLayoutSubviews {
  CGSize s = self.view.bounds.size; CGFloat top = self.view.window && [self.view convertPoint:CGPointZero toView:nil].y < 1 && ![UIApplication sharedApplication].statusBarHidden ? 20 : 0;
  _bar.frame = CGRectMake(0, top, s.width, 44); _text.frame = CGRectMake(0, top + 44, s.width, s.height - top - 44);
}
- (void)reload { _text.text = _provider(); if (_text.text.length) [_text scrollRangeToVisible:NSMakeRange(0, 1)]; }
- (void)copyAll { [UIPasteboard generalPasteboard].string = _text.text ?: @""; [[[UIAlertView alloc] initWithTitle:@"Copiado" message:nil delegate:nil cancelButtonTitle:@"OK" otherButtonTitles:nil] show]; }
- (void)close { [self dismissViewControllerAnimated:YES completion:NULL]; }
- (UIInterfaceOrientationMask)supportedInterfaceOrientations { return UIInterfaceOrientationMaskAllButUpsideDown; }
- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)o { return o != UIInterfaceOrientationPortraitUpsideDown; }
@end
