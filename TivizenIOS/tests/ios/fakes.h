#import <ExternalAccessory/ExternalAccessory.h>
#include "sim_dongle.h"
extern sim_dongle *gSim; extern NSMutableData *gRx; extern int gOpen, gSessions; extern NSObject *gGuard; extern BOOL gRefuse; extern NSArray *gAccessories;
void simOut(void *c, const uint8_t *d, int n);
void fakes_start(void);
void plug(sim_kind k, NSData *clip, NSData *fw);   // encaixa um dongle simulado
void unplug(void);
