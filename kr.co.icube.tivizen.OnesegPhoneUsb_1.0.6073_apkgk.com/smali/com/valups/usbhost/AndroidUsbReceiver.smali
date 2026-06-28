.class public Lcom/valups/usbhost/AndroidUsbReceiver;
.super Ljava/lang/Object;
.source "AndroidUsbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;,
        Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;
    }
.end annotation


# static fields
.field public static final GET_BATTERY_IS_CHARGING:I = 0x6

.field public static final GET_BATTERY_LEVEL:I = 0x5

.field public static final GET_BATTERY_USE_EXTERNAL:I = 0x7

.field public static final GET_FIRMWARE_VERSION:I = 0x1

.field public static final GET_HARDWARE_VERSION:I = 0x2

.field public static final GET_HAS_BATTERY:I = 0x4

.field public static final GET_HW_BATTERY_LEVEL:I = 0xbbb

.field public static final GET_HW_BER:I = 0xbba

.field public static final GET_HW_INBANDPOWER:I = 0xbb8

.field public static final GET_HW_SNR:I = 0xbb9

.field public static final GET_SIGNAL_STRENGTH:I = 0x3

.field public static final GET_TUNE_STRING:I = 0x0

.field public static final SET_BATTERY_USE_EXTERNAL:I = 0x8

.field static final TAG:Ljava/lang/String; = "AndroidUsbReceiver"

.field protected static presetPIDs:[I

.field protected static standard:I


# instance fields
.field protected applicationContext:Landroid/content/Context;

.field protected avPort:I

.field protected bandwidth:I

.field protected commandPort:I

.field protected currentPidCount:I

.field protected deviceConnected:Z

.field private deviceDetached:Z

.field protected deviceName:Ljava/lang/String;

.field protected firmwareData:[B

.field protected firmwareSequence:I

.field protected firmwareVersion:Ljava/lang/String;

.field protected frequency:I

.field protected hardwareVersion:Ljava/lang/String;

.field protected heartBeatPort:I

.field protected listCommand:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/udp/CommandPacket;",
            ">;"
        }
    .end annotation
.end field

.field protected loopRun:Z

.field protected mainLoop:Ljava/lang/Runnable;

.field protected microcodeData:[B

.field protected microcodePacketSize:I

.field protected microcodeResId:I

.field protected microcodeSequence:I

.field protected nativeHandle:I

.field protected pidList:[I

.field protected pidSequence:I

.field protected productId:I

.field protected reader:Lcom/valups/io/UDPReader;

.field protected serialNumber:Ljava/lang/String;

.field protected signalBER:I

.field protected signalInbandPower:I

.field protected signalSNR:I

.field public status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

.field protected summonReceived:Z

.field protected totalPidList:[I

.field protected tuneRetryCount:I

.field protected tuneString:Ljava/lang/String;

.field protected usbReceiver:Lcom/valups/usbhost/UsbReceiver;

.field protected vendorId:I

.field protected writer:Lcom/valups/io/UDPWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x2

    .line 49
    sput v1, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    .line 92
    const/16 v0, 0xb

    new-array v0, v0, [I

    .line 93
    aput v2, v0, v2

    aput v1, v0, v1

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

    const/16 v1, 0x8

    const/16 v2, 0x16

    aput v2, v0, v1

    const/16 v1, 0x9

    const/16 v2, 0x1e

    aput v2, v0, v1

    const/16 v1, 0xa

    const/16 v2, 0x1f

    aput v2, v0, v1

    .line 92
    sput-object v0, Lcom/valups/usbhost/AndroidUsbReceiver;->presetPIDs:[I

    .line 94
    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .prologue
    const/16 v3, 0x244c

    const/4 v2, -0x1

    const/4 v1, 0x0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 88
    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->totalPidList:[I

    .line 89
    iput v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->currentPidCount:I

    .line 134
    new-instance v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;-><init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    .line 135
    iput-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceConnected:Z

    .line 137
    iput-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceDetached:Z

    .line 800
    new-instance v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbReceiver$1;-><init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->mainLoop:Ljava/lang/Runnable;

    .line 140
    iput v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->nativeHandle:I

    .line 143
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->heartBeatPort:I

    .line 144
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->avPort:I

    .line 145
    iput v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->commandPort:I

    .line 146
    iput-boolean v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->summonReceived:Z

    .line 148
    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalInbandPower:I

    .line 149
    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalBER:I

    .line 150
    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    .line 151
    return-void
.end method

.method static synthetic access$0(Lcom/valups/usbhost/AndroidUsbReceiver;Z)V
    .locals 0

    .prologue
    .line 137
    iput-boolean p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceDetached:Z

    return-void
.end method


# virtual methods
.method protected addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 1
    .param p1, "packet"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    .line 537
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method protected closeDevice()Z
    .locals 1

    .prologue
    .line 174
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0}, Lcom/valups/usbhost/UsbReceiver;->disconnect()V

    .line 175
    const/4 v0, 0x1

    return v0
.end method

.method public connect(Ljava/lang/String;)Z
    .locals 8
    .param p1, "connectStr"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 239
    const-string v4, "AndroidUsbReceiver"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "connect with "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v4, v4, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v4, :cond_1

    .line 242
    const-string v3, "AndroidUsbReceiver"

    const-string v4, "connect method called, but already connected"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_0
    :goto_0
    return v2

    .line 246
    :cond_1
    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v4, v4, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v4, :cond_2

    .line 248
    const-string v3, "AndroidUsbReceiver"

    const-string v4, "connect method called, but already trying to connect"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 252
    :cond_2
    new-instance v0, Lcom/valups/brengine/ParamList;

    invoke-direct {v0}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 253
    .local v0, "paramList":Lcom/valups/brengine/ParamList;
    invoke-virtual {v0, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 254
    const-string v4, "standard"

    invoke-virtual {v0, v4}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 255
    .local v1, "s":Ljava/lang/String;
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_6

    .line 257
    :cond_3
    const-string v4, "AndroidUsbReceiver"

    const-string v5, "no standard in connection string use DVB-T"

    invoke-static {v4, v5}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    sput v7, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    .line 259
    sput v7, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    .line 267
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbReceiver;->initDevice()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 270
    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->loopRun:Z

    .line 271
    new-instance v4, Ljava/lang/Thread;

    iget-object v5, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->mainLoop:Ljava/lang/Runnable;

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 273
    const-string v4, "microcodeResId"

    invoke-virtual {v0, v4}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 274
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_7

    .line 276
    :cond_5
    const-string v3, "AndroidUsbReceiver"

    const-string v4, "microcodeResId is not specified in connection string."

    invoke-static {v3, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 261
    :cond_6
    const-string v4, "oneseg"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 263
    sput v3, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    .line 264
    sput v3, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    goto :goto_1

    .line 280
    :cond_7
    const-string v4, "none"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 281
    const/4 v4, -0x1

    iput v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeResId:I

    .line 285
    :goto_2
    iput-boolean v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceConnected:Z

    .line 286
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v3, v2, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    move v2, v3

    .line 288
    goto :goto_0

    .line 283
    :cond_8
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeResId:I

    goto :goto_2
.end method

.method protected connectDevice()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 180
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    new-instance v1, Lcom/valups/usbhost/AndroidUsbReceiver$2;

    invoke-direct {v1, p0}, Lcom/valups/usbhost/AndroidUsbReceiver$2;-><init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V

    invoke-virtual {v0, v1}, Lcom/valups/usbhost/UsbReceiver;->setDeviceEvent(Lcom/valups/usbhost/DeviceEvent;)V

    .line 202
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0}, Lcom/valups/usbhost/UsbReceiver;->connect()Z

    move-result v0

    return v0
.end method

.method public disconnect()Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 293
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_0

    .line 295
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 296
    invoke-static {v1}, Lcom/valups/protocol/udp/CommandPacket;->createCloseSessionPacket(I)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    .line 298
    :cond_0
    return v1
.end method

.method public finalize(I)Z
    .locals 1
    .param p1, "dummy"    # I

    .prologue
    .line 230
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->loopRun:Z

    .line 232
    invoke-virtual {p0}, Lcom/valups/usbhost/AndroidUsbReceiver;->closeDevice()Z

    .line 234
    const/4 v0, 0x1

    return v0
.end method

.method protected getCommandPacket()Lcom/valups/protocol/udp/CommandPacket;
    .locals 1

    .prologue
    .line 542
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 543
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->listCommand:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/udp/CommandPacket;

    .line 545
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getIntParam(I[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z
    .locals 4
    .param p1, "val"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .prologue
    const/4 v3, 0x4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 452
    array-length v2, p2

    if-lt v2, v3, :cond_0

    .line 454
    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 455
    const v1, 0xff00

    and-int/2addr v1, p1

    shr-int/lit8 v1, v1, 0x8

    int-to-byte v1, v1

    aput-byte v1, p2, v0

    .line 456
    const/4 v1, 0x2

    const/high16 v2, 0xff0000

    and-int/2addr v2, p1

    shr-int/lit8 v2, v2, 0x10

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 457
    const/4 v1, 0x3

    const/high16 v2, -0x1000000

    and-int/2addr v2, p1

    shr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    aput-byte v2, p2, v1

    .line 458
    iput v3, p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;->value:I

    .line 461
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public getNewStatus()Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;
    .locals 1

    .prologue
    .line 131
    new-instance v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;-><init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V

    return-object v0
.end method

.method public getParam(I[BLjava/lang/Object;)Z
    .locals 3
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x0

    .line 477
    sparse-switch p1, :sswitch_data_0

    .line 510
    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :goto_0
    return v1

    .line 480
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneString:Ljava/lang/String;

    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 482
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_1
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->hardwareVersion:Ljava/lang/String;

    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 485
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_2
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareVersion:Ljava/lang/String;

    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 487
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_3
    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 489
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_4
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalInbandPower:I

    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 491
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_5
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 493
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_6
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalBER:I

    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v1, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 495
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :sswitch_7
    const/4 v0, -0x1

    .line 496
    .local v0, "signal":I
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    if-lez v1, :cond_1

    .line 498
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    add-int/lit8 v1, v1, -0x9

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v0, v1, 0x1

    .line 499
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    const/16 v2, 0x8

    if-gt v1, v2, :cond_2

    .line 500
    const/4 v0, 0x0

    .line 503
    :cond_0
    :goto_1
    mul-int/lit8 v0, v0, 0x14

    .line 505
    :cond_1
    check-cast p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v0, p2, p3}, Lcom/valups/usbhost/AndroidUsbReceiver;->getIntParam(I[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z

    move-result v1

    goto :goto_0

    .line 501
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_2
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    const/16 v2, 0x11

    if-lt v1, v2, :cond_0

    .line 502
    const/4 v0, 0x5

    goto :goto_1

    .line 477
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x3 -> :sswitch_7
        0x4 -> :sswitch_3
        0xbb8 -> :sswitch_4
        0xbb9 -> :sswitch_5
        0xbba -> :sswitch_6
    .end sparse-switch
.end method

.method public getStatus(Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;)Z
    .locals 1
    .param p1, "status"    # Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    .prologue
    .line 515
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 516
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToDisconnect:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 517
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 518
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToReceive:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToReceive:Z

    .line 519
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    .line 520
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    .line 521
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 522
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    iput-boolean v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    .line 523
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->signalPowerLevel:B

    iput-byte v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->signalPowerLevel:B

    .line 524
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->batteryPowerLevel:B

    iput-byte v0, p1, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->batteryPowerLevel:B

    .line 526
    const/4 v0, 0x1

    return v0
.end method

.method public getStringParam(Ljava/lang/String;[BLcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;)Z
    .locals 4
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    .prologue
    const/4 v1, 0x0

    .line 465
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 466
    .local v0, "stringBytes":[B
    array-length v2, p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    if-le v2, v3, :cond_0

    .line 468
    array-length v2, v0

    invoke-static {v0, v1, p2, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 469
    array-length v2, v0

    aput-byte v1, p2, v2

    .line 470
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    iput v1, p3, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;->value:I

    .line 471
    const/4 v1, 0x1

    .line 473
    :cond_0
    return v1
.end method

.method protected initDevice()Z
    .locals 5

    .prologue
    const/16 v4, 0x1268

    const/4 v0, 0x1

    .line 156
    sget v1, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    if-ne v1, v0, :cond_1

    .line 158
    new-instance v1, Lcom/valups/usbhost/UsbReceiver;

    const/16 v2, 0x301

    invoke-direct {v1, v4, v2}, Lcom/valups/usbhost/UsbReceiver;-><init>(II)V

    iput-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    .line 159
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v2, 0x187f

    const/16 v3, 0x600

    invoke-virtual {v1, v2, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 160
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v2, 0x305

    invoke-virtual {v1, v4, v2}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 165
    :goto_0
    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/valups/usbhost/UsbReceiver;->initialize(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 167
    const-string v0, "AndroidUsbReceiver"

    const-string v1, "usbReceiver is not initialized."

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const/4 v0, 0x0

    .line 170
    :cond_0
    return v0

    .line 163
    :cond_1
    new-instance v1, Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v1}, Lcom/valups/usbhost/UsbReceiver;-><init>()V

    iput-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    goto :goto_0
.end method

.method public initialize(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "arg"    # Ljava/lang/Object;

    .prologue
    .line 215
    instance-of v0, p1, Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 217
    check-cast p1, Landroid/content/Context;

    .end local p1    # "arg":Ljava/lang/Object;
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->applicationContext:Landroid/content/Context;

    .line 225
    const/4 v0, 0x1

    :goto_0
    return v0

    .line 221
    .restart local p1    # "arg":Ljava/lang/Object;
    :cond_0
    const-string v0, "AndroidUsbReceiver"

    const-string v1, "parameter of initialize is not a context"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected isAlreadyAddedPID(I)Z
    .locals 5
    .param p1, "pid"    # I

    .prologue
    const/4 v1, 0x0

    .line 108
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->totalPidList:[I

    array-length v4, v3

    move v2, v1

    :goto_0
    if-lt v2, v4, :cond_0

    .line 113
    :goto_1
    return v1

    .line 108
    :cond_0
    aget v0, v3, v2

    .line 110
    .local v0, "n":I
    if-ne p1, v0, :cond_1

    .line 111
    const/4 v1, 0x1

    goto :goto_1

    .line 108
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method protected isPresetPID(I)Z
    .locals 5
    .param p1, "pid"    # I

    .prologue
    const/4 v1, 0x0

    .line 98
    sget-object v3, Lcom/valups/usbhost/AndroidUsbReceiver;->presetPIDs:[I

    array-length v4, v3

    move v2, v1

    :goto_0
    if-lt v2, v4, :cond_0

    .line 103
    :goto_1
    return v1

    .line 98
    :cond_0
    aget v0, v3, v2

    .line 100
    .local v0, "n":I
    if-ne p1, v0, :cond_1

    .line 101
    const/4 v1, 0x1

    goto :goto_1

    .line 98
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public newBoolean(Z)Ljava/lang/Boolean;
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 429
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public newInteger(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 441
    new-instance v0, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;

    invoke-direct {v0, p0, p1}, Lcom/valups/usbhost/AndroidUsbReceiver$MutableInteger;-><init>(Lcom/valups/usbhost/AndroidUsbReceiver;I)V

    return-object v0
.end method

.method protected onReceiveAddPid(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 7
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/16 v6, 0x3eb

    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 740
    iget v0, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v0, :cond_1

    .line 742
    invoke-virtual {p0, v6, v5, v5}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 772
    :cond_0
    :goto_0
    return v4

    .line 746
    :cond_1
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_0

    .line 749
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    if-nez v0, :cond_0

    .line 752
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->totalPidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->currentPidCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->currentPidCount:I

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v2, v2, v3

    aput v2, v0, v1

    .line 754
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    .line 755
    :goto_1
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    array-length v0, v0

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    if-le v0, v1, :cond_2

    .line 756
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->isPresetPID(I)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->isAlreadyAddedPID(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 762
    :cond_2
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    array-length v0, v0

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    if-gt v0, v1, :cond_4

    .line 764
    invoke-virtual {p0, v6, v4, v5}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    goto :goto_0

    .line 759
    :cond_3
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    goto :goto_1

    .line 768
    :cond_4
    const-string v0, "AndroidUsbReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "adding addPid with "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " count will be "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->currentPidCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 769
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v0, v0, v1

    invoke-static {v0}, Lcom/valups/protocol/udp/CommandPacket;->createAddPidPacket(I)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_0
.end method

.method protected onReceiveChannelScan(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/4 v2, 0x0

    .line 679
    iget v0, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v0, :cond_0

    .line 681
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 682
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 683
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    .line 684
    const/16 v0, 0x3e9

    const/16 v1, -0x25b

    invoke-virtual {p0, v0, v2, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 690
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 688
    :cond_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->frequency:I

    int-to-long v0, v0

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->bandwidth:I

    invoke-static {v0, v1, v2}, Lcom/valups/protocol/udp/CommandPacket;->createSelectChannelPacket(JI)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveDownloadMicrocode(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 6
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/16 v5, 0x3e8

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 638
    iget v3, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v3, :cond_0

    .line 640
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v3, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 641
    const/4 v1, 0x3

    invoke-virtual {p0, v5, v2, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    :goto_0
    move v1, v2

    .line 674
    :goto_1
    return v1

    .line 645
    :cond_0
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeData:[B

    if-nez v3, :cond_1

    .line 647
    const-string v2, "AndroidUsbReceiver"

    const-string v3, "Invalid DownloadMicrocode response"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 651
    :cond_1
    iget v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeSequence:I

    iget v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodePacketSize:I

    mul-int v0, v3, v4

    .line 652
    .local v0, "microcodeOffset":I
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeData:[B

    array-length v3, v3

    if-le v0, v3, :cond_3

    .line 655
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v3, v3, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v3, :cond_2

    .line 657
    const-string v1, "AndroidUsbReceiver"

    const-string v3, "Microcode download complete message in connected status"

    invoke-static {v1, v3}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 661
    :cond_2
    const-string v3, "AndroidUsbReceiver"

    const-string v4, "Microcode download completed"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v3, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 663
    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v3, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    .line 664
    const/4 v3, 0x2

    invoke-virtual {p0, v5, v3, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    goto :goto_0

    .line 669
    :cond_3
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeSequence:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeSequence:I

    .line 671
    iget v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeSequence:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeData:[B

    iget v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodePacketSize:I

    .line 670
    invoke-static {v1, v3, v0, v4}, Lcom/valups/protocol/udp/CommandPacket;->createMicrocodeDownloadPacket(I[BII)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveFirmwareUpgrade(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 7
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/16 v6, 0x3ee

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 777
    iget v2, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v2, :cond_0

    .line 779
    invoke-virtual {p0, v6, v4, v4}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 797
    :goto_0
    return v5

    .line 783
    :cond_0
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    mul-int/lit16 v1, v2, 0x100

    .line 784
    .local v1, "offset":I
    const/16 v0, 0x100

    .line 785
    .local v0, "length":I
    iget-object v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareData:[B

    array-length v2, v2

    if-le v1, v2, :cond_1

    .line 787
    const-string v2, "AndroidUsbReceiver"

    const-string v3, "Firmware update completed"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 788
    invoke-virtual {p0, v6, v5, v4}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    goto :goto_0

    .line 792
    :cond_1
    const/16 v2, 0x3ef

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    mul-int/lit16 v3, v3, 0x100

    iget-object v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareData:[B

    array-length v4, v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 793
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    .line 794
    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareData:[B

    invoke-static {v2, v3, v1, v0}, Lcom/valups/protocol/udp/CommandPacket;->createFirmwareUpgradePacket(I[BII)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveGetDevInfo(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 12
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/4 v11, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 565
    iget v7, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v7, :cond_0

    .line 567
    const-string v7, "AndroidUsbReceiver"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "GetDevInfo retruns "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    iget-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v5, v7, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 569
    const/16 v5, 0x3e8

    invoke-virtual {p0, v5, v6, v11}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    :goto_0
    move v5, v6

    .line 633
    :goto_1
    return v5

    .line 573
    :cond_0
    new-instance v3, Lcom/valups/io/ByteReader;

    new-instance v7, Ljava/io/ByteArrayInputStream;

    iget-object v8, p1, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    iget v9, p1, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    iget v10, p1, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    invoke-direct {v7, v8, v9, v10}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v3, v7}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 575
    .local v3, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v4

    .line 576
    .local v4, "type1":I
    if-ne v4, v6, :cond_1

    .line 578
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareVersion:Ljava/lang/String;

    .line 579
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->read()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->hardwareVersion:Ljava/lang/String;

    .line 580
    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->readInt32()J

    move-result-wide v8

    long-to-int v7, v8

    iput v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->vendorId:I

    .line 581
    invoke-virtual {v3}, Lcom/valups/io/ByteReader;->readInt32()J

    move-result-wide v8

    long-to-int v7, v8

    iput v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->productId:I

    .line 582
    const/16 v7, 0x14

    new-array v0, v7, [B

    .line 583
    .local v0, "buf":[B
    invoke-virtual {v3, v0}, Lcom/valups/io/ByteReader;->read([B)I

    .line 584
    new-instance v7, Ljava/lang/String;

    const/4 v8, 0x0

    const/16 v9, 0x14

    invoke-direct {v7, v0, v8, v9}, Ljava/lang/String;-><init>([BII)V

    iput-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceName:Ljava/lang/String;

    .line 585
    const/16 v7, 0x20

    new-array v0, v7, [B

    .line 586
    invoke-virtual {v3, v0}, Lcom/valups/io/ByteReader;->read([B)I

    .line 587
    new-instance v7, Ljava/lang/String;

    const/4 v8, 0x0

    const/16 v9, 0x20

    invoke-direct {v7, v0, v8, v9}, Ljava/lang/String;-><init>([BII)V

    iput-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->serialNumber:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 600
    .end local v0    # "buf":[B
    .end local v4    # "type1":I
    :goto_2
    iget v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeResId:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_2

    .line 602
    const-string v7, "AndroidUsbReceiver"

    const-string v8, "Microcode is not needed"

    invoke-static {v7, v8}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    iget-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v5, v7, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 604
    iget-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v6, v7, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    .line 605
    const/16 v7, 0x3e8

    invoke-virtual {p0, v7, v11, v5}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    goto/16 :goto_0

    .line 591
    .restart local v4    # "type1":I
    :cond_1
    :try_start_1
    const-string v7, "AndroidUsbReceiver"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Device info type is not 1. it was "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 593
    .end local v4    # "type1":I
    :catch_0
    move-exception v1

    .line 594
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 595
    const-string v7, "AndroidUsbReceiver"

    const-string v8, "GetDevInfo packet cannot be parse as Type1, anyway ignore whole data"

    invoke-static {v7, v8}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 609
    .end local v1    # "e":Ljava/io/IOException;
    :cond_2
    const-string v7, "AndroidUsbReceiver"

    const-string v8, "Sending microcode download"

    invoke-static {v7, v8}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    iput v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeSequence:I

    .line 611
    iget-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget v8, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeResId:I

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v2

    .line 613
    .local v2, "in":Ljava/io/InputStream;
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v7

    new-array v7, v7, [B

    iput-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeData:[B

    .line 614
    iget-object v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeData:[B

    invoke-virtual {v2, v7}, Ljava/io/InputStream;->read([B)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 621
    sget v7, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    if-ne v7, v11, :cond_3

    .line 622
    const/16 v7, 0x1e0

    iput v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodePacketSize:I

    .line 630
    :goto_3
    iget v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeSequence:I

    iget-object v8, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodeData:[B

    iget v9, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodePacketSize:I

    .line 629
    invoke-static {v7, v8, v5, v9}, Lcom/valups/protocol/udp/CommandPacket;->createMicrocodeDownloadPacket(I[BII)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_0

    .line 615
    :catch_1
    move-exception v1

    .line 616
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 617
    const-string v6, "AndroidUsbReceiver"

    const-string v7, "Cannot read the MICROCODE from the resource"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 623
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3
    sget v7, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    if-ne v7, v6, :cond_4

    .line 624
    const/16 v7, 0xf0

    iput v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodePacketSize:I

    goto :goto_3

    .line 626
    :cond_4
    const-string v7, "AndroidUsbReceiver"

    const-string v8, "microcode Packet size is unknown for your standard! set default to 240byte"

    invoke-static {v7, v8}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    const/16 v7, 0xf0

    iput v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->microcodePacketSize:I

    goto :goto_3
.end method

.method protected onReceiveOpenSession(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 3
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/4 v2, 0x1

    .line 550
    iget v0, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v0, :cond_0

    .line 552
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 553
    const/16 v0, 0x3e8

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v2, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 560
    :goto_0
    return v2

    .line 558
    :cond_0
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createGetDevInfoPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto :goto_0
.end method

.method protected onReceiveSelectChannel(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 5
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/16 v4, 0x3e9

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 695
    iget v0, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v0, :cond_1

    .line 697
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneRetryCount:I

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    .line 699
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 700
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 701
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    .line 702
    const/16 v0, -0x25b

    invoke-virtual {p0, v4, v2, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 718
    :goto_0
    return v3

    .line 706
    :cond_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneRetryCount:I

    .line 707
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->frequency:I

    int-to-long v0, v0

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->bandwidth:I

    invoke-static {v0, v1, v2}, Lcom/valups/protocol/udp/CommandPacket;->createSelectChannelPacket(JI)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto :goto_0

    .line 712
    :cond_1
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 713
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v3, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 714
    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->currentPidCount:I

    .line 715
    const/16 v0, 0x20

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->totalPidList:[I

    .line 716
    invoke-virtual {p0, v4, v3, v2}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    goto :goto_0
.end method

.method protected onReceiveStopStreaming(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 2
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/4 v1, 0x0

    .line 723
    iget v0, p1, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    if-eqz v0, :cond_0

    .line 725
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    .line 726
    const/16 v0, 0x3ea

    invoke-virtual {p0, v0, v1, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 735
    :goto_0
    const/4 v0, 0x1

    return v0

    .line 730
    :cond_0
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    .line 731
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    .line 732
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 733
    const/16 v0, 0x3e9

    invoke-virtual {p0, v0, v1, v1}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    goto :goto_0
.end method

.method protected openInputDevice()Ljava/io/InputStream;
    .locals 2

    .prologue
    .line 206
    new-instance v0, Lcom/valups/usbhost/UsbInputStream;

    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v0, v1}, Lcom/valups/usbhost/UsbInputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    return-object v0
.end method

.method protected openOutputDevice()Ljava/io/OutputStream;
    .locals 2

    .prologue
    .line 210
    new-instance v0, Lcom/valups/usbhost/UsbOutputStream;

    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v0, v1}, Lcom/valups/usbhost/UsbOutputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    return-object v0
.end method

.method public native pushEvent(III)I
.end method

.method public native pushTSData([BII)I
.end method

.method public native setBatteryLevel(I)V
.end method

.method public native setEndOfStream(Z)V
.end method

.method public setPIDListToReceive([I)Z
    .locals 4
    .param p1, "pidList"    # [I

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 386
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_2

    .line 388
    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    .line 389
    iput v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    .line 390
    :cond_0
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v0, p1, v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->isPresetPID(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v0, p1, v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->isAlreadyAddedPID(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 400
    const-string v0, "AndroidUsbReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "adding addPid with "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidList:[I

    iget v2, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    aget v0, v0, v2

    invoke-static {v0}, Lcom/valups/protocol/udp/CommandPacket;->createAddPidPacket(I)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    move v0, v1

    .line 409
    :goto_0
    return v0

    .line 393
    :cond_1
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    .line 394
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->pidSequence:I

    array-length v3, p1

    if-ne v0, v3, :cond_0

    .line 396
    const/16 v0, 0x3eb

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    move v0, v1

    .line 397
    goto :goto_0

    :cond_2
    move v0, v2

    .line 406
    goto :goto_0
.end method

.method public setParam(I[BLjava/lang/Boolean;)Z
    .locals 2
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "result"    # Ljava/lang/Boolean;

    .prologue
    const/4 v1, 0x0

    .line 433
    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 437
    :cond_0
    return v1
.end method

.method public native setSignalStrength(I)V
.end method

.method public start()Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 356
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    .line 357
    return v1
.end method

.method public stop()Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 362
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 363
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToReceive:Z

    .line 365
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceDetached:Z

    if-eqz v0, :cond_1

    .line 368
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsInReceive:Z

    .line 369
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 381
    :cond_0
    :goto_0
    return v2

    .line 373
    :cond_1
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    if-nez v0, :cond_0

    .line 375
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 376
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToReceive:Z

    .line 377
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToStop:Z

    .line 378
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createStopStreamingPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto :goto_0
.end method

.method public tune(Ljava/lang/String;)Z
    .locals 9
    .param p1, "tuneStr"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 308
    if-nez p1, :cond_0

    .line 310
    const-string v6, "AndroidUsbReceiver"

    const-string v7, "tuneStr is null"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneString:Ljava/lang/String;

    .line 312
    if-nez p1, :cond_0

    .line 351
    :goto_0
    return v4

    .line 315
    :cond_0
    new-instance v3, Lcom/valups/brengine/ParamList;

    invoke-direct {v3}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 316
    .local v3, "paramList":Lcom/valups/brengine/ParamList;
    const-string v6, "AndroidUsbReceiver"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "tune with "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    invoke-virtual {v3, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 318
    const-string v6, "frequency"

    invoke-virtual {v3, v6}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 320
    .local v2, "frequencyStr":Ljava/lang/String;
    :try_start_0
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->frequency:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 326
    const-string v6, "bandwidth"

    invoke-virtual {v3, v6}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 327
    .local v0, "bandwidthStr":Ljava/lang/String;
    sget v6, Lcom/valups/usbhost/AndroidUsbReceiver;->standard:I

    if-ne v6, v5, :cond_2

    .line 328
    const v6, 0x5b8d80

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->bandwidth:I

    .line 333
    :goto_1
    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->bandwidth:I
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 339
    :goto_2
    const/4 v6, 0x3

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneRetryCount:I

    .line 341
    iget-object v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v6, v6, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v6, :cond_1

    .line 343
    iget-object v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v5, v6, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToTune:Z

    .line 344
    iget-object v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iput-boolean v4, v6, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTuned:Z

    .line 345
    const-string v4, "AndroidUsbReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "adding selectChannelCommand with "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->frequency:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->tuneString:Ljava/lang/String;

    .line 348
    iget v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->frequency:I

    int-to-long v6, v4

    invoke-static {v6, v7}, Lcom/valups/protocol/udp/CommandPacket;->createChannelScanPacket(J)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    :cond_1
    move v4, v5

    .line 351
    goto :goto_0

    .line 321
    .end local v0    # "bandwidthStr":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 322
    .local v1, "e":Ljava/lang/NumberFormatException;
    const-string v5, "AndroidUsbReceiver"

    const-string v6, "frequency parameter is not a number"

    invoke-static {v5, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 330
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .restart local v0    # "bandwidthStr":Ljava/lang/String;
    :cond_2
    const v6, 0x7a1200

    iput v6, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->bandwidth:I

    goto :goto_1

    .line 334
    :catch_1
    move-exception v1

    .line 335
    .restart local v1    # "e":Ljava/lang/NumberFormatException;
    const-string v6, "AndroidUsbReceiver"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "bandwidth parameter is not a number, use "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->bandwidth:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "hz"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2
.end method

.method public upgradeFirmware([B)Z
    .locals 5
    .param p1, "data"    # [B

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 414
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_0

    .line 416
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareData:[B

    .line 417
    iput v1, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    .line 418
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareSequence:I

    iget-object v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver;->firmwareData:[B

    const/16 v4, 0x100

    invoke-static {v0, v3, v2, v4}, Lcom/valups/protocol/udp/CommandPacket;->createFirmwareUpgradePacket(I[BII)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    move v0, v1

    .line 425
    :goto_0
    return v0

    .line 422
    :cond_0
    const-string v0, "AndroidUsbReceiver"

    const-string v1, "upgradeFirmware called but not connected"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v2

    .line 423
    goto :goto_0
.end method
