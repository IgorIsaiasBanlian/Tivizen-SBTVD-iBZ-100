.class public Lcom/valups/usbhost/AndroidUsbSianoReceiver;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"

# interfaces
.implements Lcom/valups/transport/AbstractReceiver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;,
        Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;,
        Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;
    }
.end annotation


# static fields
.field public static final GET_CAS_SERIAL_NUMBER:I = 0x5e2

.field public static final GET_FIC_DATA:I = 0x9c4

.field public static final GET_FIC_DATA_SIZE:I = 0x9c5

.field public static final GET_FIRMWARE_VERSION:I = 0x1

.field public static final GET_HARDWARE_VERSION:I = 0x2

.field public static final GET_HAS_BATTERY:I = 0x4

.field public static final GET_HW_BER:I = 0xbba

.field public static final GET_HW_INBANDPOWER:I = 0xbb8

.field public static final GET_HW_SNR:I = 0xbb9

.field public static final GET_SIGNAL_STRENGTH:I = 0x3

.field public static final GET_TUNE_STRING:I = 0x0

.field public static GPIO_SELECT_VHF_UHF:I = 0x0

.field public static GPIO_SET_UHF:I = 0x0

.field public static GPIO_SET_VHF:I = 0x0

.field static final TAG:Ljava/lang/String; = "AndroidUsbSianoReceiver"

.field protected static presetPIDs:[I


# instance fields
.field public BER:I

.field public SNR:I

.field protected applicationContext:Landroid/content/Context;

.field protected bIsTryToSetFilter:Z

.field protected bIsTryToSetPID:Z

.field protected bandwidth:I

.field protected callbackHandler:Landroid/os/Handler;

.field protected cmmbSmdSerialNumber:Ljava/lang/String;

.field protected currentPidCount:I

.field private delayedCommandHandler:Landroid/os/Handler;

.field private delayedPidList:[I

.field private delayedSetPIDList:Ljava/lang/Runnable;

.field protected deviceDetached:Z

.field protected deviceName:Ljava/lang/String;

.field protected ensemble:I

.field protected fic:[B

.field protected filterAddSequence:I

.field protected filterList:[I

.field protected filterRemoveSequence:I

.field protected firmwareVersion:Ljava/lang/String;

.field private fos:Ljava/io/FileOutputStream;

.field protected frequency:I

.field protected hardwareVersion:Ljava/lang/String;

.field public inbandPower:I

.field protected interfaceLock:Z

.field protected isVHF:Z

.field protected javaBuffer:Ljava/nio/ByteBuffer;

.field private lastSentTime:J

.field protected listCommand:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/siano/CommandPacket;",
            ">;"
        }
    .end annotation
.end field

.field protected loopRun:Z

.field protected loopTerminated:Z

.field protected mainLoop:Ljava/lang/Runnable;

.field protected mapBuffer:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lcom/valups/protocol/siano/CommandPacket;",
            "Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field protected microcodeAddress:I

.field protected microcodeData:[B

.field protected microcodePacketSize:I

.field protected microcodeResId:I

.field protected microcodeSequence:I

.field protected nativeHandle:I

.field protected nativeMode:Z

.field protected outputBuffer:Ljava/io/OutputStream;

.field protected pidList:[I

.field protected pidRemoveSequence:I

.field protected pidSequence:I

.field protected productId:I

.field protected programNumber:I

.field protected serialNumber:Ljava/lang/String;

.field protected serviceInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;",
            ">;"
        }
    .end annotation
.end field

.field sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

.field protected standard:I

.field public status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

.field protected totalPidList:[I

.field protected tuneRetryCounter:I

.field protected tuneString:Ljava/lang/String;

.field protected usbConnected:Z

.field protected usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

.field protected usbOut:Lcom/valups/usbhost/UsbOutputStream;

.field protected usbReceiver:Lcom/valups/usbhost/UsbReceiver;

.field protected vendorId:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x2

    const/4 v1, 0x1

    .line 58
    sput v3, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    .line 59
    sput v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_VHF:I

    .line 60
    const/4 v0, 0x0

    sput v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_UHF:I

    .line 103
    const/16 v0, 0xb

    new-array v0, v0, [I

    .line 104
    aput v1, v0, v1

    aput v2, v0, v2

    const/4 v1, 0x3

    const/16 v2, 0x10

    aput v2, v0, v1

    const/4 v1, 0x4

    const/16 v2, 0x11

    aput v2, v0, v1

    const/4 v1, 0x5

    const/16 v2, 0x12

    aput v2, v0, v1

    const/4 v1, 0x6

    const/16 v2, 0x13

    aput v2, v0, v1

    const/4 v1, 0x7

    const/16 v2, 0x14

    aput v2, v0, v1

    const/16 v1, 0x16

    aput v1, v0, v3

    const/16 v1, 0x9

    const/16 v2, 0x1e

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x1f

    aput v2, v0, v1

    .line 103
    sput-object v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->presetPIDs:[I

    .line 105
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 197
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 97
    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    .line 98
    iput v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    .line 178
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    .line 179
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbConnected:Z

    .line 624
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedCommandHandler:Landroid/os/Handler;

    .line 627
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$1;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedSetPIDList:Ljava/lang/Runnable;

    .line 707
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    .line 1078
    iput-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    .line 1415
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fos:Ljava/io/FileOutputStream;

    .line 1875
    invoke-static {v1}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

    .line 1912
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->mapBuffer:Ljava/util/Map;

    .line 1933
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->mainLoop:Ljava/lang/Runnable;

    .line 198
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "created - AndroidUsbSiano"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->deviceDetached:Z

    .line 200
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isVHF:Z

    .line 201
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->interfaceLock:Z

    .line 202
    const-string v0, ""

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->cmmbSmdSerialNumber:Ljava/lang/String;

    .line 203
    return-void
.end method

.method static synthetic access$0(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)[I
    .locals 1

    .prologue
    .line 626
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedPidList:[I

    return-object v0
.end method


# virtual methods
.method protected addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 1
    .param p1, "packet"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1166
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected addNextPid()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 574
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    array-length v2, v2

    if-lt v1, v2, :cond_2

    .line 592
    :cond_0
    :goto_0
    return v0

    .line 583
    :cond_1
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    .line 584
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 580
    :cond_2
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isPresetPID(I)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isAlreadyAddedPID(I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 590
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adding addPid with "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createAddPidPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 592
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected addServiceHandle(II)V
    .locals 3
    .param p1, "serviceId"    # I
    .param p2, "serviceHandle"    # I

    .prologue
    .line 711
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v2

    .line 712
    :try_start_0
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    .line 713
    .local v0, "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    iput p1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceId:I

    .line 714
    iput p2, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceHandle:I

    .line 715
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 711
    monitor-exit v2

    .line 717
    return-void

    .line 711
    .end local v0    # "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public connect(Ljava/lang/String;)Z
    .locals 10
    .param p1, "connectStr"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x5

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 291
    const-string v4, "AndroidUsbSianoReceiver"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "connect with "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    iget-boolean v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->deviceDetached:Z

    if-eqz v4, :cond_0

    .line 294
    const-string v3, "AndroidUsbSianoReceiver"

    const-string v4, "Device is detached"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    :goto_0
    return v2

    .line 298
    :cond_0
    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v4, v4, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-eqz v4, :cond_1

    .line 300
    const-string v3, "AndroidUsbSianoReceiver"

    const-string v4, "connect method called, but already connected"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 304
    :cond_1
    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v4, v4, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v4, :cond_2

    .line 306
    const-string v3, "AndroidUsbSianoReceiver"

    const-string v4, "connect method called, but already trying to connect"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 310
    :cond_2
    new-instance v0, Lcom/valups/brengine/ParamList;

    invoke-direct {v0}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 311
    .local v0, "paramList":Lcom/valups/brengine/ParamList;
    invoke-virtual {v0, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 312
    const-string v4, "standard"

    invoke-virtual {v0, v4}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 313
    .local v1, "s":Ljava/lang/String;
    const-string v4, "oneseg"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 315
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    .line 316
    sput v3, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    .line 333
    :goto_1
    const-string v4, "microcodeResId"

    invoke-virtual {v0, v4}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 334
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 336
    :cond_3
    const-string v3, "AndroidUsbSianoReceiver"

    const-string v4, "microcodeResId is not specified in connection string."

    invoke-static {v3, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 318
    :cond_4
    const-string v4, "atsc-mh"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 320
    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    .line 321
    sput v8, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    goto :goto_1

    .line 323
    :cond_5
    const-string v4, "cmmb"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 325
    iput v9, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    .line 326
    sput v9, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    goto :goto_1

    .line 329
    :cond_6
    iput v7, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    .line 330
    sput v7, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    goto :goto_1

    .line 339
    :cond_7
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeResId:I

    .line 341
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbConnected:Z

    .line 342
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v3, v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    move v2, v3

    .line 344
    goto :goto_0
.end method

.method public connectReceiver()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 1880
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "connectReceiver"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1881
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0}, Lcom/valups/usbhost/UsbReceiver;->connect()Z

    move-result v0

    return v0
.end method

.method public disconnect()Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 349
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v2, v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-eqz v2, :cond_1

    .line 352
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v3, "Tune zero in disconnect"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneZero()V

    .line 356
    const/4 v0, 0x0

    .line 357
    .local v0, "count":I
    :cond_0
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 369
    :goto_0
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v2}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 371
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v4, v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 372
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v4, v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    .line 373
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v3, "usbReceiver disconnect"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v2}, Lcom/valups/usbhost/UsbReceiver;->disconnect()V

    .line 376
    .end local v0    # "count":I
    :cond_1
    const/4 v2, 0x1

    return v2

    .line 359
    .restart local v0    # "count":I
    :cond_2
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 360
    add-int/lit8 v0, v0, 0x1

    .line 365
    :goto_1
    const/16 v2, 0x64

    if-lt v0, v2, :cond_0

    goto :goto_0

    .line 361
    :catch_0
    move-exception v1

    .line 362
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 363
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v3, "Thread interrupted while tune zero processing in Disconnect"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method protected doServiceFilterList()Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    .line 784
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v2

    .line 786
    :try_start_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_0

    .line 788
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v0, "stop service "

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    iget v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    iget v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceHandle:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 789
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    iget v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceHandle:I

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createCmmbStopServicePacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 790
    monitor-exit v2

    move v0, v1

    .line 800
    :goto_0
    return v0

    .line 792
    :cond_0
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    array-length v3, v3

    if-ge v0, v3, :cond_1

    .line 794
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "start service "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    iget v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 795
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    aget v0, v0, v3

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createCmmbStartServicePacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 796
    monitor-exit v2

    move v0, v1

    goto :goto_0

    .line 784
    :cond_1
    monitor-exit v2

    .line 800
    const/4 v0, 0x0

    goto :goto_0

    .line 784
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public finalize(I)Z
    .locals 4
    .param p1, "dummy"    # I

    .prologue
    .line 272
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v1, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-eqz v1, :cond_0

    .line 273
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->disconnect()Z

    .line 275
    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->loopRun:Z

    .line 279
    :cond_1
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 284
    :goto_0
    iget-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->loopTerminated:Z

    if-eqz v1, :cond_1

    .line 286
    const/4 v1, 0x1

    return v1

    .line 280
    :catch_0
    move-exception v0

    .line 282
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public finalizeIO()V
    .locals 1

    .prologue
    .line 1901
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    if-eqz v0, :cond_0

    .line 1902
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    invoke-virtual {v0}, Lcom/valups/usbhost/BufferedUsbInputStream;->stopBuffering()V

    .line 1903
    :cond_0
    return-void
.end method

.method protected getCommandPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 1173
    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    .line 1174
    .local v2, "now":J
    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/siano/CommandPacket;

    .line 1175
    .local v0, "cmd":Lcom/valups/protocol/siano/CommandPacket;
    if-nez v0, :cond_0

    move-object v0, v1

    .line 1193
    .end local v0    # "cmd":Lcom/valups/protocol/siano/CommandPacket;
    :goto_0
    return-object v0

    .line 1178
    .restart local v0    # "cmd":Lcom/valups/protocol/siano/CommandPacket;
    :cond_0
    iget v4, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v5, 0x28d

    if-ne v4, v5, :cond_1

    .line 1180
    iget-wide v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->lastSentTime:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_1

    .line 1182
    iget-wide v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->lastSentTime:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x258

    cmp-long v4, v4, v6

    if-gez v4, :cond_1

    move-object v0, v1

    .line 1186
    goto :goto_0

    .line 1192
    :cond_1
    iput-wide v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->lastSentTime:J

    goto :goto_0
.end method

.method public getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z
    .locals 4
    .param p1, "val"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .prologue
    const/4 v3, 0x4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 848
    array-length v2, p2

    if-lt v2, v3, :cond_0

    .line 850
    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 851
    const v1, 0xff00

    and-int/2addr v1, p1

    shr-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    .line 852
    const/4 v1, 0x2

    const/high16 v2, 0xff0000

    and-int/2addr v2, p1

    shr-int/lit8 v2, v2, 0x10

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 853
    const/4 v1, 0x3

    const/high16 v2, -0x1000000

    and-int/2addr v2, p1

    shr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 854
    iput v3, p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    .line 858
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public getNewStatus()Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;
    .locals 1

    .prologue
    .line 175
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    return-object v0
.end method

.method public getParam(I[BLjava/lang/Object;)Z
    .locals 5
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Ljava/lang/Object;

    .prologue
    const/16 v1, 0x50

    const/16 v4, -0x46

    const/4 v2, 0x0

    .line 874
    sparse-switch p1, :sswitch_data_0

    move v1, v2

    .line 933
    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :goto_0
    return v1

    .line 877
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneString:Ljava/lang/String;

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 879
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_1
    const-string v1, "1.0.0"

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 881
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_2
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->cmmbSmdSerialNumber:Ljava/lang/String;

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 883
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_3
    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v2, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 885
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_4
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    if-nez v1, :cond_0

    move v1, v2

    .line 886
    goto :goto_0

    .line 888
    :cond_0
    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    array-length v1, v1

    iput v1, p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    .line 889
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    array-length v1, v1

    array-length v3, p2

    if-le v1, v3, :cond_1

    .line 891
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v3, "Too small buffer for FIC"

    invoke-static {v1, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    move v1, v2

    .line 892
    goto :goto_0

    .line 894
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    array-length v3, v3

    invoke-static {v1, v2, p2, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 895
    const/4 v1, 0x1

    goto :goto_0

    .line 897
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_5
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    if-nez v1, :cond_2

    .line 898
    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v2, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 899
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_2
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    array-length v1, v1

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 901
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_6
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 903
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_7
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 905
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_8
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 908
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_9
    const/4 v0, 0x0

    .line 909
    .local v0, "signalLevel":I
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    const/16 v3, 0xa

    if-le v2, v3, :cond_3

    .line 910
    const/4 v0, 0x0

    .line 924
    :goto_1
    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v0, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto/16 :goto_0

    .line 911
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_3
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    const/4 v3, 0x5

    if-le v2, v3, :cond_4

    .line 912
    const/16 v0, 0x14

    goto :goto_1

    .line 913
    :cond_4
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    if-lez v2, :cond_5

    .line 914
    const/16 v0, 0x3c

    goto :goto_1

    .line 916
    :cond_5
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    const/16 v3, 0x9

    if-le v2, v3, :cond_7

    .line 917
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    if-ge v2, v4, :cond_6

    move v0, v1

    :goto_2
    goto :goto_1

    :cond_6
    const/16 v0, 0x64

    goto :goto_2

    .line 918
    :cond_7
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    const/4 v3, 0x7

    if-lt v2, v3, :cond_9

    .line 919
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    if-ge v2, v4, :cond_8

    const/16 v0, 0x3c

    :goto_3
    goto :goto_1

    :cond_8
    move v0, v1

    goto :goto_3

    .line 921
    :cond_9
    const/16 v0, 0x28

    goto :goto_1

    .line 927
    .end local v0    # "signalLevel":I
    :sswitch_a
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->cmmbSmdSerialNumber:Ljava/lang/String;

    check-cast p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z

    move-result v1

    goto/16 :goto_0

    .line 874
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x3 -> :sswitch_9
        0x4 -> :sswitch_3
        0x5e2 -> :sswitch_a
        0x9c4 -> :sswitch_4
        0x9c5 -> :sswitch_5
        0xbb8 -> :sswitch_6
        0xbb9 -> :sswitch_7
        0xbba -> :sswitch_8
    .end sparse-switch
.end method

.method protected getServiceHandleById(I)I
    .locals 4
    .param p1, "serviceId"    # I

    .prologue
    .line 742
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v2

    .line 743
    :try_start_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 742
    monitor-exit v2

    .line 749
    const/4 v1, -0x1

    :goto_0
    return v1

    .line 743
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    .line 745
    .local v0, "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    iget v3, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceId:I

    if-ne v3, p1, :cond_0

    .line 746
    iget v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceHandle:I

    monitor-exit v2

    goto :goto_0

    .line 742
    .end local v0    # "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected getServiceIdByHandle(I)I
    .locals 4
    .param p1, "serviceHandle"    # I

    .prologue
    .line 754
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v2

    .line 755
    :try_start_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 754
    monitor-exit v2

    .line 761
    const/4 v1, -0x1

    :goto_0
    return v1

    .line 755
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    .line 757
    .local v0, "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    iget v3, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceHandle:I

    if-ne v3, p1, :cond_0

    .line 758
    iget v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceId:I

    monitor-exit v2

    goto :goto_0

    .line 754
    .end local v0    # "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getStatus(Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;)Z
    .locals 1
    .param p1, "status"    # Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    .prologue
    .line 937
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    .line 938
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToDisconnect:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 939
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    .line 940
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToReceive:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToReceive:Z

    .line 941
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    .line 942
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    .line 943
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    .line 944
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsInReceive:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsInReceive:Z

    .line 945
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->signalPowerLevel:B

    iput-byte v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->signalPowerLevel:B

    .line 946
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->batteryPowerLevel:B

    iput-byte v0, p1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->batteryPowerLevel:B

    .line 947
    const/4 v0, 0x1

    return v0
.end method

.method public getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;)Z
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    .prologue
    const/4 v1, 0x0

    .line 862
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 863
    .local v0, "stringBytes":[B
    array-length v2, p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    if-le v2, v3, :cond_0

    .line 865
    array-length v2, v0

    invoke-static {v0, v1, p2, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 866
    array-length v2, v0

    aput-byte v1, p2, v2

    .line 867
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    iput v1, p3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    .line 868
    const/4 v1, 0x1

    .line 870
    :cond_0
    return v1
.end method

.method protected in(ILjava/util/List;)Z
    .locals 2
    .param p1, "a"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 774
    .local p2, "b":Ljava/util/List;, "Ljava/util/List<Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;>;"
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 779
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 776
    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    iget v1, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceId:I

    if-ne p1, v1, :cond_1

    .line 777
    const/4 v1, 0x1

    goto :goto_1

    .line 774
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected in(I[I)Z
    .locals 2
    .param p1, "a"    # I
    .param p2, "b"    # [I

    .prologue
    .line 766
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    array-length v1, p2

    if-lt v0, v1, :cond_0

    .line 769
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 767
    :cond_0
    aget v1, p2, v0

    if-ne p1, v1, :cond_1

    .line 768
    const/4 v1, 0x1

    goto :goto_1

    .line 766
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public initialize(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "arg"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    const/16 v5, 0x187f

    const/4 v0, 0x0

    const/16 v4, 0x1268

    .line 209
    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    .line 210
    iput-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    .line 211
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->lastSentTime:J

    .line 213
    new-instance v2, Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x600

    invoke-direct {v2, v5, v3}, Lcom/valups/usbhost/UsbReceiver;-><init>(II)V

    iput-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    .line 214
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x201

    invoke-virtual {v2, v5, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 215
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x303

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 216
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x304

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 217
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x306

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 218
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x307

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 219
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x308

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 220
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x30a

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 221
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x300

    invoke-virtual {v2, v5, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 222
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x30b

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 223
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x302

    invoke-virtual {v2, v5, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 224
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x809

    invoke-virtual {v2, v4, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 226
    instance-of v2, p1, Landroid/content/Context;

    if-eqz v2, :cond_0

    .line 228
    check-cast p1, Landroid/content/Context;

    .end local p1    # "arg":Ljava/lang/Object;
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->applicationContext:Landroid/content/Context;

    .line 229
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->initialize(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 267
    :goto_0
    return v0

    .line 234
    .restart local p1    # "arg":Ljava/lang/Object;
    :cond_0
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "parameter of initialize is not a context"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 238
    .end local p1    # "arg":Ljava/lang/Object;
    :cond_1
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    new-instance v3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;

    invoke-direct {v3, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->setDeviceEvent(Lcom/valups/usbhost/DeviceEvent;)V

    .line 263
    iput-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->loopRun:Z

    .line 264
    iput-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->loopTerminated:Z

    .line 265
    new-instance v0, Ljava/lang/Thread;

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->mainLoop:Ljava/lang/Runnable;

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    move v0, v1

    .line 267
    goto :goto_0
.end method

.method public initializeIO()V
    .locals 2

    .prologue
    .line 1887
    new-instance v0, Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v0, v1}, Lcom/valups/usbhost/BufferedUsbInputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    .line 1888
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    invoke-virtual {v0}, Lcom/valups/usbhost/BufferedUsbInputStream;->startBuffering()V

    .line 1889
    new-instance v0, Lcom/valups/usbhost/UsbOutputStream;

    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v0, v1}, Lcom/valups/usbhost/UsbOutputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    .line 1890
    return-void
.end method

.method protected isAlreadyAddedPID(I)Z
    .locals 2
    .param p1, "pid"    # I

    .prologue
    .line 120
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v1, v1

    if-lt v0, v1, :cond_0

    .line 128
    const/4 v1, 0x0

    :goto_1
    return v1

    .line 122
    :cond_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    aget v1, v1, v0

    if-ne p1, v1, :cond_1

    .line 125
    const/4 v1, 0x1

    goto :goto_1

    .line 120
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method protected isPresetPID(I)Z
    .locals 5
    .param p1, "pid"    # I

    .prologue
    const/4 v1, 0x0

    .line 109
    sget-object v3, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->presetPIDs:[I

    array-length v4, v3

    move v2, v1

    :goto_0
    if-lt v2, v4, :cond_0

    .line 115
    :goto_1
    return v1

    .line 109
    :cond_0
    aget v0, v3, v2

    .line 111
    .local v0, "n":I
    if-ne p1, v0, :cond_1

    .line 112
    const/4 v1, 0x1

    goto :goto_1

    .line 109
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected isUseVHFSelector()Z
    .locals 6

    .prologue
    const/16 v5, 0x187f

    const/16 v4, 0x1268

    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 139
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->vendorId:I

    if-ne v2, v4, :cond_0

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->productId:I

    const/16 v3, 0x304

    if-ne v2, v3, :cond_0

    .line 141
    const/16 v2, 0x8

    sput v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    .line 142
    sput v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_VHF:I

    .line 143
    sput v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_UHF:I

    .line 144
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "Select VHF/UHF for GLAD\n"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    :goto_0
    return v0

    .line 147
    :cond_0
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->vendorId:I

    if-ne v2, v5, :cond_1

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->productId:I

    const/16 v3, 0x300

    if-eq v2, v3, :cond_3

    .line 148
    :cond_1
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->vendorId:I

    if-ne v2, v5, :cond_2

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->productId:I

    const/16 v3, 0x600

    if-eq v2, v3, :cond_3

    .line 149
    :cond_2
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->vendorId:I

    if-ne v2, v4, :cond_4

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->productId:I

    const/16 v3, 0x30b

    if-ne v2, v3, :cond_4

    .line 151
    :cond_3
    const/4 v2, 0x4

    sput v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    .line 152
    sput v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_VHF:I

    .line 153
    sput v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_UHF:I

    .line 154
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "Select VHF/UHF for ATSC-MH"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move v0, v1

    .line 157
    goto :goto_0
.end method

.method protected native ndkPushEvent(III)I
.end method

.method protected native ndkPushTSData([BII)I
.end method

.method protected native ndkSetBatteryLevel(I)V
.end method

.method protected native ndkSetEndOfStream(Z)V
.end method

.method protected native ndkSetSignalStrength(I)V
.end method

.method public newBoolean(Z)Ljava/lang/Boolean;
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 829
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public newInteger(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 837
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    invoke-direct {v0, p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;I)V

    return-object v0
.end method

.method protected onConnectCompleted()V
    .locals 10

    .prologue
    const-wide/16 v8, 0x1

    const/4 v2, 0x1

    const/4 v7, 0x0

    .line 952
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v7, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    .line 953
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    .line 955
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    if-eqz v0, :cond_0

    .line 957
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0}, Lcom/valups/usbhost/UsbReceiver;->getVendorId()I

    move-result v0

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->vendorId:I

    .line 958
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0}, Lcom/valups/usbhost/UsbReceiver;->getProductId()I

    move-result v0

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->productId:I

    .line 961
    :cond_0
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isUseVHFSelector()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 963
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "add GPIO config packet"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 964
    sget v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    invoke-static {v0, v2}, Lcom/valups/protocol/siano/CommandPacket;->createGpioConfigPacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 965
    sget v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createGpioGetLevelPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 968
    :cond_1
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 973
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;

    invoke-direct {v1, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    .line 984
    const-wide/16 v2, 0xa

    const-wide/16 v4, 0x5

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 973
    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 987
    :cond_2
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$5;

    invoke-direct {v1, p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$5;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V

    .line 994
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v2, v8

    move-wide v4, v8

    .line 987
    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 996
    const/16 v0, 0x3e8

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1, v7}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 997
    return-void
.end method

.method protected onReceiveAddIpFilter(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1688
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "receive AddIpFilter"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1689
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    if-eqz v0, :cond_0

    .line 1691
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    array-length v0, v0

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    if-le v0, v1, :cond_1

    .line 1692
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createAddIpFilterPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1699
    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 1695
    :cond_1
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onSetFilterCompleted()V

    .line 1696
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createGetIpFilterListPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveAddPid(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 5
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v0, 0x0

    .line 1354
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    array-length v2, v2

    if-lt v1, v2, :cond_0

    .line 1356
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "PID list changed, quit the add pid"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1376
    :goto_0
    return v0

    .line 1360
    :cond_0
    const-string v1, "AndroidUsbSianoReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "pid added "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    iget v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    aget v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1362
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v2, v2

    if-lt v1, v2, :cond_1

    .line 1364
    const-string v1, "AndroidUsbSianoReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PID cannot be added over "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1365
    iput-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    goto :goto_0

    .line 1369
    :cond_1
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    aget v2, v2, v3

    aput v2, v0, v1

    .line 1371
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    .line 1372
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addNextPid()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1374
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onSetPIDCompleted()V

    .line 1376
    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected onReceiveCmmbSmdSnResponse(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 12
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v11, 0x1

    .line 1845
    const-string v6, "AndroidUsbSianoReceiver"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " SMD SN RESPONSE length="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, p1, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1847
    iget v6, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    if-lt v6, v11, :cond_2

    .line 1849
    const-string v3, ""

    .line 1850
    .local v3, "s":Ljava/lang/String;
    new-instance v2, Lcom/valups/io/ByteReader;

    new-instance v6, Ljava/io/ByteArrayInputStream;

    iget-object v7, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v8, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v9, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-direct {v6, v7, v8, v9}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v2, v6}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1852
    .local v2, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v4

    .line 1853
    .local v4, "retCode":J
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-nez v6, :cond_1

    .line 1855
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget v6, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v6, v6, -0x4

    if-lt v1, v6, :cond_0

    .line 1865
    .end local v1    # "i":I
    .end local v4    # "retCode":J
    :goto_1
    iput-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->cmmbSmdSerialNumber:Ljava/lang/String;

    .line 1866
    const-string v6, "AndroidUsbSianoReceiver"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "SMD SN: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1871
    .end local v2    # "reader":Lcom/valups/io/ByteReader;
    .end local v3    # "s":Ljava/lang/String;
    :goto_2
    return v11

    .line 1856
    .restart local v1    # "i":I
    .restart local v2    # "reader":Lcom/valups/io/ByteReader;
    .restart local v3    # "s":Ljava/lang/String;
    .restart local v4    # "retCode":J
    :cond_0
    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "%02x"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->read()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1855
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1860
    .end local v1    # "i":I
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Error: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "0x%08x"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v3

    goto :goto_1

    .line 1862
    .end local v4    # "retCode":J
    :catch_0
    move-exception v0

    .line 1863
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 1869
    .end local v0    # "e":Ljava/io/IOException;
    .end local v2    # "reader":Lcom/valups/io/ByteReader;
    .end local v3    # "s":Ljava/lang/String;
    :cond_2
    const-string v6, "AndroidUsbSianoReceiver"

    const-string v7, "No SMD SN?"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2
.end method

.method protected onReceiveCmmbStartServiceResponse(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 14
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1781
    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object v3, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v12, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v13, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-direct {v1, v3, v12, v13}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 1782
    .local v1, "in":Ljava/io/ByteArrayInputStream;
    new-instance v2, Lcom/valups/io/ByteReader;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1784
    .local v2, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v4

    .line 1785
    .local v4, "retCode":J
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    .line 1786
    .local v6, "serviceHandle":J
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v10

    .line 1787
    .local v10, "serviceSubFrameIndex":J
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v8

    .line 1788
    .local v8, "serviceId":J
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Service Started ret="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ", handle="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ", subFrameIndex="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ", id="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v3, v12}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1790
    long-to-int v3, v8

    long-to-int v12, v6

    invoke-virtual {p0, v3, v12}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addServiceHandle(II)V

    .line 1792
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v3, v3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v3, :cond_0

    .line 1794
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneCompleted()V

    .line 1797
    :cond_0
    iget-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    if-eqz v3, :cond_1

    .line 1799
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    .line 1800
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->doServiceFilterList()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1802
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onSetFilterCompleted()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1808
    .end local v4    # "retCode":J
    .end local v6    # "serviceHandle":J
    .end local v8    # "serviceId":J
    .end local v10    # "serviceSubFrameIndex":J
    :cond_1
    :goto_0
    const/4 v3, 0x1

    return v3

    .line 1805
    :catch_0
    move-exception v0

    .line 1806
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method protected onReceiveCmmbStopServiceResponse(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 7
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v6, 0x1

    .line 1813
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CMMB StopServiceResponse with ret="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "0x%08x"

    new-array v3, v6, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {p1}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1815
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    if-eqz v0, :cond_2

    .line 1817
    :cond_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    .line 1818
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v1

    .line 1819
    :try_start_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 1821
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1818
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1825
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->doServiceFilterList()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1827
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    if-eqz v0, :cond_3

    .line 1828
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onSetFilterCompleted()V

    .line 1833
    :cond_2
    :goto_0
    return v6

    .line 1818
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 1829
    :cond_3
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    if-eqz v0, :cond_2

    .line 1830
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onStopCompleted()V

    goto :goto_0
.end method

.method protected onReceiveDabChannel(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1433
    iget-object v0, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v1, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    add-int/lit16 v1, v1, 0x1f8

    iget v2, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    add-int/lit16 v2, v2, -0x1f8

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushTSData([BII)I

    .line 1464
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveDataDownload(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 4
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1258
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodePacketSize:I

    mul-int v1, v2, v3

    .line 1259
    .local v1, "offset":I
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodePacketSize:I

    .line 1260
    .local v0, "length":I
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodePacketSize:I

    add-int/2addr v2, v1

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    array-length v3, v3

    if-le v2, v3, :cond_0

    .line 1261
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    array-length v2, v2

    sub-int v0, v2, v1

    .line 1263
    :cond_0
    if-ltz v0, :cond_1

    .line 1267
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeAddress:I

    add-int/2addr v2, v1

    .line 1268
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    .line 1266
    invoke-static {v2, v3, v1, v0}, Lcom/valups/protocol/siano/CommandPacket;->createDataDownloadPacket(I[BII)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1269
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    .line 1278
    :goto_0
    const/4 v2, 0x1

    return v2

    .line 1274
    :cond_1
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v3, "Data download completed"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1276
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeAddress:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    array-length v3, v3

    .line 1275
    invoke-static {v2, v3}, Lcom/valups/protocol/siano/CommandPacket;->createDataValidityPacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveDataMessage(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1490
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    if-eqz v0, :cond_0

    .line 1491
    iget-object v0, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v1, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v2, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushTSData([BII)I

    .line 1492
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveDataValidity(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1282
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "DataValidity OK"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1283
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeAddress:I

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createSWDownloadTriggerPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1284
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveFastInformationChannel(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 7
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1469
    iget-object v3, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v4, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    add-int/lit8 v4, v4, 0x4

    iget v5, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v6, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    add-int/2addr v5, v6

    invoke-static {v3, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    .line 1470
    .local v1, "newFIC":[B
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    if-nez v3, :cond_2

    .line 1472
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "FIC : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bytes"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1473
    .local v2, "s":Ljava/lang/String;
    array-length v4, v1

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v4, :cond_1

    .line 1475
    const-string v3, "AndroidUsbSianoReceiver"

    invoke-static {v3, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1476
    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    iput-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    .line 1478
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v3, v3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v3, :cond_0

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    if-gez v3, :cond_0

    .line 1480
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneCompleted()V

    .line 1485
    .end local v2    # "s":Ljava/lang/String;
    :cond_0
    :goto_1
    const/4 v3, 0x1

    return v3

    .line 1473
    .restart local v2    # "s":Ljava/lang/String;
    :cond_1
    aget-byte v0, v1, v3

    .line 1474
    .local v0, "b":B
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1473
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1483
    .end local v0    # "b":B
    .end local v2    # "s":Ljava/lang/String;
    :cond_2
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1484
    const-string v3, "AndroidUsbSianoReceiver"

    const-string v4, "FIC data changed"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method protected onReceiveGetStatistic(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 10
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1498
    new-instance v2, Ljava/io/ByteArrayInputStream;

    iget-object v6, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v7, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v8, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-direct {v2, v6, v7, v8}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 1499
    .local v2, "in":Ljava/io/ByteArrayInputStream;
    new-instance v4, Lcom/valups/io/ByteReader;

    invoke-direct {v4, v2}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1501
    .local v4, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    iget v6, p1, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v7, 0x268

    if-ne v6, v7, :cond_2

    .line 1503
    iget v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1

    .line 1505
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1506
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1507
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1508
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1509
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1510
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    .line 1511
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    const-wide/16 v8, 0xa

    div-long/2addr v6, v8

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    .line 1512
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1513
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    .line 1593
    :cond_0
    :goto_0
    const/4 v6, 0x1

    return v6

    .line 1517
    :cond_1
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1518
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1519
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1520
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1521
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1522
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    .line 1523
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    .line 1524
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1525
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1526
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1527
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1528
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1590
    :catch_0
    move-exception v0

    .line 1591
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 1531
    .end local v0    # "e":Ljava/io/IOException;
    :cond_2
    :try_start_1
    iget v6, p1, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v7, 0x28e

    if-ne v6, v7, :cond_0

    .line 1533
    iget v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v7, 0x5

    if-ne v6, v7, :cond_3

    .line 1535
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1537
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1538
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1540
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v3, v6

    .line 1541
    .local v3, "locked":I
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1542
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt16LE()J

    .line 1543
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt16LE()J

    .line 1545
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    const v7, 0x186a0

    div-int/2addr v6, v7

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    .line 1546
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v5, v6

    .line 1547
    .local v5, "rssi":I
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1548
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    .line 1549
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1550
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I

    .line 1552
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v1, v6

    .line 1553
    .local v1, "freq":I
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1555
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->read()I

    .line 1556
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->read()I

    .line 1557
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt16LE()J

    .line 1559
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    goto/16 :goto_0

    .line 1564
    .end local v1    # "freq":I
    .end local v3    # "locked":I
    .end local v5    # "rssi":I
    :cond_3
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1565
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1566
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1567
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1568
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1569
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1570
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->SNR:I

    .line 1571
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1572
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    .line 1573
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1574
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1575
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1576
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1577
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1578
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1579
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1580
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1581
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1582
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1583
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1584
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1585
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 1586
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->BER:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method protected onReceiveGetVersion(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 5
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v4, 0x1

    .line 1228
    new-instance v0, Ljava/lang/String;

    iget-object v1, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    const/16 v2, 0x16

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([BII)V

    .line 1229
    .local v0, "verMain":Ljava/lang/String;
    const-string v1, "AndroidUsbSianoReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "GET VERSION = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1231
    const-string v1, "Rio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    .line 1233
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createInitDevicePacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1253
    :goto_0
    return v4

    .line 1235
    :cond_0
    const-string v1, "Nov"

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    .line 1237
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createInitDevicePacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0

    .line 1239
    :cond_1
    const-string v1, "Mer"

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    .line 1241
    const/16 v1, 0x63

    iput v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    .line 1242
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createInitDevicePacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0

    .line 1244
    :cond_2
    const-string v1, "Ven"

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_3

    .line 1246
    invoke-static {v4}, Lcom/valups/protocol/siano/CommandPacket;->createInitDevicePacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0

    .line 1250
    :cond_3
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onConnectCompleted()V

    goto :goto_0
.end method

.method protected onReceiveGpioConfig(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1642
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "GPIO configured"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1643
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveGpioGetLevel(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 11
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v10, 0x1

    .line 1648
    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object v3, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v8, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v9, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-direct {v1, v3, v8, v9}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 1649
    .local v1, "in":Ljava/io/ByteArrayInputStream;
    new-instance v2, Lcom/valups/io/ByteReader;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1651
    .local v2, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v4

    .line 1652
    .local v4, "val1":J
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    .line 1653
    .local v6, "val2":J
    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-nez v3, :cond_0

    .line 1654
    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isVHF:Z

    .line 1657
    :goto_0
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "GPIO GET LEVEL "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1661
    .end local v4    # "val1":J
    .end local v6    # "val2":J
    :goto_1
    return v10

    .line 1656
    .restart local v4    # "val1":J
    .restart local v6    # "val2":J
    :cond_0
    const/4 v3, 0x1

    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isVHF:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1658
    .end local v4    # "val1":J
    .end local v6    # "val2":J
    :catch_0
    move-exception v0

    .line 1659
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method protected onReceiveGpioSetLevel(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1666
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "GPIO SET LEVEL"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1667
    sget v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createGpioGetLevelPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1669
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1671
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adding selectChannelCommand with "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1672
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-static {v0, v1}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1674
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveInitDevice(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 10
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v9, 0x1

    .line 1198
    const-string v5, "AndroidUsbSianoReceiver"

    const-string v6, "Receiving InitDevice"

    invoke-static {v5, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1199
    iget v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    if-le v5, v9, :cond_0

    .line 1201
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onConnectCompleted()V

    .line 1223
    :goto_0
    return v9

    .line 1206
    :cond_0
    iget-object v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    iget v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeResId:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v1

    .line 1207
    .local v1, "in":Ljava/io/InputStream;
    new-instance v3, Lcom/valups/io/ByteReader;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1209
    .local v3, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v4, v6

    .line 1210
    .local v4, "signature":I
    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v2, v6

    .line 1211
    .local v2, "length":I
    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    long-to-int v5, v6

    iput v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeAddress:I

    .line 1212
    new-array v5, v2, [B

    iput-object v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    .line 1213
    iget-object v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    invoke-virtual {v3, v5}, Lcom/valups/io/ByteReader;->read([B)I

    .line 1214
    const-string v5, "AndroidUsbSianoReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Read microcode header signature="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", length="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", address="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeAddress:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1219
    .end local v2    # "length":I
    .end local v4    # "signature":I
    :goto_1
    iput v9, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeSequence:I

    .line 1220
    const/16 v5, 0xf0

    iput v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodePacketSize:I

    .line 1221
    iget v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeAddress:I

    iget-object v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodeData:[B

    const/4 v7, 0x0

    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->microcodePacketSize:I

    invoke-static {v5, v6, v7, v8}, Lcom/valups/protocol/siano/CommandPacket;->createDataDownloadPacket(I[BII)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0

    .line 1215
    :catch_0
    move-exception v0

    .line 1216
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1217
    const-string v5, "AndroidUsbSianoReceiver"

    const-string v6, "Cannot read the MICROCODE from the resource"

    invoke-static {v5, v6}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method protected onReceiveNoSignal(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 4
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v3, 0x1

    .line 1620
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    if-nez v0, :cond_1

    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    if-nez v0, :cond_1

    .line 1637
    :cond_0
    :goto_0
    return v3

    .line 1623
    :cond_1
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "No Signal"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1624
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1626
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    .line 1627
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_2

    .line 1629
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Retry tuning.. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1630
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-static {v0, v1}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0

    .line 1634
    :cond_2
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneFailed()V

    goto :goto_0
.end method

.method protected onReceiveRFTune(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 12
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v11, 0x1

    .line 1298
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Tune sent (payload "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " bytes)"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1299
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v6, 0x5

    if-ne v3, v6, :cond_0

    .line 1301
    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object v3, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v6, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v7, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-direct {v1, v3, v6, v7}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 1302
    .local v1, "in":Ljava/io/ByteArrayInputStream;
    new-instance v2, Lcom/valups/io/ByteReader;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1303
    .local v2, "reader":Lcom/valups/io/ByteReader;
    const-wide/16 v4, -0x1

    .line 1305
    .local v4, "retCode":J
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteReader;->readInt32LE()J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v4

    .line 1309
    :goto_0
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Tune return "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "0x%08x"

    new-array v8, v11, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1311
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->removeAllServiceHandle()V

    .line 1313
    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-nez v3, :cond_2

    .line 1315
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->programNumber:I

    if-lez v3, :cond_1

    .line 1317
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Start service (CMMB) "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->programNumber:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1318
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->programNumber:I

    invoke-static {v3}, Lcom/valups/protocol/siano/CommandPacket;->createCmmbStartServicePacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1349
    .end local v1    # "in":Ljava/io/ByteArrayInputStream;
    .end local v2    # "reader":Lcom/valups/io/ByteReader;
    .end local v4    # "retCode":J
    :cond_0
    :goto_1
    return v11

    .line 1306
    .restart local v1    # "in":Ljava/io/ByteArrayInputStream;
    .restart local v2    # "reader":Lcom/valups/io/ByteReader;
    .restart local v4    # "retCode":J
    :catch_0
    move-exception v0

    .line 1307
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 1321
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneCompleted()V

    goto :goto_1

    .line 1325
    :cond_2
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    if-eqz v3, :cond_0

    .line 1328
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    if-lez v3, :cond_3

    .line 1330
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    .line 1331
    const-string v3, "AndroidUsbSianoReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Tune Retry "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1332
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    iget v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-static {v3, v6}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_1

    .line 1346
    :cond_3
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneFailed()V

    goto :goto_1
.end method

.method protected onReceiveRemoveAllIpFilter(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 4
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v3, 0x0

    .line 1710
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "receive RemoveAllIpFilter"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1711
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    if-eqz v0, :cond_2

    .line 1713
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    .line 1714
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    array-length v0, v0

    if-lez v0, :cond_1

    .line 1715
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createAddIpFilterPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1736
    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 1717
    :cond_1
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "filterList is empty in processing setFilterList"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1719
    :cond_2
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1722
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    if-ltz v0, :cond_3

    .line 1724
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startEnsemble: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1725
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    invoke-static {v3, v0}, Lcom/valups/protocol/siano/CommandPacket;->createStartEnsemblePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0

    .line 1729
    :cond_3
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "get FIC"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1730
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createFastInformationChannelPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveRemoveIpFilter(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1704
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "receive RemoveIpFilter??"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1705
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveRemovePid(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 5
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1381
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v3, "OnReceiveRemovePid"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1382
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v3, v3

    if-lt v2, v3, :cond_0

    .line 1384
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "PID sequence changed, quit remove pid"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1412
    :goto_0
    return v0

    .line 1387
    :cond_0
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    const/4 v4, -0x1

    aput v4, v2, v3

    .line 1389
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    .line 1390
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->removeNextPid()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1392
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v2, v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    if-eqz v2, :cond_2

    .line 1394
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onStopCompleted()V

    :cond_1
    move v0, v1

    .line 1412
    goto :goto_0

    .line 1396
    :cond_2
    iget-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    if-eqz v2, :cond_1

    .line 1398
    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    .line 1399
    :goto_1
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    aget v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isPresetPID(I)Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v2, v2

    if-lt v0, v2, :cond_4

    .line 1403
    :cond_3
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "currentPidCount is "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1405
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addNextPid()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1407
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onSetPIDCompleted()V

    move v0, v1

    .line 1408
    goto :goto_0

    .line 1401
    :cond_4
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    goto :goto_1
.end method

.method protected onReceiveSWDownloadTrigger(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1289
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "SWDownloadTrigger OK"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1292
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createInitDevicePacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1293
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveSetAllIpResponse(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1760
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "SetAllIp response OK"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1761
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1764
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    if-ltz v0, :cond_1

    .line 1766
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "startEnsemble: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1767
    const/4 v0, 0x0

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    invoke-static {v0, v1}, Lcom/valups/protocol/siano/CommandPacket;->createStartEnsemblePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1776
    :cond_0
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 1771
    :cond_1
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "get FIC"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1772
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createFastInformationChannelPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveSignalDetected(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1598
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "Signal detected"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1599
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_1

    .line 1601
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 1604
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "ATSC : remove all ip filter"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1605
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createRemoveAllIpFilterPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1615
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 1609
    :cond_0
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "Tune completed"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1610
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneCompleted()V

    goto :goto_0

    .line 1614
    :cond_1
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "Signal detected but not tryto tune"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected onReceiveSmartCardInitResponse(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1838
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "Smartcard Inited"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1840
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiveStartEnsemble(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1679
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "startEnsemble OK"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1680
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1681
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onTuneCompleted()V

    .line 1683
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected onReceiverGetIpFilterListResponse(Lcom/valups/protocol/siano/CommandPacket;)Z
    .locals 8
    .param p1, "recvPacket"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    const/4 v7, 0x4

    .line 1741
    new-array v0, v7, [B

    .line 1743
    .local v0, "b4":[B
    const-string v4, "AndroidUsbSianoReceiver"

    const-string v5, "GetIpFilterList"

    invoke-static {v4, v5}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1744
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v4, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    if-lt v2, v4, :cond_0

    .line 1755
    const/4 v4, 0x1

    return v4

    .line 1746
    :cond_0
    iget-object v4, p1, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v5, p1, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    add-int/2addr v5, v2

    const/4 v6, 0x0

    invoke-static {v4, v5, v0, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1747
    const/4 v3, 0x0

    .line 1749
    .local v3, "ip":Ljava/net/InetAddress;
    :try_start_0
    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v3

    .line 1753
    :goto_1
    const-string v4, "AndroidUsbSianoReceiver"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "IP : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1744
    add-int/lit8 v2, v2, 0x4

    goto :goto_0

    .line 1750
    :catch_0
    move-exception v1

    .line 1751
    .local v1, "e":Ljava/net/UnknownHostException;
    invoke-virtual {v1}, Ljava/net/UnknownHostException;->printStackTrace()V

    goto :goto_1
.end method

.method protected onSetFilterCompleted()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1047
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    .line 1048
    const/16 v0, 0x3eb

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 1049
    return-void
.end method

.method protected onSetPIDCompleted()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 1041
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    .line 1042
    const/16 v0, 0x3eb

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 1043
    return-void
.end method

.method protected onStopCompleted()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 1053
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    .line 1054
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToReceive:Z

    .line 1055
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    .line 1056
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsInReceive:Z

    .line 1057
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    .line 1058
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->resetIO()V

    .line 1060
    const/16 v0, 0x3e9

    invoke-virtual {p0, v0, v1, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 1062
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1064
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "Tune zero in stop"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1065
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneZero()V

    .line 1076
    :cond_0
    :goto_0
    return-void

    .line 1067
    :cond_1
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 1069
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "Tune zero in stop"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1070
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneZero()V

    goto :goto_0
.end method

.method protected onTuneCompleted()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1001
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    .line 1002
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v4, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    .line 1004
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 1006
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    .line 1007
    const/16 v1, 0x20

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    .line 1008
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 1021
    .end local v0    # "i":I
    :cond_0
    :goto_1
    const/16 v1, 0x3e9

    invoke-virtual {p0, v1, v4, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 1022
    return-void

    .line 1009
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    .line 1008
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1012
    .end local v0    # "i":I
    :cond_2
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_0

    .line 1014
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "adding AUTO_OUTPUT"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1015
    invoke-static {v4}, Lcom/valups/protocol/siano/CommandPacket;->createCmmbSetAutoOutputTs0Packet(Z)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 1017
    const-string v1, "AndroidUsbSianoReceiver"

    const-string v2, "adding control info"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1018
    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createCmmbStartControlInfoPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_1
.end method

.method protected onTuneFailed()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1026
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    .line 1027
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    .line 1028
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 1030
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    .line 1031
    const/16 v1, 0x20

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    .line 1032
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1

    .line 1036
    .end local v0    # "i":I
    :cond_0
    const/16 v1, 0x3e9

    const/16 v2, -0x25b

    invoke-virtual {p0, v1, v3, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 1037
    return-void

    .line 1033
    .restart local v0    # "i":I
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    .line 1032
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public pushEvent(III)I
    .locals 2
    .param p1, "eventCode"    # I
    .param p2, "param1"    # I
    .param p3, "param2"    # I

    .prologue
    .line 1130
    iget-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    if-eqz v1, :cond_0

    .line 1131
    invoke-virtual {p0, p1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ndkPushEvent(III)I

    move-result v1

    .line 1142
    :goto_0
    return v1

    .line 1134
    :cond_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->callbackHandler:Landroid/os/Handler;

    if-eqz v1, :cond_1

    .line 1136
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 1137
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->what:I

    .line 1138
    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 1139
    iput p3, v0, Landroid/os/Message;->arg2:I

    .line 1140
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->callbackHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 1142
    .end local v0    # "msg":Landroid/os/Message;
    :cond_1
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public pushTSData([BII)I
    .locals 2
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 1107
    iget-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    if-eqz v1, :cond_0

    .line 1109
    invoke-virtual {p0, p1, p2, p3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ndkPushTSData([BII)I

    move-result v1

    .line 1125
    :goto_0
    return v1

    .line 1113
    :cond_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_1

    .line 1114
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 1115
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->outputBuffer:Ljava/io/OutputStream;

    if-eqz v1, :cond_2

    .line 1118
    :try_start_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->outputBuffer:Ljava/io/OutputStream;

    invoke-virtual {v1, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1125
    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    .line 1119
    :catch_0
    move-exception v0

    .line 1120
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 1121
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public readCommandPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1917
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    invoke-virtual {v2}, Lcom/valups/usbhost/BufferedUsbInputStream;->getPacketBuffer()Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    move-result-object v0

    .line 1918
    .local v0, "bufPack":Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    if-nez v0, :cond_0

    .line 1919
    const/4 v1, 0x0

    .line 1923
    :goto_0
    return-object v1

    .line 1921
    :cond_0
    new-instance v1, Lcom/valups/protocol/siano/CommandPacket;

    iget-object v2, v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->buffer:[B

    iget v3, v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->length:I

    invoke-direct {v1, v2, v4, v3, v4}, Lcom/valups/protocol/siano/CommandPacket;-><init>([BIIZ)V

    .line 1922
    .local v1, "cmdPacket":Lcom/valups/protocol/siano/CommandPacket;
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->mapBuffer:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public releaseCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)V
    .locals 2
    .param p1, "packet"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 1929
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->mapBuffer:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    invoke-virtual {v1, v0}, Lcom/valups/usbhost/BufferedUsbInputStream;->recyclePacketBuffer(Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;)V

    .line 1930
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->mapBuffer:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1931
    return-void
.end method

.method protected removeAllServiceHandle()V
    .locals 2

    .prologue
    .line 735
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v1

    .line 736
    :try_start_0
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 735
    monitor-exit v1

    .line 738
    return-void

    .line 735
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected removeNextPid()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 597
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v2, v2

    if-lt v1, v2, :cond_1

    .line 620
    :cond_0
    :goto_0
    return v0

    .line 600
    :cond_1
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->currentPidCount:I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    if-le v1, v2, :cond_0

    .line 602
    :cond_2
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isPresetPID(I)Z

    move-result v1

    if-nez v1, :cond_3

    .line 611
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    aget v1, v1, v2

    if-ltz v1, :cond_0

    .line 614
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removing pid = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 615
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createRemovePidPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 616
    const/4 v0, 0x1

    goto :goto_0

    .line 604
    :cond_3
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    .line 605
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v2, v2

    if-lt v1, v2, :cond_2

    goto :goto_0
.end method

.method protected removeServiceHandle(I)V
    .locals 4
    .param p1, "serviceId"    # I

    .prologue
    .line 721
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    monitor-enter v2

    .line 722
    :try_start_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 721
    monitor-exit v2

    .line 731
    :goto_0
    return-void

    .line 722
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;

    .line 724
    .local v0, "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    iget v3, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->serviceId:I

    if-ne v3, p1, :cond_0

    .line 726
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->serviceInfoList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 727
    monitor-exit v2

    goto :goto_0

    .line 721
    .end local v0    # "info":Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
    :catchall_0
    move-exception v1

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public resetIO()V
    .locals 1

    .prologue
    .line 1895
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbIn:Lcom/valups/usbhost/BufferedUsbInputStream;

    invoke-virtual {v0}, Lcom/valups/usbhost/BufferedUsbInputStream;->clearBuffering()V

    .line 1896
    return-void
.end method

.method public setBatteryLevel(I)V
    .locals 1
    .param p1, "batteryLevel"    # I

    .prologue
    .line 1154
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    if-eqz v0, :cond_0

    .line 1155
    invoke-virtual {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ndkSetBatteryLevel(I)V

    .line 1156
    :cond_0
    return-void
.end method

.method public setEndOfStream(Z)V
    .locals 1
    .param p1, "flag"    # Z

    .prologue
    .line 1160
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    if-eqz v0, :cond_0

    .line 1161
    invoke-virtual {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ndkSetEndOfStream(Z)V

    .line 1162
    :cond_0
    return-void
.end method

.method public setFilterList([I)Z
    .locals 2
    .param p1, "filterList"    # [I

    .prologue
    .line 819
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 820
    invoke-virtual {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->setPIDListToReceive([I)Z

    move-result v0

    .line 825
    :goto_0
    return v0

    .line 821
    :cond_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 822
    invoke-virtual {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->setIpFilterList([I)Z

    move-result v0

    goto :goto_0

    .line 823
    :cond_1
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    .line 824
    invoke-virtual {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->setServiceFilterList([I)Z

    move-result v0

    goto :goto_0

    .line 825
    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public setIpFilterList([I)Z
    .locals 9
    .param p1, "ipList"    # [I

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 679
    const-string v2, "setIpFilterList "

    .line 680
    .local v2, "s":Ljava/lang/String;
    const/4 v3, 0x4

    new-array v0, v3, [B

    .line 681
    .local v0, "buf":[B
    array-length v6, p1

    move v3, v4

    :goto_0
    if-lt v3, v6, :cond_0

    .line 685
    const-string v3, "AndroidUsbSianoReceiver"

    invoke-static {v3, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v3, v3, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-nez v3, :cond_1

    .line 689
    const-string v3, "AndroidUsbSianoReceiver"

    const-string v5, "setFileList called, but not connected"

    invoke-static {v3, v5}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    move v3, v4

    .line 699
    :goto_1
    return v3

    .line 681
    :cond_0
    aget v1, p1, v3

    .line 682
    .local v1, "n":I
    invoke-static {v0, v4, v1}, Lcom/valups/util/ByteUtil;->BE32([BII)V

    .line 683
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-byte v8, v0, v4

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-byte v8, v0, v5

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x2

    aget-byte v8, v0, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x3

    aget-byte v8, v0, v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 681
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 693
    .end local v1    # "n":I
    :cond_1
    iput-boolean v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    .line 694
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    iput-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    .line 695
    iput v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    .line 697
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    iget v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    aget v3, v3, v4

    invoke-static {v3}, Lcom/valups/protocol/siano/CommandPacket;->createAddIpFilterPacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    move v3, v5

    .line 699
    goto :goto_1
.end method

.method public setNativeMode(ZLandroid/os/Handler;Ljava/io/OutputStream;)V
    .locals 1
    .param p1, "flag"    # Z
    .param p2, "callback"    # Landroid/os/Handler;
    .param p3, "output"    # Ljava/io/OutputStream;

    .prologue
    .line 1099
    iput-boolean p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    .line 1100
    iput-object p2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->callbackHandler:Landroid/os/Handler;

    .line 1101
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    .line 1102
    iput-object p3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->outputBuffer:Ljava/io/OutputStream;

    .line 1103
    return-void
.end method

.method public setNativeMode(ZLandroid/os/Handler;Ljava/nio/ByteBuffer;)V
    .locals 1
    .param p1, "flag"    # Z
    .param p2, "callback"    # Landroid/os/Handler;
    .param p3, "buffer"    # Ljava/nio/ByteBuffer;

    .prologue
    .line 1091
    iput-boolean p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    .line 1092
    iput-object p2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->callbackHandler:Landroid/os/Handler;

    .line 1093
    iput-object p3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    .line 1094
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->outputBuffer:Ljava/io/OutputStream;

    .line 1095
    return-void
.end method

.method public setPIDListToReceive([I)Z
    .locals 8
    .param p1, "pidList"    # [I

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 638
    iget-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    if-eqz v2, :cond_0

    .line 639
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v4, "setPIDList already under way please wait!"

    invoke-static {v2, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 640
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedPidList:[I

    .line 641
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedCommandHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedSetPIDList:Ljava/lang/Runnable;

    const-wide/16 v6, 0x1f4

    invoke-virtual {v2, v4, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move v2, v3

    .line 674
    :goto_0
    return v2

    .line 645
    :cond_0
    const-string v1, "setPIDListToReceive "

    .line 646
    .local v1, "s":Ljava/lang/String;
    array-length v5, p1

    move v2, v4

    :goto_1
    if-lt v2, v5, :cond_1

    .line 649
    const-string v2, "AndroidUsbSianoReceiver"

    invoke-static {v2, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 651
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v2, v2, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-eqz v2, :cond_2

    .line 653
    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    .line 654
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    iput-object v2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidList:[I

    .line 655
    iput v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidSequence:I

    .line 657
    iput v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    .line 658
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->removeNextPid()Z

    move-result v2

    if-nez v2, :cond_3

    .line 660
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addNextPid()Z

    move-result v2

    if-nez v2, :cond_3

    .line 662
    iput-boolean v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    .line 663
    const/16 v2, 0x3eb

    invoke-virtual {p0, v2, v3, v4}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    move v2, v3

    .line 664
    goto :goto_0

    .line 646
    :cond_1
    aget v0, p1, v2

    .line 647
    .local v0, "n":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 646
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 670
    .end local v0    # "n":I
    :cond_2
    const-string v2, "AndroidUsbSianoReceiver"

    const-string v3, "setPIDList called but not connected"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    move v2, v4

    .line 671
    goto :goto_0

    :cond_3
    move v2, v3

    .line 674
    goto :goto_0
.end method

.method public setParam(I[BLjava/lang/Boolean;)Z
    .locals 1
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "result"    # Ljava/lang/Boolean;

    .prologue
    .line 833
    const/4 v0, 0x0

    return v0
.end method

.method public setServiceFilterList([I)Z
    .locals 5
    .param p1, "serviceList"    # [I

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 805
    const-string v0, "AndroidUsbSianoReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set CMMB service filterList "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v2, p1, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 806
    iput-boolean v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetFilter:Z

    .line 807
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    .line 809
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    .line 810
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    .line 812
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->doServiceFilterList()Z

    .line 814
    return v4
.end method

.method public setSignalStrength(I)V
    .locals 1
    .param p1, "signalLevel"    # I

    .prologue
    .line 1148
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->nativeMode:Z

    if-eqz v0, :cond_0

    .line 1149
    invoke-virtual {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ndkSetSignalStrength(I)V

    .line 1150
    :cond_0
    return-void
.end method

.method public start()Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 513
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsInReceive:Z

    .line 515
    return v1
.end method

.method public stop()Z
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 528
    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    .line 529
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedCommandHandler:Landroid/os/Handler;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 531
    iget-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->deviceDetached:Z

    if-eqz v1, :cond_1

    .line 533
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsInReceive:Z

    .line 534
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    .line 569
    :cond_0
    :goto_0
    return v4

    .line 537
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v1, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    if-nez v1, :cond_0

    .line 540
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v1, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-eqz v1, :cond_0

    .line 542
    const/4 v0, 0x0

    .line 543
    .local v0, "stopPrepared":Z
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iput-boolean v4, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToStop:Z

    .line 544
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pidRemoveSequence:I

    .line 545
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 547
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->removeNextPid()Z

    move-result v1

    if-nez v1, :cond_2

    .line 548
    const/4 v0, 0x1

    .line 564
    :cond_2
    :goto_1
    if-eqz v0, :cond_0

    .line 566
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onStopCompleted()V

    goto :goto_0

    .line 550
    :cond_3
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_4

    .line 553
    iput-object v5, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterList:[I

    .line 555
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterAddSequence:I

    .line 556
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->filterRemoveSequence:I

    .line 558
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->doServiceFilterList()Z

    move-result v1

    if-nez v1, :cond_2

    .line 559
    const/4 v0, 0x1

    .line 560
    goto :goto_1

    .line 562
    :cond_4
    const/4 v0, 0x1

    goto :goto_1
.end method

.method public tune(Ljava/lang/String;)Z
    .locals 11
    .param p1, "tuneStr"    # Ljava/lang/String;

    .prologue
    .line 383
    if-nez p1, :cond_0

    .line 385
    const-string v8, "AndroidUsbSianoReceiver"

    const-string v9, "tuneStr is null"

    invoke-static {v8, v9}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    iget-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneString:Ljava/lang/String;

    .line 387
    if-nez p1, :cond_0

    .line 388
    const/4 v8, 0x0

    .line 508
    :goto_0
    return v8

    .line 392
    :cond_0
    const/4 v8, 0x0

    iput-boolean v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bIsTryToSetPID:Z

    .line 393
    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->delayedCommandHandler:Landroid/os/Handler;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 395
    new-instance v6, Lcom/valups/brengine/ParamList;

    invoke-direct {v6}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 396
    .local v6, "paramList":Lcom/valups/brengine/ParamList;
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "tune with "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    invoke-virtual {v6, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 398
    const-string v8, "frequency"

    invoke-virtual {v6, v8}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 400
    .local v4, "frequencyStr":Ljava/lang/String;
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 406
    const-string v8, "bandwidth"

    invoke-virtual {v6, v8}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 408
    .local v0, "bandwidthStr":Ljava/lang/String;
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_6

    .line 409
    const v8, 0x5b8d80

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    .line 418
    :goto_1
    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 423
    :goto_2
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_1

    .line 425
    const-string v8, "ensembleService"

    invoke-virtual {v6, v8}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 427
    .local v3, "ensembleStr":Ljava/lang/String;
    :try_start_2
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    .line 428
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    shr-int/lit8 v8, v8, 0x10

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    .line 429
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "ensemble="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 442
    .end local v3    # "ensembleStr":Ljava/lang/String;
    :cond_1
    :goto_3
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x5

    if-ne v8, v9, :cond_2

    .line 444
    const-string v8, "programNumber"

    invoke-virtual {v6, v8}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 446
    .local v7, "programNumberStr":Ljava/lang/String;
    :try_start_3
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->programNumber:I
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_4

    .line 452
    .end local v7    # "programNumberStr":Ljava/lang/String;
    :cond_2
    :goto_4
    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v8, v8, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    if-eqz v8, :cond_4

    .line 456
    const/4 v8, 0x3

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneRetryCounter:I

    .line 457
    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    const/4 v9, 0x1

    iput-boolean v9, v8, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToTune:Z

    .line 458
    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    const/4 v9, 0x0

    iput-boolean v9, v8, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    .line 460
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tuneString:Ljava/lang/String;

    .line 461
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->resetIO()V

    .line 462
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->fic:[B

    .line 464
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isUseVHFSelector()Z

    move-result v8

    if-eqz v8, :cond_d

    .line 466
    const-string v8, "AndroidUsbSianoReceiver"

    const-string v9, "GLAD VHF selector is working"

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    const v9, 0x11e1a300

    if-lt v8, v9, :cond_a

    .line 469
    iget-boolean v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isVHF:Z

    if-nez v8, :cond_3

    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_9

    .line 471
    :cond_3
    const-string v8, "AndroidUsbSianoReceiver"

    const-string v9, "Change VHF to UHF"

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    sget v8, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    sget v9, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_UHF:I

    invoke-static {v8, v9}, Lcom/valups/protocol/siano/CommandPacket;->createGpioSetLevelPacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 501
    :cond_4
    :goto_5
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_5

    .line 503
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_6
    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    array-length v8, v8

    if-lt v5, v8, :cond_e

    .line 508
    .end local v5    # "i":I
    :cond_5
    const/4 v8, 0x1

    goto/16 :goto_0

    .line 401
    .end local v0    # "bandwidthStr":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 402
    .local v1, "e":Ljava/lang/NumberFormatException;
    const-string v8, "AndroidUsbSianoReceiver"

    const-string v9, "frequency parameter is not a number"

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    const/4 v8, 0x0

    goto/16 :goto_0

    .line 410
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .restart local v0    # "bandwidthStr":Ljava/lang/String;
    :cond_6
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x2

    if-ne v8, v9, :cond_7

    .line 411
    const v8, 0x7a1200

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    goto/16 :goto_1

    .line 412
    :cond_7
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_8

    .line 413
    const v8, 0x5b8d80

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    goto/16 :goto_1

    .line 415
    :cond_8
    const v8, 0x7a1200

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    goto/16 :goto_1

    .line 419
    :catch_1
    move-exception v1

    .line 420
    .restart local v1    # "e":Ljava/lang/NumberFormatException;
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "bandwidth parameter is not a number, use "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 430
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .restart local v3    # "ensembleStr":Ljava/lang/String;
    :catch_2
    move-exception v1

    .line 431
    .restart local v1    # "e":Ljava/lang/NumberFormatException;
    const-string v8, "ensembleId"

    invoke-virtual {v6, v8}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 433
    :try_start_4
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    .line 434
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "ensemble="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_3

    .line 435
    :catch_3
    move-exception v2

    .line 436
    .local v2, "e2":Ljava/lang/NumberFormatException;
    const-string v8, "AndroidUsbSianoReceiver"

    const-string v9, "No ensemble in ATSC mode"

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    const/4 v8, -0x1

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->ensemble:I

    goto/16 :goto_3

    .line 447
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .end local v2    # "e2":Ljava/lang/NumberFormatException;
    .end local v3    # "ensembleStr":Ljava/lang/String;
    .restart local v7    # "programNumberStr":Ljava/lang/String;
    :catch_4
    move-exception v1

    .line 448
    .restart local v1    # "e":Ljava/lang/NumberFormatException;
    const/4 v8, 0x0

    iput v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->programNumber:I

    goto/16 :goto_4

    .line 476
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .end local v7    # "programNumberStr":Ljava/lang/String;
    :cond_9
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "adding selectChannelCommand with "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    iget v9, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-static {v8, v9}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_5

    .line 482
    :cond_a
    iget-boolean v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->isVHF:Z

    if-eqz v8, :cond_b

    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->standard:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_c

    .line 484
    :cond_b
    const-string v8, "AndroidUsbSianoReceiver"

    const-string v9, "Change UHF to VHF"

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    sget v8, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SELECT_VHF_UHF:I

    sget v9, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->GPIO_SET_VHF:I

    invoke-static {v8, v9}, Lcom/valups/protocol/siano/CommandPacket;->createGpioSetLevelPacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_5

    .line 489
    :cond_c
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "adding selectChannelCommand with "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    iget v9, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-static {v8, v9}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_5

    .line 496
    :cond_d
    const-string v8, "AndroidUsbSianoReceiver"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "adding selectChannelCommand with "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    iget v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    iget v9, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    invoke-static {v8, v9}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_5

    .line 504
    .restart local v5    # "i":I
    :cond_e
    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->totalPidList:[I

    const/4 v9, -0x1

    aput v9, v8, v5

    .line 503
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_6
.end method

.method public tuneZero()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 520
    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->frequency:I

    .line 521
    iput v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->bandwidth:I

    .line 522
    invoke-static {v0, v0}, Lcom/valups/protocol/siano/CommandPacket;->createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 523
    return-void
.end method

.method public writeOutput([B)V
    .locals 1
    .param p1, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1909
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, p1}, Lcom/valups/usbhost/UsbOutputStream;->write([B)V

    .line 1910
    return-void
.end method
