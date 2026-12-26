#import "TVZInspector.h"
#import "TVZLog.h"
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#include <asl.h>

@implementation TVZInspector

#pragma mark - leitura dos campos internos (so leitura, com checagem de tipo)
static id objectIvar(id obj, const char *name) {
  if (!obj) return nil;
  Ivar iv = class_getInstanceVariable([obj class], name);
  const char *t = iv ? ivar_getTypeEncoding(iv) : NULL;
  return t && t[0] == '@' && t[1] != '?' ? object_getIvar(obj, iv) : nil;
}
static NSString *scalarIvar(id obj, Ivar iv, const char *t) {
  const char *p = (const char *)(__bridge const void *)obj + ivar_getOffset(iv);
#define V(c, ty, f, cast) case c: { ty v; memcpy(&v, p, sizeof v); return [NSString stringWithFormat:f, (cast)v]; }
  switch (t[0]) {
    V('c', signed char, @"%d", int) V('B', unsigned char, @"%d", int) V('C', unsigned char, @"%d", int)
    V('s', short, @"%d", int) V('S', unsigned short, @"%d", int) V('i', int, @"%d", int) V('I', unsigned, @"%u", unsigned)
    V('l', long, @"%ld", long) V('L', unsigned long, @"%lu", unsigned long) V('q', long long, @"%lld", long long) V('Q', unsigned long long, @"%llu", unsigned long long)
    V('f', float, @"%g", double) V('d', double, @"%g", double)
    default: return nil;
  }
#undef V
}
static void dump(id obj, NSString *indent, int depth, NSMutableSet *seen, NSMutableString *out) {
  NSValue *key = [NSValue valueWithNonretainedObject:obj];
  if ([seen containsObject:key]) return;
  [seen addObject:key];
  for (Class c = [obj class]; c && c != [NSObject class]; c = class_getSuperclass(c)) {
    unsigned n = 0; Ivar *v = class_copyIvarList(c, &n);
    for (unsigned i = 0; i < n; i++) {
      const char *t = ivar_getTypeEncoding(v[i]), *nm = ivar_getName(v[i]);
      if (!t || !nm || strcasestr(nm, "delegate")) continue;      // delegates podem ser ponteiros ja invalidos
      if (t[0] == '@' && t[1] != '?') {
        id o = object_getIvar(obj, v[i]);
        if (!o) { [out appendFormat:@"%@%s = nil\n", indent, nm]; continue; }
        NSString *cls = NSStringFromClass([o class]);
        BOOL ours = [cls hasPrefix:@"EA"];
        BOOL plain = [o isKindOfClass:[NSString class]] || [o isKindOfClass:[NSNumber class]] || [o isKindOfClass:[NSArray class]] || [o isKindOfClass:[NSDictionary class]] || [o isKindOfClass:[NSData class]] || [o isKindOfClass:[NSSet class]];
        [out appendFormat:@"%@%s = %@\n", indent, nm, plain ? [o description] : [NSString stringWithFormat:@"<%@>", cls]];
        if (ours && depth > 0) dump(o, [indent stringByAppendingString:@"    "], depth - 1, seen, out);
      } else { NSString *s = scalarIvar(obj, v[i], t); if (s) [out appendFormat:@"%@%s = %@\n", indent, nm, s]; }
    }
    free(v);
  }
}

#pragma mark - acessorios e protocolos
+ (NSArray *)accessories {
  EAAccessoryManager *m = [EAAccessoryManager sharedAccessoryManager];
  NSMutableArray *a = [NSMutableArray arrayWithArray:m.connectedAccessories];
  for (NSString *n in @[@"_sequesteredAccessories", @"_connectedAccessories"]) {
    id v = objectIvar(m, n.UTF8String);
    if ([v isKindOfClass:[NSArray class]] || [v isKindOfClass:[NSSet class]])
      for (id x in [v copy]) if ([x isKindOfClass:[EAAccessory class]] && ![a containsObject:x]) [a addObject:x];
  }
  return a;
}
static void collect(id v, NSMutableArray *out) {
  if ([v isKindOfClass:[NSDictionary class]]) v = [v allKeys];
  if (![v isKindOfClass:[NSArray class]] && ![v isKindOfClass:[NSSet class]]) return;
  for (id s in v) if ([s isKindOfClass:[NSString class]] && [s length] && ![out containsObject:s]) [out addObject:s];
}
+ (NSArray *)protocolsOfAccessory:(EAAccessory *)acc {
  NSMutableArray *out = [NSMutableArray array];
  collect(acc.protocolStrings, out);
  id in = objectIvar(acc, "_internal");
  collect(objectIvar(in ? in : acc, "_protocols"), out);
  return out;
}
+ (NSArray *)declaredProtocols {
  NSArray *a = [[NSBundle mainBundle] objectForInfoDictionaryKey:@"UISupportedExternalAccessoryProtocols"];
  return [a isKindOfClass:[NSArray class]] ? a : @[];
}
+ (BOOL)declareProtocols:(NSArray *)list {
  NSString *path = [[NSBundle mainBundle] pathForResource:@"Info" ofType:@"plist"];
  NSMutableDictionary *d = [NSMutableDictionary dictionaryWithContentsOfFile:path];
  if (!d) return NO;
  NSMutableArray *a = [NSMutableArray arrayWithArray:d[@"UISupportedExternalAccessoryProtocols"] ?: @[]];
  BOOL changed = NO;
  for (NSString *p in list) if (![a containsObject:p]) { [a insertObject:p atIndex:0]; changed = YES; }
  if (!changed) return YES;
  d[@"UISupportedExternalAccessoryProtocols"] = a;
  NSError *e = nil; NSData *x = [NSPropertyListSerialization dataWithPropertyList:d format:NSPropertyListXMLFormat_v1_0 options:0 error:&e];
  // sem escrita atomica: em /Applications so o arquivo e do usuario mobile, nao a pasta
  BOOL ok = x && [x writeToFile:path options:0 error:&e];
  TVZLog(@"Registrar protocolo %@ no Info.plist: %@", [list componentsJoinedByString:@", "], ok ? @"ok" : e.localizedDescription);
  return ok;
}

#pragma mark - relatorio
static NSString *systemLog(void) {                            // o iapd e o servico do iOS que fala com acessorios
  NSMutableArray *lines = [NSMutableArray array];
  aslmsg q = asl_new(ASL_TYPE_QUERY);
  if (!q) return @"(indisponivel)";
  char since[32]; snprintf(since, sizeof since, "%ld", time(NULL) - 3600);
  asl_set_query(q, ASL_KEY_TIME, since, ASL_QUERY_OP_GREATER_EQUAL | ASL_QUERY_OP_NUMERIC);
  aslresponse r = asl_search(NULL, q); aslmsg m;
  while (r && (m = aslresponse_next(r))) {
    const char *s = asl_get(m, ASL_KEY_SENDER), *t = asl_get(m, ASL_KEY_MSG);
    if (!s || !t) continue;
    if (!strcmp(s, "iapd") || !strcmp(s, "accessoryd") || strcasestr(t, "accessor") || strcasestr(t, "iAP") || strcasestr(t, "externalacc"))
      [lines addObject:[NSString stringWithFormat:@"%s: %s", s, t]];
  }
  if (r) aslresponse_free(r);
  asl_free(q);
  if (lines.count > 150) [lines removeObjectsInRange:NSMakeRange(0, lines.count - 150)];
  return lines.count ? [lines componentsJoinedByString:@"\n"] : @"(nada sobre acessorios na ultima hora)";
}
+ (NSString *)report {
  NSMutableString *o = [NSMutableString string];
  UIDevice *dev = [UIDevice currentDevice]; NSArray *list = [self accessories];
  [o appendFormat:@"TIVIZEN - DIAGNOSTICO %@\n%@ iOS %@, app %@\n\n", [NSDate date], dev.model, dev.systemVersion, [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"]];
  [o appendFormat:@"ACESSORIOS: %lu\n", (unsigned long)list.count];
  for (EAAccessory *a in list) {
    [o appendFormat:@"\n* %@ | %@ | modelo %@ | serie %@ | fw %@ | hw %@ | conectado=%d\n", a.name, a.manufacturer, a.modelNumber, a.serialNumber, a.firmwareRevision, a.hardwareRevision, a.connected];
    NSArray *p = [self protocolsOfAccessory:a];
    [o appendFormat:@"  >>> PROTOCOLOS: %@\n", p.count ? [p componentsJoinedByString:@", "] : @"(nenhum informado pelo iOS)"];
    dump(a, @"    ", 2, [NSMutableSet set], o);
  }
  if (!list.count) [o appendString:@"O iOS nao mostra nenhum acessorio a este app. Encaixe o dongle, espere 5 s e atualize.\n"];
  [o appendString:@"\nGERENCIADOR\n"]; dump([EAAccessoryManager sharedAccessoryManager], @"    ", 0, [NSMutableSet set], o);
  [o appendFormat:@"\nPROTOCOLOS DECLARADOS NO APP\n    %@\n", [[self declaredProtocols] componentsJoinedByString:@"\n    "]];
  [o appendFormat:@"\nLOG DO SISTEMA (acessorios)\n%@\n", systemLog()];
  return o;
}
@end
