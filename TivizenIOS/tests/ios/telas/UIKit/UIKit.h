// UIKit minimo para executar a interface do app no Linux e desenha-la em PNG (ver uikit.m).
// Cobre so o que o app usa. O comportamento segue o do iOS 6; a aparencia dos controles e uma aproximacao.
#import <Foundation/Foundation.h>
#include <cairo.h>
#include <math.h>
static inline CGRect CGRectMake(CGFloat x, CGFloat y, CGFloat w, CGFloat h) { CGRect r = { { x, y }, { w, h } }; return r; }
static inline CGPoint CGPointMake(CGFloat x, CGFloat y) { CGPoint p = { x, y }; return p; }
static inline CGSize CGSizeMake(CGFloat w, CGFloat h) { CGSize s = { w, h }; return s; }
static inline CGFloat CGRectGetMidX(CGRect r) { return r.origin.x + r.size.width / 2; }
static inline CGFloat CGRectGetMidY(CGRect r) { return r.origin.y + r.size.height / 2; }
static inline CGRect CGRectInset(CGRect r, CGFloat x, CGFloat y) { return CGRectMake(r.origin.x + x, r.origin.y + y, r.size.width - 2 * x, r.size.height - 2 * y); }
#define CGRectZero CGRectMake(0, 0, 0, 0)
#define CGPointZero CGPointMake(0, 0)
typedef enum { UIInterfaceOrientationPortrait = 1, UIInterfaceOrientationPortraitUpsideDown, UIInterfaceOrientationLandscapeRight, UIInterfaceOrientationLandscapeLeft } UIInterfaceOrientation;
#define UIInterfaceOrientationIsLandscape(o) ((o) == UIInterfaceOrientationLandscapeLeft || (o) == UIInterfaceOrientationLandscapeRight)
#define UIInterfaceOrientationIsPortrait(o) (!UIInterfaceOrientationIsLandscape(o))
typedef NSUInteger UIInterfaceOrientationMask;
enum { UIInterfaceOrientationMaskAllButUpsideDown = 26 };
typedef enum { NSTextAlignmentLeft, NSTextAlignmentCenter, NSTextAlignmentRight } UITextAlign;
typedef enum { UIStatusBarAnimationNone, UIStatusBarAnimationFade } UIStatusBarAnimation;
typedef enum { UIApplicationStateActive } UIApplicationState;
typedef enum { UITableViewStylePlain } UITableViewStyle; typedef enum { UITableViewCellStyleSubtitle = 3 } UITableViewCellStyle;
typedef enum { UITableViewCellAccessoryNone, UITableViewCellAccessoryCheckmark = 3 } UITableViewCellAccessoryType;
typedef enum { UITableViewCellEditingStyleNone, UITableViewCellEditingStyleDelete } UITableViewCellEditingStyle;
typedef enum { UIActivityIndicatorViewStyleWhite } UIActivityIndicatorViewStyle; typedef enum { UIBarStyleDefault, UIBarStyleBlack } UIBarStyle;
typedef enum { UIBarButtonItemStyleBordered = 1 } UIBarButtonItemStyle; typedef enum { UIBarButtonSystemItemFlexibleSpace = 5 } UIBarButtonSystemItem;
typedef enum { UIAlertViewStyleDefault, UIAlertViewStylePlainTextInput = 2 } UIAlertViewStyle; typedef enum { UIKeyboardTypeNumberPad = 4 } UIKeyboardType;

@interface UIColor : NSObject { @public double r, g, b, a; }
+ (UIColor *)colorWithRed:(CGFloat)r green:(CGFloat)g blue:(CGFloat)b alpha:(CGFloat)a; + (UIColor *)colorWithWhite:(CGFloat)w alpha:(CGFloat)a;
+ (UIColor *)blackColor; + (UIColor *)whiteColor; + (UIColor *)grayColor; + (UIColor *)lightGrayColor; + (UIColor *)redColor; + (UIColor *)clearColor; - (void)set;
@end
@interface UIFont : NSObject { @public NSString *family; double size; BOOL bold; }
+ (UIFont *)systemFontOfSize:(CGFloat)s; + (UIFont *)boldSystemFontOfSize:(CGFloat)s; + (UIFont *)fontWithName:(NSString *)n size:(CGFloat)s;
@end
void UIRectFill(CGRect r);

@class UIWindow, UIViewController;
@interface UIResponder : NSObject @end
@interface UIView : UIResponder { @public NSMutableArray *_subs; __weak UIView *_super; __weak UIViewController *_vc; BOOL _needsLayout; NSMutableArray *_taps; }
- (id)initWithFrame:(CGRect)f;
@property (nonatomic) CGRect frame; @property (nonatomic, readonly) CGRect bounds; @property (nonatomic) CGPoint center;
@property (nonatomic, strong) UIColor *backgroundColor; @property (nonatomic) BOOL hidden, clipsToBounds, userInteractionEnabled, isAccessibilityElement; @property (nonatomic, copy) NSString *accessibilityLabel, *accessibilityValue; @property (nonatomic) NSInteger tag;
@property (nonatomic, readonly) UIWindow *window; @property (nonatomic, readonly) UIView *superview; @property (nonatomic, readonly) NSArray *subviews;
- (void)addSubview:(UIView *)v; - (void)insertSubview:(UIView *)v belowSubview:(UIView *)o; - (void)removeFromSuperview; - (void)addGestureRecognizer:(id)g;
- (void)setNeedsDisplay; - (void)setNeedsLayout; - (void)layoutIfNeeded; - (void)drawRect:(CGRect)r; - (CGPoint)convertPoint:(CGPoint)p toView:(UIView *)v;
+ (void)animateWithDuration:(NSTimeInterval)d animations:(void (^)(void))a;
@end
@interface UIWindow : UIView @property (nonatomic, strong) UIViewController *rootViewController; - (void)makeKeyAndVisible; @end
@interface UILabel : UIView @property (nonatomic, copy) NSString *text; @property (nonatomic, strong) UIColor *textColor; @property (nonatomic, strong) UIFont *font; @property (nonatomic) NSInteger numberOfLines; @property (nonatomic) UITextAlign textAlignment; @property (nonatomic) BOOL adjustsFontSizeToFitWidth; @property (nonatomic) CGFloat minimumScaleFactor; @end
@interface UITextView : UIView @property (nonatomic, copy) NSString *text; @property (nonatomic, strong) UIColor *textColor; @property (nonatomic, strong) UIFont *font; @property (nonatomic) BOOL editable; - (void)scrollRangeToVisible:(NSRange)r; @end
@interface UITextField : UIView @property (nonatomic, copy) NSString *text; @property (nonatomic) UIKeyboardType keyboardType; @end
@interface UIActivityIndicatorView : UIView @property (nonatomic) BOOL hidesWhenStopped; @property (nonatomic, readonly) BOOL isAnimating; - (id)initWithActivityIndicatorStyle:(UIActivityIndicatorViewStyle)s; - (void)startAnimating; - (void)stopAnimating; @end
@interface UITapGestureRecognizer : NSObject { @public __weak id target; SEL action; } - (id)initWithTarget:(id)t action:(SEL)a; @end
@interface UIBarButtonItem : NSObject { @public __weak id target; SEL action; BOOL flexible; CGRect rect; }
- (id)initWithTitle:(NSString *)t style:(UIBarButtonItemStyle)s target:(id)o action:(SEL)a; - (id)initWithBarButtonSystemItem:(UIBarButtonSystemItem)i target:(id)o action:(SEL)a;
@property (nonatomic, copy) NSString *title; @property (nonatomic) BOOL enabled;
@end
@interface UIToolbar : UIView @property (nonatomic) UIBarStyle barStyle; @property (nonatomic, copy) NSArray *items; - (CGFloat)contentWidth; @end
@interface NSIndexPath (UITable) @property (nonatomic, readonly) NSInteger row, section; @end
@interface UITableViewCell : UIView - (id)initWithStyle:(UITableViewCellStyle)s reuseIdentifier:(NSString *)i; @property (nonatomic, readonly) UILabel *textLabel, *detailTextLabel; @property (nonatomic) UITableViewCellAccessoryType accessoryType; @end
@class UITableView;
@protocol UITableViewDataSource <NSObject> - (NSInteger)tableView:(UITableView *)t numberOfRowsInSection:(NSInteger)s; - (UITableViewCell *)tableView:(UITableView *)t cellForRowAtIndexPath:(NSIndexPath *)i; @end
@protocol UITableViewDelegate <NSObject> @optional - (void)tableView:(UITableView *)t didSelectRowAtIndexPath:(NSIndexPath *)i; @end
@interface UITableView : UIView - (id)initWithFrame:(CGRect)f style:(UITableViewStyle)s; @property (nonatomic, weak) id<UITableViewDataSource> dataSource; @property (nonatomic, weak) id<UITableViewDelegate> delegate;
- (void)reloadData; - (UITableViewCell *)dequeueReusableCellWithIdentifier:(NSString *)i; - (void)deselectRowAtIndexPath:(NSIndexPath *)i animated:(BOOL)a; @end

@class UIActionSheet, UIAlertView;
@protocol UIActionSheetDelegate <NSObject> @optional - (void)actionSheet:(UIActionSheet *)s didDismissWithButtonIndex:(NSInteger)i; @end
@protocol UIAlertViewDelegate <NSObject> @optional - (void)alertView:(UIAlertView *)a didDismissWithButtonIndex:(NSInteger)i; @end
@interface UIActionSheet : UIView { @public NSMutableArray *_titles; __weak id _delegate; }
- (id)initWithTitle:(NSString *)t delegate:(id)d cancelButtonTitle:(NSString *)c destructiveButtonTitle:(NSString *)x otherButtonTitles:(NSString *)o, ... NS_REQUIRES_NIL_TERMINATION;
- (NSInteger)addButtonWithTitle:(NSString *)t; @property (nonatomic) NSInteger cancelButtonIndex; - (void)showFromBarButtonItem:(UIBarButtonItem *)i animated:(BOOL)a;
@end
@interface UIAlertView : UIView { @public NSString *_title, *_message; NSMutableArray *_titles; __weak id _delegate; UITextField *_field; }
- (id)initWithTitle:(NSString *)t message:(NSString *)m delegate:(id)d cancelButtonTitle:(NSString *)c otherButtonTitles:(NSString *)o, ... NS_REQUIRES_NIL_TERMINATION;
@property (nonatomic) NSInteger cancelButtonIndex; @property (nonatomic) UIAlertViewStyle alertViewStyle; - (UITextField *)textFieldAtIndex:(NSInteger)i; - (void)show;
@end

@interface UIViewController : UIResponder { @public UIView *_view; UIViewController *_presented; __weak UIViewController *_presenter; }
@property (nonatomic, strong) UIView *view; @property (nonatomic) BOOL wantsFullScreenLayout; @property (nonatomic) UIInterfaceOrientation interfaceOrientation;
- (void)viewDidLoad; - (void)viewWillLayoutSubviews; - (void)didRotateFromInterfaceOrientation:(UIInterfaceOrientation)o;
- (void)presentViewController:(UIViewController *)v animated:(BOOL)a completion:(void (^)(void))c; - (void)dismissViewControllerAnimated:(BOOL)a completion:(void (^)(void))c;
@end
@interface UIApplication : UIResponder + (UIApplication *)sharedApplication; @property (nonatomic) BOOL idleTimerDisabled, statusBarHidden; @property (nonatomic, readonly) UIApplicationState applicationState; - (void)setStatusBarHidden:(BOOL)h withAnimation:(UIStatusBarAnimation)a; @end
@interface UIPasteboard : NSObject + (UIPasteboard *)generalPasteboard; @property (nonatomic, copy) NSString *string; @end
@interface UIDevice : NSObject + (UIDevice *)currentDevice; - (NSString *)model; - (NSString *)systemVersion; @end

// ---- para o programa que fotografa as telas ----
extern UIActionSheet *gSheet; extern UIAlertView *gAlert; extern int gTruncated;
void ui_rotate(UIViewController *vc, UIInterfaceOrientation o);
BOOL ui_press(UIView *root, NSString *title);          // toca num botao de barra pelo titulo
void ui_choose(NSInteger index);                       // escolhe no menu ou no alerta aberto
BOOL ui_snapshot(UIWindow *w, NSString *path);         // desenha em 2x; acusa texto cortado e barra estourada em gTruncated
