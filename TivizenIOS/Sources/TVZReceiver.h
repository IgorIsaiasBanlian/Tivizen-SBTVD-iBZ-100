#import <Foundation/Foundation.h>

typedef enum { TVZPhaseIdle, TVZPhaseNoAccessory, TVZPhaseConnecting, TVZPhaseFirmware, TVZPhaseReady, TVZPhaseTuning, TVZPhaseLive, TVZPhaseFailed } TVZPhase;

@class TVZReceiver;
@protocol TVZReceiverDelegate <NSObject>             // tudo chega na thread principal
- (void)receiverPhaseChanged:(TVZReceiver *)r;
- (void)receiverSignalChanged:(TVZReceiver *)r;
- (void)receiverChannelsChanged:(TVZReceiver *)r;
- (void)receiverProgramChanged:(TVZReceiver *)r;
- (void)receiver:(TVZReceiver *)r streamReady:(NSURL *)url;
- (void)receiver:(TVZReceiver *)r tuneFailed:(int)channel;
- (void)receiver:(TVZReceiver *)r scanningChannel:(int)channel index:(int)i of:(int)n found:(int)found;   // canal 0 = fim
- (void)receiver:(TVZReceiver *)r discoveredProtocols:(NSArray *)protocols saved:(BOOL)saved;
@end

// Dongle + video. Todo o trabalho roda numa thread propria; os metodos podem ser chamados da principal.
@interface TVZReceiver : NSObject
@property (nonatomic, weak) id<TVZReceiverDelegate> delegate;
// Copias para a interface (so a thread principal le e escreve):
@property (nonatomic, readonly) TVZPhase phase;
@property (nonatomic, readonly) int channel, signalPercent, battery;
@property (nonatomic, readonly, copy) NSArray *channels;          // NSDictionary: ch, name, key
@property (nonatomic, readonly, copy) NSString *nowText, *nextText, *deviceInfo;
@property (nonatomic, readonly) BOOL demo, scanning, recording;

- (void)connect;
- (void)disconnect;
- (void)setDemoMode:(BOOL)on;
- (void)tune:(int)channel;
- (void)stopTV;
- (void)scanFrom:(int)first to:(int)last;
- (void)cancelScan;
- (void)removeChannelAtIndex:(NSUInteger)i;
- (void)setRecordingOn:(BOOL)on;
- (void)becameActive;                                              // volta do segundo plano
@end
