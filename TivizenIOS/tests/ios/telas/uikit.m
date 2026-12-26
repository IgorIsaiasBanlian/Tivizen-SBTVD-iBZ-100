#import <UIKit/UIKit.h>
#import <MediaPlayer/MediaPlayer.h>
#import <AVFoundation/AVFoundation.h>
#include <pango/pangocairo.h>
#include <stdarg.h>
#include <unistd.h>

static cairo_t *C; static UIApplication *gApp; static BOOL gBarHidden; UIActionSheet *gSheet; UIAlertView *gAlert; int gTruncated;

#pragma mark - cor, fonte e texto
@implementation UIColor
+ (UIColor *)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a { UIColor *c = [self new]; c->r = r; c->g = g; c->b = b; c->a = a; return c; }
+ (UIColor *)colorWithWhite:(CGFloat)w alpha:(CGFloat)a { return [self colorWithRed:w green:w blue:w alpha:a]; }
+ (UIColor *)blackColor { return [self colorWithWhite:0 alpha:1]; } + (UIColor *)whiteColor { return [self colorWithWhite:1 alpha:1]; } + (UIColor *)grayColor { return [self colorWithWhite:0.5 alpha:1]; }
+ (UIColor *)lightGrayColor { return [self colorWithWhite:0.667 alpha:1]; } + (UIColor *)redColor { return [self colorWithRed:1 green:0 blue:0 alpha:1]; } + (UIColor *)clearColor { return [self colorWithWhite:0 alpha:0]; }
- (void)set { if (C) cairo_set_source_rgba(C, r, g, b, a); }
@end
@implementation UIFont
static UIFont *font(NSString *f, double s, BOOL b) { UIFont *x = [UIFont new]; x->family = f; x->size = s; x->bold = b; return x; }
+ (UIFont *)systemFontOfSize:(CGFloat)s { return font(@"Nimbus Sans", s, NO); } + (UIFont *)boldSystemFontOfSize:(CGFloat)s { return font(@"Nimbus Sans", s, YES); }
+ (UIFont *)fontWithName:(NSString *)n size:(CGFloat)s { return font([n hasPrefix:@"Courier"] ? @"Nimbus Mono PS" : @"Nimbus Sans", s, [n hasSuffix:@"Bold"]); }
@end
void UIRectFill(CGRect r) { if (C) { cairo_rectangle(C, r.origin.x, r.origin.y, r.size.width, r.size.height); cairo_fill(C); } }

static PangoLayout *layout(NSString *s, UIFont *f, double width) {
  static cairo_surface_t *dummy; static cairo_t *dc; if (!dc) { dummy = cairo_image_surface_create(CAIRO_FORMAT_ARGB32, 4, 4); dc = cairo_create(dummy); }
  PangoLayout *l = pango_cairo_create_layout(C ? C : dc); PangoFontDescription *d = pango_font_description_new();
  pango_font_description_set_family(d, f->family.UTF8String); pango_font_description_set_absolute_size(d, f->size * PANGO_SCALE); if (f->bold) pango_font_description_set_weight(d, PANGO_WEIGHT_BOLD);
  pango_layout_set_font_description(l, d); pango_font_description_free(d);
  cairo_font_options_t *o = cairo_font_options_create(); cairo_font_options_set_hint_style(o, CAIRO_HINT_STYLE_NONE); cairo_font_options_set_hint_metrics(o, CAIRO_HINT_METRICS_OFF); cairo_font_options_set_antialias(o, CAIRO_ANTIALIAS_GRAY);
  pango_cairo_context_set_font_options(pango_layout_get_context(l), o); cairo_font_options_destroy(o); pango_context_set_round_glyph_positions(pango_layout_get_context(l), FALSE); pango_layout_context_changed(l);
  pango_layout_set_text(l, (s ?: @"").UTF8String, -1); if (width > 0) { pango_layout_set_width(l, (int)(width * PANGO_SCALE)); pango_layout_set_wrap(l, PANGO_WRAP_WORD_CHAR); }
  return l;
}
static double textWidth(NSString *s, UIFont *f) { PangoLayout *l = layout(s, f, 0); PangoRectangle r; pango_layout_get_extents(l, NULL, &r); g_object_unref(l); return (double)r.width / PANGO_SCALE; }
static double lineHeight(UIFont *f) { return ceil(f->size * 1.22); }              // Helvetica no iOS 6
// Desenha centralizado na vertical. Devolve YES se algo ficou de fora.
static BOOL text(NSString *s, UIFont *f, UIColor *c, CGRect r, UITextAlign al, int maxLines, double valign) {
  if (!s.length || r.size.width <= 0) return NO;
  double lh = lineHeight(f); int fit = (int)floor((r.size.height + 0.5) / lh); if (fit < 1) fit = 1;
  int cap = maxLines <= 0 || fit < maxLines ? fit : maxLines; PangoLayout *l = layout(s, f, r.size.width); int all = pango_layout_get_line_count(l), n = all; BOOL cut = all > cap;
  if (cut) { n = cap; int paras = 1; for (const char *p = s.UTF8String; *p; p++) if (*p == '\n') paras++; pango_layout_set_ellipsize(l, PANGO_ELLIPSIZE_END); pango_layout_set_height(l, paras > 1 ? -(cap >= paras ? 1 : 1) : -cap); if (pango_layout_get_line_count(l) < n) n = pango_layout_get_line_count(l); }
  double y = r.origin.y + (r.size.height - n * lh) * valign; [c set];
  for (int i = 0; i < n; i++) {
    PangoLayoutLine *line = pango_layout_get_line_readonly(l, i); PangoRectangle e; pango_layout_line_get_extents(line, NULL, &e); double w = (double)e.width / PANGO_SCALE;
    double x = r.origin.x + (al == NSTextAlignmentCenter ? (r.size.width - w) / 2 : al == NSTextAlignmentRight ? r.size.width - w : 0);
    if (C) { cairo_move_to(C, x, y + i * lh + lh * 0.79); pango_cairo_show_layout_line(C, line); }
  }
  g_object_unref(l); return cut;
}
static void complain(NSString *what, NSString *s) { gTruncated++; printf("    !! %s: \"%s\"\n", what.UTF8String, [s stringByReplacingOccurrencesOfString:@"\n" withString:@" / "].UTF8String); }

#pragma mark - formas
static void rounded(CGRect r, double k) {
  double x = r.origin.x, y = r.origin.y, w = r.size.width, h = r.size.height; cairo_new_sub_path(C);
  cairo_arc(C, x + w - k, y + k, k, -M_PI / 2, 0); cairo_arc(C, x + w - k, y + h - k, k, 0, M_PI / 2); cairo_arc(C, x + k, y + h - k, k, M_PI / 2, M_PI); cairo_arc(C, x + k, y + k, k, M_PI, 3 * M_PI / 2); cairo_close_path(C);
}
// degrade de vidro do iOS 6: dois trechos, com um degrau no meio
static void glass(CGRect r, double k, double a0, double a1, double b0, double b1, double alpha) {
  cairo_pattern_t *p = cairo_pattern_create_linear(0, r.origin.y, 0, r.origin.y + r.size.height);
  cairo_pattern_add_color_stop_rgba(p, 0, a0, a0, a0, alpha); cairo_pattern_add_color_stop_rgba(p, .5, a1, a1, a1, alpha); cairo_pattern_add_color_stop_rgba(p, .5, b0, b0, b0, alpha); cairo_pattern_add_color_stop_rgba(p, 1, b1, b1, b1, alpha);
  if (k > 0) rounded(r, k); else cairo_rectangle(C, r.origin.x, r.origin.y, r.size.width, r.size.height);
  cairo_set_source(C, p); cairo_fill(C); cairo_pattern_destroy(p);
}

#pragma mark - views
@implementation UIResponder @end
@implementation UIView
- (id)init { return [self initWithFrame:CGRectZero]; }
- (id)initWithFrame:(CGRect)f { if ((self = [super init])) { _subs = [NSMutableArray array]; _taps = [NSMutableArray array]; _userInteractionEnabled = YES; _frame = f; _needsLayout = YES; } return self; }
- (void)setFrame:(CGRect)f { if (f.size.width != _frame.size.width || f.size.height != _frame.size.height) _needsLayout = YES; _frame = f; }
- (CGRect)bounds { return CGRectMake(0, 0, _frame.size.width, _frame.size.height); }
- (CGPoint)center { return CGPointMake(CGRectGetMidX(_frame), CGRectGetMidY(_frame)); }
- (void)setCenter:(CGPoint)c { _frame.origin = CGPointMake(c.x - _frame.size.width / 2, c.y - _frame.size.height / 2); }
- (NSArray *)subviews { return _subs; } - (UIView *)superview { return _super; }
- (UIWindow *)window { UIView *v = self; while (v && ![v isKindOfClass:[UIWindow class]]) v = v->_super; return (UIWindow *)v; }
- (void)addSubview:(UIView *)v { [v removeFromSuperview]; v->_super = self; [_subs addObject:v]; _needsLayout = YES; }
- (void)insertSubview:(UIView *)v belowSubview:(UIView *)o { [v removeFromSuperview]; v->_super = self; NSUInteger i = [_subs indexOfObjectIdenticalTo:o]; [_subs insertObject:v atIndex:i == NSNotFound ? _subs.count : i]; _needsLayout = YES; }
- (void)removeFromSuperview { UIView *s = _super; _super = nil; if (s) [s->_subs removeObjectIdenticalTo:self]; }
- (void)addGestureRecognizer:(id)g { [_taps addObject:g]; }
- (void)setNeedsDisplay {} - (void)setNeedsLayout { _needsLayout = YES; } - (void)drawRect:(CGRect)r {}
- (void)layoutIfNeeded { if (_needsLayout) { _needsLayout = NO; [_vc viewWillLayoutSubviews]; } for (UIView *v in [_subs copy]) [v layoutIfNeeded]; }
- (CGPoint)convertPoint:(CGPoint)p toView:(UIView *)t { for (UIView *v = self; v && v != t; v = v->_super) { p.x += v->_frame.origin.x; p.y += v->_frame.origin.y; } return p; }
+ (void)animateWithDuration:(NSTimeInterval)d animations:(void (^)(void))a { a(); }
- (void)paint {
  if (_hidden || _frame.size.width <= 0 || _frame.size.height <= 0) return;
  cairo_save(C); cairo_translate(C, _frame.origin.x, _frame.origin.y);
  if (_clipsToBounds) { cairo_rectangle(C, 0, 0, _frame.size.width, _frame.size.height); cairo_clip(C); }
  if (_backgroundColor && _backgroundColor->a > 0) { [_backgroundColor set]; UIRectFill(self.bounds); }
  [self drawRect:self.bounds]; for (UIView *v in [_subs copy]) [v paint];
  cairo_restore(C);
}
@end
@implementation UIWindow
- (void)setRootViewController:(UIViewController *)v { _rootViewController = v; }
- (void)makeKeyAndVisible { UIView *v = _rootViewController.view; v.frame = self.bounds; [self addSubview:v]; [self layoutIfNeeded]; }
@end
@implementation UILabel
- (id)initWithFrame:(CGRect)f { if ((self = [super initWithFrame:f])) { _numberOfLines = 1; _textColor = [UIColor blackColor]; _font = [UIFont systemFontOfSize:17]; } return self; }
- (void)drawRect:(CGRect)r {
  UIFont *f = _font; if (_adjustsFontSizeToFitWidth && _numberOfLines == 1) { double w = textWidth(_text, f) + 1; if (w > r.size.width) f = font(f->family, f->size * MAX(r.size.width / w * 0.99, _minimumScaleFactor), f->bold); }
  if (text(_text, f, _textColor, r, _textAlignment, (int)_numberOfLines, 0.5)) complain(@"texto cortado", _text);
}
@end
@implementation UITextView
- (void)scrollRangeToVisible:(NSRange)r {}
- (void)drawRect:(CGRect)r { cairo_save(C); cairo_rectangle(C, 0, 0, r.size.width, r.size.height); cairo_clip(C); text(_text, _font, _textColor, CGRectMake(8, 8, r.size.width - 16, 20000), NSTextAlignmentLeft, 0, 0); cairo_restore(C); }
@end
@implementation UITextField @end
@implementation UIActivityIndicatorView { BOOL _on; }
- (id)initWithActivityIndicatorStyle:(UIActivityIndicatorViewStyle)s { return [super initWithFrame:CGRectMake(0, 0, 20, 20)]; }
- (void)startAnimating { _on = YES; self.hidden = NO; } - (void)stopAnimating { _on = NO; if (_hidesWhenStopped) self.hidden = YES; } - (BOOL)isAnimating { return _on; }
- (void)drawRect:(CGRect)r { cairo_set_line_cap(C, CAIRO_LINE_CAP_ROUND); cairo_set_line_width(C, 2); for (int i = 0; i < 12; i++) { double a = i * M_PI / 6; cairo_set_source_rgba(C, 1, 1, 1, 0.25 + 0.75 * i / 11); cairo_move_to(C, 10 + 5 * sin(a), 10 - 5 * cos(a)); cairo_line_to(C, 10 + 9 * sin(a), 10 - 9 * cos(a)); cairo_stroke(C); } }
@end
@implementation UITapGestureRecognizer - (id)initWithTarget:(id)t action:(SEL)a { if ((self = [super init])) { target = t; action = a; } return self; } @end

#pragma mark - barra
@implementation UIBarButtonItem
- (id)initWithTitle:(NSString *)t style:(UIBarButtonItemStyle)s target:(id)o action:(SEL)a { if ((self = [super init])) { _title = [t copy]; target = o; action = a; _enabled = YES; } return self; }
- (id)initWithBarButtonSystemItem:(UIBarButtonSystemItem)i target:(id)o action:(SEL)a { if ((self = [super init])) { flexible = YES; _enabled = YES; } return self; }
@end
@implementation UIToolbar
#define MARGIN 6
#define GAP 10
#define PAD 10
- (CGFloat)contentWidth { CGFloat w = 2 * MARGIN; int n = 0; for (UIBarButtonItem *i in _items) if (!i->flexible) { w += ceil(textWidth(i.title, [UIFont boldSystemFontOfSize:12])) + 2 * PAD; n++; } return w + (n - 1) * GAP; }
- (void)drawRect:(CGRect)r {
  glass(r, 0, .36, .17, .10, .02, 1); cairo_set_source_rgb(C, .47, .47, .47); cairo_rectangle(C, 0, 0, r.size.width, .5); cairo_fill(C);
  UIFont *f = [UIFont boldSystemFontOfSize:12]; double extra = r.size.width - self.contentWidth, x = MARGIN;
  if (extra < 0) complain([NSString stringWithFormat:@"barra estoura %.0f pt", -extra], [[_items valueForKey:@"title"] description]);
  for (UIBarButtonItem *i in _items) {
    if (i->flexible) { x += MAX(extra, 0); continue; }
    double w = ceil(textWidth(i.title, f)) + 2 * PAD; i->rect = CGRectMake(x, 7, w, 30);
    cairo_save(C); if (!i.enabled) cairo_push_group(C);
    CGRect b = CGRectMake(x, 7.5, w, 29); cairo_set_source_rgba(C, 1, 1, 1, .16); rounded(CGRectMake(x, 8, w, 29.5), 5); cairo_fill(C);
    glass(b, 5, .42, .24, .15, .07, 1); cairo_set_source_rgba(C, 0, 0, 0, .75); cairo_set_line_width(C, 1); rounded(CGRectInset(b, .25, .25), 5); cairo_stroke(C);
    text(i.title, f, [UIColor colorWithWhite:0 alpha:.6], CGRectMake(x, 6, w, 30), NSTextAlignmentCenter, 1, .5); text(i.title, f, [UIColor whiteColor], CGRectMake(x, 7, w, 30), NSTextAlignmentCenter, 1, .5);
    if (!i.enabled) { cairo_pop_group_to_source(C); cairo_paint_with_alpha(C, .45); }
    cairo_restore(C); x += w + GAP;
  }
}
@end

#pragma mark - tabela
@implementation NSIndexPath (UITable) - (NSInteger)row { return (NSInteger)[self indexAtPosition:1]; } - (NSInteger)section { return (NSInteger)[self indexAtPosition:0]; } @end
@implementation UITableViewCell
- (id)initWithStyle:(UITableViewCellStyle)s reuseIdentifier:(NSString *)i {
  if ((self = [super initWithFrame:CGRectMake(0, 0, 320, 44)])) { _textLabel = [[UILabel alloc] initWithFrame:CGRectZero]; _textLabel.font = [UIFont boldSystemFontOfSize:18]; _detailTextLabel = [[UILabel alloc] initWithFrame:CGRectZero]; _detailTextLabel.font = [UIFont systemFontOfSize:14]; _detailTextLabel.textColor = [UIColor grayColor]; [self addSubview:_textLabel]; [self addSubview:_detailTextLabel]; }
  return self;
}
- (void)drawRect:(CGRect)r {
  double w = r.size.width - 20 - (_accessoryType ? 24 : 0); _textLabel.frame = CGRectMake(10, 2, w, 22); _detailTextLabel.frame = CGRectMake(10, 24, w, 18);
  if (_accessoryType == UITableViewCellAccessoryCheckmark) { cairo_set_source_rgb(C, .22, .33, .53); cairo_set_line_width(C, 2.6); double x = r.size.width - 23; cairo_move_to(C, x, 22); cairo_line_to(C, x + 4.5, 27); cairo_line_to(C, x + 13, 15.5); cairo_stroke(C); }
}
@end
@implementation UITableView { NSMutableArray *_cells; }
- (id)initWithFrame:(CGRect)f style:(UITableViewStyle)s { if ((self = [super initWithFrame:f])) { self.backgroundColor = [UIColor whiteColor]; self.clipsToBounds = YES; } return self; }
- (void)reloadData {
  for (UIView *v in _cells) [v removeFromSuperview];
  _cells = [NSMutableArray array]; NSInteger n = [_dataSource tableView:self numberOfRowsInSection:0];
  for (NSInteger i = 0; i < n; i++) { NSUInteger ix[2] = { 0, (NSUInteger)i }; UITableViewCell *c = [_dataSource tableView:self cellForRowAtIndexPath:[NSIndexPath indexPathWithIndexes:ix length:2]]; [_cells addObject:c]; [self addSubview:c]; }
}
- (UITableViewCell *)dequeueReusableCellWithIdentifier:(NSString *)i { return nil; } - (void)deselectRowAtIndexPath:(NSIndexPath *)i animated:(BOOL)a {}
- (void)drawRect:(CGRect)r {
  if (!_cells) [self reloadData];
  int i = 0; for (UIView *c in _cells) c.frame = CGRectMake(0, 44 * i++, r.size.width, 44);
  cairo_set_source_rgb(C, .88, .88, .88); for (double y = 43; y < r.size.height; y += 44) { cairo_rectangle(C, 0, y, r.size.width, 1); cairo_fill(C); }
}
@end

#pragma mark - menu e alerta
static void button(NSString *t, CGRect b, BOOL dark) {
  cairo_set_source_rgba(C, 0, 0, 0, .8); rounded(CGRectInset(b, -2, -2), 11); cairo_fill(C);
  if (dark) glass(b, 9, .45, .26, .17, .11, 1); else glass(b, 9, .99, .91, .84, .79, 1);
  text(t, [UIFont boldSystemFontOfSize:19], dark ? [UIColor whiteColor] : [UIColor blackColor], b, NSTextAlignmentCenter, 1, .5);
}
static NSMutableArray *collect(NSString *first, va_list a) { NSMutableArray *m = [NSMutableArray array]; for (NSString *s = first; s; s = va_arg(a, NSString *)) [m addObject:s]; return m; }
@implementation UIActionSheet
- (id)initWithTitle:(NSString *)t delegate:(id)d cancelButtonTitle:(NSString *)c destructiveButtonTitle:(NSString *)x otherButtonTitles:(NSString *)o, ... { if ((self = [super initWithFrame:CGRectZero])) { va_list a; va_start(a, o); _titles = collect(o, a); va_end(a); _delegate = d; _cancelButtonIndex = -1; } return self; }
- (NSInteger)addButtonWithTitle:(NSString *)t { [_titles addObject:t]; return (NSInteger)_titles.count - 1; }
- (void)showFromBarButtonItem:(UIBarButtonItem *)i animated:(BOOL)a { gSheet = self; }
- (void)drawIn:(CGSize)s {
  double h = 20 + 53 * (double)_titles.count + 12; if (h > s.height) printf("    (menu maior que a tela: no iOS ele vira uma lista rolavel)\n");
  cairo_set_source_rgba(C, 0, 0, 0, .4); cairo_rectangle(C, 0, 0, s.width, s.height); cairo_fill(C); double y = s.height - h;
  glass(CGRectMake(0, y, s.width, h), 0, .22, .13, .12, .08, .92); cairo_set_source_rgba(C, 1, 1, 1, .35); cairo_rectangle(C, 0, y, s.width, 1); cairo_fill(C); y += 20;
  for (NSUInteger i = 0; i < _titles.count; i++) { if ((NSInteger)i == _cancelButtonIndex) y += 8; button(_titles[i], CGRectMake(22, y, s.width - 44, 43), (NSInteger)i == _cancelButtonIndex); y += 53; }
}
@end
@implementation UIAlertView
- (id)initWithTitle:(NSString *)t message:(NSString *)m delegate:(id)d cancelButtonTitle:(NSString *)c otherButtonTitles:(NSString *)o, ... { if ((self = [super initWithFrame:CGRectZero])) { va_list a; va_start(a, o); _titles = collect(o, a); va_end(a); if (c) [_titles insertObject:c atIndex:0]; _title = t; _message = m; _delegate = d; _field = [UITextField new]; } return self; }
- (UITextField *)textFieldAtIndex:(NSInteger)i { return _field; } - (void)show { gAlert = self; }
- (void)drawIn:(CGSize)s {
  UIFont *b = [UIFont boldSystemFontOfSize:18], *f = [UIFont systemFontOfSize:16]; PangoLayout *l = layout(_message, f, 260), *t = layout(_title, b, 260);
  double tl = pango_layout_get_line_count(t), ml = _message ? pango_layout_get_line_count(l) : 0, th = tl * lineHeight(b), mh = ml * lineHeight(f), fh = _alertViewStyle == UIAlertViewStylePlainTextInput ? 42 : 0, h = 16 + th + 8 + mh + 16 + fh + 44 + 14; g_object_unref(l); g_object_unref(t);
  cairo_set_source_rgba(C, 0, 0, 0, .45); cairo_rectangle(C, 0, 0, s.width, s.height); cairo_fill(C); CGRect r = CGRectMake((s.width - 284) / 2, floor((s.height - h) / 2), 284, h);
  cairo_set_source_rgba(C, .04, .10, .29, .92); rounded(r, 12); cairo_fill(C);
  cairo_save(C); rounded(r, 12); cairo_clip(C); cairo_set_source_rgba(C, 1, 1, 1, .20); cairo_save(C); cairo_translate(C, s.width / 2, r.origin.y - 130); cairo_scale(C, 1, .62); cairo_arc(C, 0, 0, 262, 0, 2 * M_PI); cairo_restore(C); cairo_fill(C); cairo_restore(C);
  cairo_set_source_rgba(C, .92, .94, .98, .9); cairo_set_line_width(C, 2); rounded(CGRectInset(r, 1, 1), 11); cairo_stroke(C);
  double y = r.origin.y + 16; text(_title, b, [UIColor whiteColor], CGRectMake(r.origin.x + 12, y, 260, th), NSTextAlignmentCenter, 0, 0); y += th + 8; text(_message, f, [UIColor whiteColor], CGRectMake(r.origin.x + 12, y, 260, mh), NSTextAlignmentCenter, 0, 0); y += mh + 16;
  if (fh > 0) { [[UIColor whiteColor] set]; UIRectFill(CGRectMake(r.origin.x + 12, y - 4, 260, 31)); text(_field.text, [UIFont systemFontOfSize:17], [UIColor blackColor], CGRectMake(r.origin.x + 18, y - 4, 248, 31), NSTextAlignmentLeft, 1, .5); y += fh; }
  double n = (double)_titles.count, w = (262 - 8 * (n - 1)) / n;
  for (NSUInteger i = 0; i < _titles.count; i++) { CGRect q = CGRectMake(r.origin.x + 11 + (double)i * (w + 8), y, w, 43); cairo_set_source_rgba(C, .30, .36, .52, 1); rounded(q, 6); cairo_fill(C); cairo_save(C); rounded(q, 6); cairo_clip(C); cairo_set_source_rgba(C, 1, 1, 1, .22); cairo_rectangle(C, q.origin.x, q.origin.y, w, 21); cairo_fill(C); cairo_restore(C); cairo_set_source_rgba(C, .02, .05, .16, .9); cairo_set_line_width(C, 1); rounded(q, 6); cairo_stroke(C); text(_titles[i], b, [UIColor whiteColor], q, NSTextAlignmentCenter, 1, .5); }
}
@end

#pragma mark - controladores e sistema
@implementation UIViewController
- (id)init { if ((self = [super init])) _interfaceOrientation = UIInterfaceOrientationPortrait; return self; }
- (UIView *)view { if (!_view) { _view = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 320, 480)]; _view->_vc = self; [self viewDidLoad]; } return _view; }
- (void)setView:(UIView *)v { _view = v; v->_vc = self; }
- (void)viewDidLoad {} - (void)viewWillLayoutSubviews {} - (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)o {}
- (void)presentViewController:(UIViewController *)v animated:(BOOL)a completion:(void (^)(void))c { UIWindow *w = self.view.window; _presented = v; v->_presenter = self; v.interfaceOrientation = _interfaceOrientation; CGFloat t = v.wantsFullScreenLayout || gBarHidden ? 0 : 20; v.view.frame = CGRectMake(0, t, w.bounds.size.width, w.bounds.size.height - t); [w addSubview:v.view]; }
- (void)dismissViewControllerAnimated:(BOOL)a completion:(void (^)(void))c { UIViewController *p = _presenter ?: self; [p->_presented.view removeFromSuperview]; p->_presented = nil; }
@end
@implementation UIApplication
+ (UIApplication *)sharedApplication { if (!gApp) gApp = [self new]; return gApp; }
- (void)setStatusBarHidden:(BOOL)h withAnimation:(UIStatusBarAnimation)a { gBarHidden = h; } - (void)setStatusBarHidden:(BOOL)h { gBarHidden = h; } - (BOOL)statusBarHidden { return gBarHidden; } - (UIApplicationState)applicationState { return UIApplicationStateActive; }
@end
@implementation UIPasteboard + (UIPasteboard *)generalPasteboard { static UIPasteboard *p; if (!p) p = [self new]; return p; } @end
@implementation UIDevice + (UIDevice *)currentDevice { return [self new]; } - (NSString *)model { return @"iPhone"; } - (NSString *)systemVersion { return @"6.1.3"; } @end
@implementation AVAudioSession + (AVAudioSession *)sharedInstance { return [self new]; } - (BOOL)setCategory:(NSString *)c error:(NSError **)e { return YES; } - (BOOL)setActive:(BOOL)a error:(NSError **)e { return YES; } @end

#pragma mark - player
NSString *const MPMoviePlayerPlaybackDidFinishNotification = @"fim", *const MPMoviePlayerLoadStateDidChangeNotification = @"carga", *const MPMoviePlayerPlaybackDidFinishReasonUserInfoKey = @"motivo";
@interface Frame : UIView { @public cairo_surface_t *_img; } @end
@implementation Frame
- (void)dealloc { if (_img) cairo_surface_destroy(_img); }
- (void)drawRect:(CGRect)r {
  if (!_img) return;
  double w = cairo_image_surface_get_width(_img), h = cairo_image_surface_get_height(_img), k = MIN(r.size.width / w, r.size.height / h); cairo_save(C); cairo_translate(C, (r.size.width - w * k) / 2, (r.size.height - h * k) / 2); cairo_scale(C, k, k); cairo_set_source_surface(C, _img, 0, 0); cairo_pattern_set_filter(cairo_get_source(C), CAIRO_FILTER_BILINEAR); cairo_pattern_set_extend(cairo_get_source(C), CAIRO_EXTEND_PAD); cairo_rectangle(C, 0, 0, w, h); cairo_fill(C); cairo_restore(C);
}
@end
@implementation MPMoviePlayerController { NSURL *_url; NSDate *_since; BOOL _stopped; }
- (id)initWithContentURL:(NSURL *)u { if ((self = [super init])) { _url = u; _view = [[Frame alloc] initWithFrame:CGRectZero]; } return self; }
- (void)prepareToPlay { [NSThread detachNewThreadSelector:@selector(grab) toTarget:self withObject:nil]; }
- (void)grab { while (!_stopped) @autoreleasepool {                 // um quadro novo a cada volta
  char p[64]; snprintf(p, sizeof p, "/tmp/quadro_%p.png", (__bridge void *)self);
  int r = system([NSString stringWithFormat:@"env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY ffmpeg -v error -y -i '%@' -frames:v 1 %s", _url.absoluteString, p].UTF8String);
  cairo_surface_t *s = r ? NULL : cairo_image_surface_create_from_png(p); unlink(p); NSValue *v = [NSValue valueWithPointer:s]; [self performSelectorOnMainThread:@selector(got:) withObject:v waitUntilDone:NO];
} }
- (void)got:(NSValue *)v {
  cairo_surface_t *s = v.pointerValue; if (_stopped) return;
  if (!s) { [[NSNotificationCenter defaultCenter] postNotificationName:MPMoviePlayerPlaybackDidFinishNotification object:self userInfo:@{ MPMoviePlayerPlaybackDidFinishReasonUserInfoKey: @1 }]; return; }
  Frame *f = (Frame *)_view; if (f->_img) cairo_surface_destroy(f->_img);
  f->_img = s; if (_since) return;
  _since = [NSDate date]; [[NSNotificationCenter defaultCenter] postNotificationName:MPMoviePlayerLoadStateDidChangeNotification object:self];
}
- (void)play {} - (void)stop { _stopped = YES; } - (MPMovieLoadState)loadState { return _since ? MPMovieLoadStatePlayable : MPMovieLoadStateUnknown; } - (MPMoviePlaybackState)playbackState { return MPMoviePlaybackStatePlaying; }
- (NSTimeInterval)currentPlaybackTime { return _since ? -[_since timeIntervalSinceNow] : NAN; }
@end

#pragma mark - controle pelo programa de fotos
void ui_rotate(UIViewController *vc, UIInterfaceOrientation o) {
  UIInterfaceOrientation old = vc.interfaceOrientation; UIWindow *w = vc.view.window; BOOL l = UIInterfaceOrientationIsLandscape(o); w.frame = l ? CGRectMake(0, 0, 480, 320) : CGRectMake(0, 0, 320, 480);
  vc.interfaceOrientation = o; vc.view.frame = w.bounds; [w layoutIfNeeded]; [vc didRotateFromInterfaceOrientation:old]; [w layoutIfNeeded];
}
BOOL ui_press(UIView *root, NSString *title) {
  if (root.hidden) return NO;
  if ([root isKindOfClass:[UIToolbar class]]) for (UIBarButtonItem *i in ((UIToolbar *)root).items) if ([i.title isEqualToString:title] && i.enabled) { id t = i->target; ((void (*)(id, SEL))objc_msg_lookup(t, i->action))(t, i->action); return YES; }
  for (UIView *v in [root->_subs copy]) if (ui_press(v, title)) return YES;
  return NO;
}
void ui_choose(NSInteger i) {
  if (gSheet) { UIActionSheet *s = gSheet; gSheet = nil; [s->_delegate actionSheet:s didDismissWithButtonIndex:i]; }
  else if (gAlert) { UIAlertView *a = gAlert; gAlert = nil; [a->_delegate alertView:a didDismissWithButtonIndex:i]; }
}
static void statusBar(double w) {
  cairo_set_source_rgba(C, 0, 0, 0, .75); cairo_rectangle(C, 0, 0, w, 20); cairo_fill(C); UIColor *c = [UIColor colorWithWhite:.78 alpha:1]; text(@"12:00", [UIFont boldSystemFontOfSize:14], c, CGRectMake(0, 0, w, 20), NSTextAlignmentCenter, 1, .5); [c set];
  cairo_set_line_width(C, 2); for (int i = 0; i < 3; i++) { cairo_new_sub_path(C); if (i) { cairo_arc(C, 14, 15.5, 1 + 4 * i, -M_PI * .75, -M_PI * .25); cairo_stroke(C); } else { cairo_arc(C, 14, 14.5, 1.6, 0, 2 * M_PI); cairo_fill(C); } }
  cairo_set_line_width(C, 1); cairo_rectangle(C, w - 27.5, 5.5, 19, 9); cairo_stroke(C); cairo_rectangle(C, w - 26, 7, 14, 6); cairo_fill(C); cairo_rectangle(C, w - 8, 8, 1.5, 4); cairo_fill(C);
}
BOOL ui_snapshot(UIWindow *w, NSString *path) {
  [w layoutIfNeeded]; int before = gTruncated; CGSize s = w.bounds.size; cairo_surface_t *im = cairo_image_surface_create(CAIRO_FORMAT_RGB24, (int)s.width * 2, (int)s.height * 2);
  C = cairo_create(im); cairo_scale(C, 2, 2); [w paint]; if (!gBarHidden) statusBar(s.width); if (gSheet) [gSheet drawIn:s]; if (gAlert) [gAlert drawIn:s];
  cairo_destroy(C); C = NULL; BOOL ok = cairo_surface_write_to_png(im, path.UTF8String) == CAIRO_STATUS_SUCCESS; cairo_surface_destroy(im); printf("  %s%s\n", path.lastPathComponent.UTF8String, gTruncated > before ? "  (com avisos)" : ""); return ok;
}
