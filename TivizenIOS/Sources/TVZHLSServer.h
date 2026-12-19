#import <Foundation/Foundation.h>
// Servidor HTTP minimo em 127.0.0.1 que serve os segmentos MPEG-TS como HLS ao-vivo.
// (iOS 4.3 nao toca MPEG-TS cru; HLS e o unico caminho nativo.)
@interface TVZHLSServer : NSObject
@property (nonatomic, readonly) int port;
@property (nonatomic, readonly) NSUInteger segmentCount;
- (BOOL)start;
- (NSURL *)playlistURL;
- (void)addSegment:(NSData *)data duration:(double)dur;
- (void)reset;
@end
