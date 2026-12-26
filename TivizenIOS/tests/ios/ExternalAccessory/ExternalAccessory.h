#import <Foundation/Foundation.h>
extern NSString *const EAAccessoryDidConnectNotification, *const EAAccessoryDidDisconnectNotification, *const EAAccessoryKey;
@interface EAAccessoryInternal : NSObject { @public NSArray *_protocols; }
@end
@interface EAAccessory : NSObject { EAAccessoryInternal *_internal; }
@property (nonatomic, copy) NSString *name, *manufacturer, *modelNumber, *serialNumber, *firmwareRevision, *hardwareRevision; @property (nonatomic) NSUInteger connectionID; @property (nonatomic) BOOL connected; @property (nonatomic, copy) NSArray *protocolStrings;
@end
@interface EAAccessoryManager : NSObject
+ (EAAccessoryManager *)sharedAccessoryManager; - (void)registerForLocalNotifications; - (NSArray *)connectedAccessories;
@end
@interface EASession : NSObject
- (id)initWithAccessory:(EAAccessory *)a forProtocol:(NSString *)p;
@property (nonatomic, readonly, strong) NSInputStream *inputStream; @property (nonatomic, readonly, strong) NSOutputStream *outputStream;
@end
