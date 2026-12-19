#import <Foundation/Foundation.h>
#import "TVZHLSServer.h"

typedef enum { TVZStateIdle, TVZStateNoAccessory, TVZStateProbing, TVZStateFirmware, TVZStateReady, TVZStateTuning, TVZStateStreaming } TVZState;

@class TVZDongle;
@protocol TVZDongleDelegate <NSObject>
- (void)dongle:(TVZDongle *)d log:(NSString *)line;
- (void)dongleStateChanged:(TVZDongle *)d;
- (void)dongle:(TVZDongle *)d scanFoundChannel:(int)ch;
- (void)dongle:(TVZDongle *)d scanProgress:(int)ch;      // ch atual; 0 = terminou
@end

// Fala com o dongle iBZ-100 via ExternalAccessory (conector de 30 pinos / MFi) usando o
// protocolo host do Siano SMS2130 (mesmo do app Android).
@interface TVZDongle : NSObject
@property (nonatomic, assign) id<TVZDongleDelegate> delegate;
@property (nonatomic, readonly) TVZState state;
@property (nonatomic, readonly) TVZHLSServer *server;
- (NSString *)stateText;
- (void)connect;
- (void)disconnect;
- (void)tuneChannel:(int)ch;
- (void)startScan;
- (void)stopScan;
@end
