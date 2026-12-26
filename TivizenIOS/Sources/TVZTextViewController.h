#import <UIKit/UIKit.h>
// Tela de texto (log, diagnostico) com Copiar, Atualizar e Fechar.
@interface TVZTextViewController : UIViewController
- (id)initWithTitle:(NSString *)title text:(NSString *(^)(void))provider;
@end
