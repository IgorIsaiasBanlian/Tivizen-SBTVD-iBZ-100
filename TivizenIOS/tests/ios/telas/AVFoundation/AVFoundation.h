#import <Foundation/Foundation.h>
static NSString *const AVAudioSessionCategoryPlayback = @"playback";
@interface AVAudioSession : NSObject + (AVAudioSession *)sharedInstance; - (BOOL)setCategory:(NSString *)c error:(NSError **)e; - (BOOL)setActive:(BOOL)a error:(NSError **)e; @end
