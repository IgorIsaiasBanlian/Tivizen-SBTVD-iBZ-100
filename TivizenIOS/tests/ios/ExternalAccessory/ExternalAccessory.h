#import <Foundation/Foundation.h>
extern NSString *const EAAccessoryDidConnectNotification, *const EAAccessoryDidDisconnectNotification, *const EAAccessoryKey;
@interface EAAccessory : NSObject
@property (nonatomic, copy) NSString *name, *manufacturer, *modelNumber; @property (nonatomic) NSUInteger connectionID; @property (nonatomic, copy) NSArray *protocolStrings;
@end
@interface EAAccessoryManager : NSObject
+ (EAAccessoryManager *)sharedAccessoryManager; - (void)registerForLocalNotifications;
@end
@interface EASession : NSObject
- (id)initWithAccessory:(EAAccessory *)a forProtocol:(NSString *)p;
@property (nonatomic, readonly, strong) NSInputStream *inputStream; @property (nonatomic, readonly, strong) NSOutputStream *outputStream;
@end
