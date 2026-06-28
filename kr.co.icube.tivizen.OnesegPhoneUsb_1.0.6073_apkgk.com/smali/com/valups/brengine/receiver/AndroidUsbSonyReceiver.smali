.class public Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;
.super Ljava/lang/Object;
.source "AndroidUsbSonyReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;,
        Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;
    }
.end annotation


# static fields
.field public static final GET_HW_BER:I = 0xbba

.field public static final GET_HW_INBANDPOWER:I = 0xbb8

.field public static final GET_HW_SNR:I = 0xbb9

.field protected static final NDK_RESULT_ERROR:I = -0x1

.field protected static final NDK_RESULT_OK:I = 0x0

.field static final TAG:Ljava/lang/String; = "AndroidUsbSonyReceiver"


# instance fields
.field BER:I

.field InbandPower:I

.field SNR:I

.field protected applicationContext:Landroid/content/Context;

.field protected buffering:Ljava/lang/Runnable;

.field bufferingThread:Ljava/lang/Thread;

.field input:Lcom/valups/usbhost/AsyncUsbInputStream;

.field protected nativeHandle:I

.field sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

.field public status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

.field protected usbDetached:Z

.field protected usbReceiver:Lcom/valups/usbhost/UsbReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 304
    const-string v0, "SonyTuner"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 318
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;-><init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    .line 178
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

    .line 323
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    .line 325
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;-><init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->buffering:Ljava/lang/Runnable;

    .line 53
    return-void
.end method

.method static synthetic access$0(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;Ljava/nio/ByteBuffer;I)I
    .locals 1

    .prologue
    .line 315
    invoke-direct {p0, p1, p2}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkPushTSDataAsByteBuffer(Ljava/nio/ByteBuffer;I)I

    move-result v0

    return v0
.end method

.method private native ndkPushEvent(III)I
.end method

.method private native ndkPushTSData([BII)I
.end method

.method private native ndkPushTSDataAsByteBuffer(Ljava/nio/ByteBuffer;I)I
.end method

.method private newInteger(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 294
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;

    invoke-direct {v0, p0, p1}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;-><init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;I)V

    return-object v0
.end method


# virtual methods
.method public connect(Ljava/lang/String;)Z
    .locals 8
    .param p1, "connectStr"    # Ljava/lang/String;

    .prologue
    const/16 v7, 0x3e8

    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 119
    const-string v3, "AndroidUsbSonyReceiver"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "connect("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :try_start_0
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v3}, Lcom/valups/usbhost/UsbReceiver;->connect()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    const-string v3, "AndroidUsbSonyReceiver"

    const-string v4, "call ndkTunerInit"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {p0, v3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkTunerInit(Lcom/valups/usbhost/UsbReceiver;)I

    move-result v3

    if-nez v3, :cond_0

    .line 131
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v1, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsConnected:Z

    .line 132
    invoke-virtual {p0, v7, v6, v2}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    .line 140
    :goto_0
    return v1

    .line 123
    :catch_0
    move-exception v0

    .line 124
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move v1, v2

    .line 125
    goto :goto_0

    .line 136
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_0
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v2, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsConnected:Z

    .line 137
    invoke-virtual {p0, v7, v1, v6}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    goto :goto_0
.end method

.method public disconnect()Z
    .locals 1

    .prologue
    .line 113
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkFinalize()I

    .line 114
    const/4 v0, 0x1

    return v0
.end method

.method public finalize(I)Z
    .locals 1
    .param p1, "dummy"    # I

    .prologue
    .line 105
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->disconnect()Z

    .line 108
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;)Z
    .locals 3
    .param p1, "val"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;

    .prologue
    const/4 v2, 0x4

    const/4 v0, 0x0

    .line 253
    array-length v1, p2

    if-lt v1, v2, :cond_1

    .line 255
    invoke-static {p2, v0, p1}, Lcom/valups/util/ByteUtil;->LE32([BII)V

    .line 256
    if-eqz p3, :cond_0

    .line 257
    iput v2, p3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;->value:I

    .line 258
    :cond_0
    const/4 v0, 0x1

    .line 260
    :cond_1
    return v0
.end method

.method public getNewStatus()Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;
    .locals 1

    .prologue
    .line 46
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;-><init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V

    return-object v0
.end method

.method public getParam(I[BLjava/lang/Object;)Z
    .locals 1
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Ljava/lang/Object;

    .prologue
    .line 242
    const/16 v0, 0xbb8

    if-ne p1, v0, :cond_0

    .line 243
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->InbandPower:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v0, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;)Z

    move-result v0

    .line 248
    :goto_0
    return v0

    .line 244
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_0
    const/16 v0, 0xbb9

    if-ne p1, v0, :cond_1

    .line 245
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->SNR:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v0, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;)Z

    move-result v0

    goto :goto_0

    .line 246
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_1
    const/16 v0, 0xbba

    if-ne p1, v0, :cond_2

    .line 247
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->BER:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    invoke-virtual {p0, v0, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;)Z

    move-result v0

    goto :goto_0

    .line 248
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getStatus(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;)Z
    .locals 1
    .param p1, "status"    # Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    .prologue
    .line 265
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToConnect:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToConnect:Z

    .line 266
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToDisconnect:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 267
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToTune:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToTune:Z

    .line 268
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToReceive:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToReceive:Z

    .line 269
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToStop:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToStop:Z

    .line 270
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsConnected:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsConnected:Z

    .line 271
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTuned:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTuned:Z

    .line 272
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsInReceive:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsInReceive:Z

    .line 273
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->signalPowerLevel:B

    iput-byte v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->signalPowerLevel:B

    .line 274
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->batteryPowerLevel:B

    iput-byte v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->batteryPowerLevel:B

    .line 275
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToSetPlayMode:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToSetPlayMode:Z

    .line 276
    const/4 v0, 0x1

    return v0
.end method

.method public initialize(Ljava/lang/Object;)Z
    .locals 4
    .param p1, "arg"    # Ljava/lang/Object;

    .prologue
    const/4 v0, 0x0

    .line 57
    const-string v1, "AndroidUsbSonyReceiver"

    const-string v2, "Initialize"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    new-instance v1, Lcom/valups/usbhost/UsbReceiver;

    const/16 v2, 0x547

    const/16 v3, 0x4000

    invoke-direct {v1, v2, v3}, Lcom/valups/usbhost/UsbReceiver;-><init>(II)V

    iput-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    .line 61
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v2, 0x1268

    const/16 v3, 0x808

    invoke-virtual {v1, v2, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 63
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    sget v2, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SONY:I

    iput v2, v1, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    .line 65
    instance-of v1, p1, Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 67
    check-cast p1, Landroid/content/Context;

    .end local p1    # "arg":Ljava/lang/Object;
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->applicationContext:Landroid/content/Context;

    .line 68
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/valups/usbhost/UsbReceiver;->initialize(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 100
    :goto_0
    return v0

    .line 73
    .restart local p1    # "arg":Ljava/lang/Object;
    :cond_0
    const-string v1, "AndroidUsbSonyReceiver"

    const-string v2, "parameter of initialize is not a context"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 77
    .end local p1    # "arg":Ljava/lang/Object;
    :cond_1
    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbDetached:Z

    .line 78
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    new-instance v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;

    invoke-direct {v1, p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;-><init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V

    invoke-virtual {v0, v1}, Lcom/valups/usbhost/UsbReceiver;->setDeviceEvent(Lcom/valups/usbhost/DeviceEvent;)V

    .line 100
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected native ndkFinalize()I
.end method

.method protected native ndkGetSignalInfo([I)I
.end method

.method protected native ndkTunerInit(Lcom/valups/usbhost/UsbReceiver;)I
.end method

.method protected native ndkTunerTune(IIII)I
.end method

.method protected native ndkTunerTuneDVBT(II)I
.end method

.method public newBoolean(Z)Ljava/lang/Boolean;
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 290
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public pushEvent(III)I
    .locals 1
    .param p1, "eventCode"    # I
    .param p2, "param1"    # I
    .param p3, "param2"    # I

    .prologue
    .line 281
    invoke-direct {p0, p1, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkPushEvent(III)I

    move-result v0

    return v0
.end method

.method public pushTSData([BII)I
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 286
    invoke-direct {p0, p1, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkPushTSData([BII)I

    move-result v0

    return v0
.end method

.method public setFilterList([I)Z
    .locals 1
    .param p1, "filterList"    # [I

    .prologue
    .line 232
    const/4 v0, 0x1

    return v0
.end method

.method public setParam(I[BLjava/lang/Boolean;)Z
    .locals 1
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "result"    # Ljava/lang/Boolean;

    .prologue
    .line 237
    const/4 v0, 0x0

    return v0
.end method

.method public start()Z
    .locals 8

    .prologue
    const/4 v7, 0x1

    .line 183
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToStop:Z

    .line 184
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v7, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsInReceive:Z

    .line 186
    const-string v0, "AndroidUsbSonyReceiver"

    const-string v1, "Start buffering"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->buffering:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->bufferingThread:Ljava/lang/Thread;

    .line 188
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->bufferingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 191
    :try_start_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->sesStatistic:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;

    invoke-direct {v1, p0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;-><init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V

    .line 205
    const-wide/16 v2, 0x1

    const-wide/16 v4, 0x1

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 191
    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 210
    :goto_0
    return v7

    .line 206
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public stop()Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 216
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToStop:Z

    .line 218
    :try_start_0
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->bufferingThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 219
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->bufferingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v2, v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTuned:Z

    .line 224
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v2, v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsInReceive:Z

    .line 226
    const/16 v1, 0x3e9

    invoke-virtual {p0, v1, v2, v2}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    .line 227
    return v3

    .line 220
    :catch_0
    move-exception v0

    .line 221
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method protected tune(Ljava/lang/String;)Z
    .locals 11
    .param p1, "tuneStr"    # Ljava/lang/String;

    .prologue
    const/16 v10, 0x3e9

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 145
    const-string v5, "AndroidUsbSonyReceiver"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "tune("

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    new-instance v3, Lcom/valups/brengine/ParamList;

    invoke-direct {v3}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 147
    .local v3, "paramList":Lcom/valups/brengine/ParamList;
    invoke-virtual {v3, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 148
    const-string v5, "frequency"

    invoke-virtual {v3, v5}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 149
    .local v2, "frequency":I
    const-string v5, "bandwidth"

    invoke-virtual {v3, v5}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 150
    .local v0, "bandwidth":I
    const/4 v4, 0x0

    .line 153
    .local v4, "plpId":I
    :try_start_0
    const-string v5, "plp"

    invoke-virtual {v3, v5}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    .line 161
    :goto_0
    invoke-virtual {p0, v2, v0, v4, v8}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkTunerTune(IIII)I

    move-result v5

    if-nez v5, :cond_1

    .line 164
    iget-object v5, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v9, v5, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTuned:Z

    .line 165
    invoke-virtual {p0, v10, v9, v8}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    .line 172
    :goto_1
    return v9

    .line 154
    :catch_0
    move-exception v1

    .line 155
    .local v1, "e":Ljava/lang/NumberFormatException;
    const v5, 0xf4240

    if-ge v0, v5, :cond_0

    .line 156
    move v4, v0

    goto :goto_0

    .line 158
    :cond_0
    const/4 v4, 0x0

    goto :goto_0

    .line 169
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    iget-object v5, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iput-boolean v8, v5, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTuned:Z

    .line 170
    const/16 v5, -0x25b

    invoke-virtual {p0, v10, v8, v5}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    goto :goto_1
.end method
