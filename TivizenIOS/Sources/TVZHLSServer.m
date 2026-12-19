#import "TVZHLSServer.h"
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>
#include <signal.h>

#define KEEP 6
#define LISTED 4

@interface TVZHLSServer () {
  int _listenFd; int _port;
  NSMutableArray *_segs;        // @{@"seq", @"data", @"dur"}
  int _nextSeq; NSLock *_lock;
}
@end

@implementation TVZHLSServer
@synthesize port = _port;

- (id)init {
  if ((self = [super init])) { _segs = [[NSMutableArray alloc] init]; _lock = [[NSLock alloc] init]; _listenFd = -1; signal(SIGPIPE, SIG_IGN); }
  return self;
}
- (NSUInteger)segmentCount { [_lock lock]; NSUInteger n = [_segs count]; [_lock unlock]; return n; }
- (NSURL *)playlistURL { return [NSURL URLWithString:[NSString stringWithFormat:@"http://127.0.0.1:%d/live.m3u8", _port]]; }

- (BOOL)start {
  if (_listenFd >= 0) return YES;
  int fd = socket(AF_INET, SOCK_STREAM, 0); if (fd < 0) return NO;
  int one = 1; setsockopt(fd, SOL_SOCKET, SO_REUSEADDR, &one, sizeof one);
  struct sockaddr_in a; memset(&a, 0, sizeof a); a.sin_len = sizeof a; a.sin_family = AF_INET;
  a.sin_addr.s_addr = htonl(INADDR_LOOPBACK); a.sin_port = 0;
  if (bind(fd, (struct sockaddr *)&a, sizeof a) < 0 || listen(fd, 8) < 0) { close(fd); return NO; }
  socklen_t l = sizeof a; getsockname(fd, (struct sockaddr *)&a, &l); _port = ntohs(a.sin_port);
  _listenFd = fd;
  [NSThread detachNewThreadSelector:@selector(acceptLoop) toTarget:self withObject:nil];
  return YES;
}
- (void)acceptLoop {
  while (1) {
    int c = accept(_listenFd, NULL, NULL); if (c < 0) continue;
    int one = 1; setsockopt(c, SOL_SOCKET, SO_NOSIGPIPE, &one, sizeof one);
    [NSThread detachNewThreadSelector:@selector(serve:) toTarget:self withObject:[NSNumber numberWithInt:c]];
  }
}
static void sendAll(int fd, const void *p, size_t n) {
  const char *b = (const char *)p;
  while (n > 0) { ssize_t w = send(fd, b, n, 0); if (w <= 0) return; b += w; n -= w; }
}
- (void)respond:(int)fd code:(int)code type:(NSString *)type body:(NSData *)body {
  NSString *h = [NSString stringWithFormat:@"HTTP/1.1 %d %@\r\nContent-Type: %@\r\nContent-Length: %lu\r\nCache-Control: no-cache\r\nConnection: close\r\n\r\n",
                 code, code == 200 ? @"OK" : @"Not Found", type, (unsigned long)[body length]];
  NSData *hd = [h dataUsingEncoding:NSASCIIStringEncoding];
  sendAll(fd, [hd bytes], [hd length]); if ([body length]) sendAll(fd, [body bytes], [body length]);
}
- (void)serve:(NSNumber *)num {
  @autoreleasepool {
    int fd = [num intValue]; char req[2048]; int n = 0;
    while (n < (int)sizeof req - 1) {
      ssize_t r = recv(fd, req + n, sizeof req - 1 - n, 0); if (r <= 0) break; n += r; req[n] = 0;
      if (strstr(req, "\r\n\r\n")) break;
    }
    req[n] = 0; NSString *path = nil;
    if (strncmp(req, "GET ", 4) == 0) { char *sp = strchr(req + 4, ' '); if (sp) { *sp = 0; path = [NSString stringWithUTF8String:req + 4]; } }
    if ([path isEqualToString:@"/live.m3u8"]) {
      NSString *pl = [self playlist];
      if (pl) [self respond:fd code:200 type:@"application/vnd.apple.mpegurl" body:[pl dataUsingEncoding:NSASCIIStringEncoding]];
      else [self respond:fd code:404 type:@"text/plain" body:nil];
    } else if ([path hasPrefix:@"/seg"] && [path hasSuffix:@".ts"]) {
      int seq = [[path substringWithRange:NSMakeRange(4, [path length] - 7)] intValue];
      NSData *d = [self dataForSeq:seq];
      if (d) [self respond:fd code:200 type:@"video/MP2T" body:d]; else [self respond:fd code:404 type:@"text/plain" body:nil];
    } else [self respond:fd code:404 type:@"text/plain" body:nil];
    close(fd);
  }
}
- (NSString *)playlist {
  [_lock lock];
  NSUInteger cnt = [_segs count];
  if (cnt < 2) { [_lock unlock]; return nil; }
  NSUInteger start = cnt > LISTED ? cnt - LISTED : 0; double maxd = 1;
  NSMutableString *body = [NSMutableString string];
  for (NSUInteger i = start; i < cnt; i++) {
    NSDictionary *s = [_segs objectAtIndex:i]; double d = [[s objectForKey:@"dur"] doubleValue]; if (d > maxd) maxd = d;
    [body appendFormat:@"#EXTINF:%.3f,\n/seg%d.ts\n", d, [[s objectForKey:@"seq"] intValue]];
  }
  int first = [[[_segs objectAtIndex:start] objectForKey:@"seq"] intValue];
  NSString *pl = [NSString stringWithFormat:@"#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-TARGETDURATION:%d\n#EXT-X-MEDIA-SEQUENCE:%d\n%@", (int)ceil(maxd) + 1, first, body];
  [_lock unlock]; return pl;
}
- (NSData *)dataForSeq:(int)seq {
  NSData *r = nil; [_lock lock];
  for (NSDictionary *s in _segs) if ([[s objectForKey:@"seq"] intValue] == seq) { r = [s objectForKey:@"data"]; break; }
  [_lock unlock]; return r;
}
- (void)addSegment:(NSData *)data duration:(double)dur {
  [_lock lock];
  [_segs addObject:[NSDictionary dictionaryWithObjectsAndKeys:[NSNumber numberWithInt:_nextSeq++], @"seq", data, @"data", [NSNumber numberWithDouble:dur], @"dur", nil]];
  while ([_segs count] > KEEP) [_segs removeObjectAtIndex:0];
  [_lock unlock];
}
- (void)reset { [_lock lock]; [_segs removeAllObjects]; [_lock unlock]; }
@end
