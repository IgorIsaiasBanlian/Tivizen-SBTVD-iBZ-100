#import <UIKit/UIKit.h>
extern NSString *const MPMoviePlayerPlaybackDidFinishNotification, *const MPMoviePlayerLoadStateDidChangeNotification, *const MPMoviePlayerPlaybackDidFinishReasonUserInfoKey;
typedef enum { MPMovieSourceTypeStreaming = 2 } MPMovieSourceType; typedef enum { MPMovieControlStyleNone } MPMovieControlStyle; typedef enum { MPMovieScalingModeAspectFit = 1 } MPMovieScalingMode;
typedef enum { MPMovieLoadStateUnknown, MPMovieLoadStatePlayable = 1 } MPMovieLoadState; typedef enum { MPMoviePlaybackStateStopped, MPMoviePlaybackStatePlaying, MPMoviePlaybackStatePaused } MPMoviePlaybackState;
// Le de verdade a transmissao HLS do app, com o ffmpeg, e mostra um quadro dela.
@interface MPMoviePlayerController : NSObject
- (id)initWithContentURL:(NSURL *)u;
@property (nonatomic, readonly) UIView *view; @property (nonatomic) MPMovieSourceType movieSourceType; @property (nonatomic) MPMovieControlStyle controlStyle; @property (nonatomic) MPMovieScalingMode scalingMode; @property (nonatomic) BOOL allowsAirPlay, shouldAutoplay;
@property (nonatomic, readonly) MPMovieLoadState loadState; @property (nonatomic, readonly) MPMoviePlaybackState playbackState; @property (nonatomic, readonly) NSTimeInterval currentPlaybackTime;
- (void)prepareToPlay; - (void)play; - (void)stop;
@end
