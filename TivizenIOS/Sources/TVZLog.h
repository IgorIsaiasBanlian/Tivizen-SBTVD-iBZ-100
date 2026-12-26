#import <Foundation/Foundation.h>
// Registro em memoria e em arquivo (Documents/Tivizen/log.txt). Pode ser usado de qualquer thread.
void TVZLog(NSString *format, ...) NS_FORMAT_FUNCTION(1, 2);
void TVZLogLine(NSString *line);
NSString *TVZLogText(void);
NSString *TVZDocumentsPath(NSString *name);   // caminho dentro de Documents/Tivizen (cria a pasta)
