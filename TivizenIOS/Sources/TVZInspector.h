#import <Foundation/Foundation.h>
#import <ExternalAccessory/ExternalAccessory.h>
// Descobre o que o iOS sabe sobre o dongle, inclusive a string do protocolo MFi,
// que nao existe em nenhum lugar publico e precisa estar no Info.plist do app.
@interface TVZInspector : NSObject
+ (NSArray *)accessories;                                   // visiveis + retidos pelo sistema
+ (NSArray *)protocolsOfAccessory:(EAAccessory *)accessory; // publicos + internos
+ (NSArray *)declaredProtocols;
+ (BOOL)declareProtocols:(NSArray *)protocols;              // grava no Info.plist; vale ao reabrir o app
+ (NSString *)report;                                       // relatorio completo em texto
@end
