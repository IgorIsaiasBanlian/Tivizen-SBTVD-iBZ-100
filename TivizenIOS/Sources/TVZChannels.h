#import <Foundation/Foundation.h>
// Canais UHF do SBTVD (ISDB-Tb): 14..69, 6 MHz, centro = 473,142857 MHz + 6 MHz * (canal-14)
@interface TVZChannels : NSObject
+ (uint32_t)frequencyHzForChannel:(int)ch;
+ (NSArray *)allChannelNumbers;
+ (NSArray *)savedChannels;               // NSArray de NSDictionary {ch, name}
+ (void)saveChannels:(NSArray *)list;
@end
