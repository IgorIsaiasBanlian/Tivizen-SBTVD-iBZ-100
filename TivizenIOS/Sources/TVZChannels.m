#import "TVZChannels.h"
@implementation TVZChannels
+ (uint32_t)frequencyHzForChannel:(int)ch { return 473142857u + (uint32_t)(ch - 14) * 6000000u; }
+ (NSArray *)allChannelNumbers {
  NSMutableArray *a = [NSMutableArray array];
  for (int c = 14; c <= 69; c++) [a addObject:[NSNumber numberWithInt:c]];
  return a;
}
+ (NSArray *)savedChannels {
  NSArray *a = [[NSUserDefaults standardUserDefaults] arrayForKey:@"TVZChannels"];
  return a ? a : [NSArray array];
}
+ (void)saveChannels:(NSArray *)list {
  [[NSUserDefaults standardUserDefaults] setObject:list forKey:@"TVZChannels"];
  [[NSUserDefaults standardUserDefaults] synchronize];
}
@end
