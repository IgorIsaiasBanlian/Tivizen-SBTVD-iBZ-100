#import "TVZLog.h"

static NSMutableString *gText; static FILE *gFile; static NSDateFormatter *gFormat;
static dispatch_queue_t queue(void) {
  static dispatch_queue_t q; static dispatch_once_t once;
  dispatch_once(&once, ^{
    q = dispatch_queue_create("tvz.log", DISPATCH_QUEUE_SERIAL);
    gText = [[NSMutableString alloc] init];
    gFormat = [[NSDateFormatter alloc] init];
    gFormat.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"]; gFormat.dateFormat = @"HH:mm:ss.SSS";
    NSString *p = TVZDocumentsPath(@"log.txt");
    rename(p.fileSystemRepresentation, TVZDocumentsPath(@"log_anterior.txt").fileSystemRepresentation);
    gFile = fopen(p.fileSystemRepresentation, "w");
  });
  return q;
}
NSString *TVZDocumentsPath(NSString *name) {
  NSString *d = [[NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) objectAtIndex:0] stringByAppendingPathComponent:@"Tivizen"];
  [[NSFileManager defaultManager] createDirectoryAtPath:d withIntermediateDirectories:YES attributes:nil error:NULL];
  return [d stringByAppendingPathComponent:name];
}
void TVZLogLine(NSString *line) {
  NSDate *now = [NSDate date]; NSString *copy = [line copy];
  dispatch_async(queue(), ^{
    NSString *s = [NSString stringWithFormat:@"%@ %@\n", [gFormat stringFromDate:now], copy];
    [gText appendString:s];
    if (gText.length > 200000) [gText deleteCharactersInRange:[gText rangeOfComposedCharacterSequencesForRange:NSMakeRange(0, 60000)]];
    if (gFile) { fputs(s.UTF8String, gFile); fflush(gFile); if (ftell(gFile) > 4000000) { fclose(gFile); gFile = NULL; } }
  });
}
void TVZLog(NSString *format, ...) {
  va_list a; va_start(a, format); NSString *s = [[NSString alloc] initWithFormat:format arguments:a]; va_end(a);
  TVZLogLine(s);
}
NSString *TVZLogText(void) { __block NSString *s; dispatch_sync(queue(), ^{ s = [gText copy]; }); return s; }
