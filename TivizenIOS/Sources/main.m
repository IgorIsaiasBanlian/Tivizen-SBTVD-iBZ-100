#import <UIKit/UIKit.h>
#import "TVZLog.h"
#import "TVZMainViewController.h"

@interface TVZAppDelegate : UIResponder <UIApplicationDelegate>
@property (nonatomic, strong) UIWindow *window;
@end
@implementation TVZAppDelegate
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)o {
  TVZLog(@"Tivizen %@ em iOS %@", [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"], [UIDevice currentDevice].systemVersion);
  self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
  self.window.rootViewController = [[TVZMainViewController alloc] init];
  [self.window makeKeyAndVisible]; return YES;
}
- (void)applicationDidBecomeActive:(UIApplication *)a { [(TVZMainViewController *)self.window.rootViewController appBecameActive]; }
@end

static void crashed(NSException *e) {
  NSString *s = [NSString stringWithFormat:@"%@\n%@\n%@\n", e.name, e.reason, [e.callStackSymbols componentsJoinedByString:@"\n"]];
  [s writeToFile:TVZDocumentsPath(@"falha.txt") atomically:YES encoding:NSUTF8StringEncoding error:NULL];
}
int main(int argc, char *argv[]) {
  @autoreleasepool { NSSetUncaughtExceptionHandler(crashed); return UIApplicationMain(argc, argv, nil, NSStringFromClass([TVZAppDelegate class])); }
}
