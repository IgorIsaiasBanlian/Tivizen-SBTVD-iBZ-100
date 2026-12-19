#import "TVZAppDelegate.h"
#import "TVZMainViewController.h"
@implementation TVZAppDelegate
@synthesize window = _window;
- (BOOL)application:(UIApplication *)app didFinishLaunchingWithOptions:(NSDictionary *)opts {
  self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
  self.window.rootViewController = [[TVZMainViewController alloc] init];
  [self.window makeKeyAndVisible];
  return YES;
}
@end
