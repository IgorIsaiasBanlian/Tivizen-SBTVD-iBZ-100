.class public Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;
.super Lcom/valups/usbhost/AndroidUsbSianoReceiver;
.source "AndroidAtscmhUsbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;
    }
.end annotation


# static fields
.field public static final CONNECTION:I = 0x3e8

.field public static final DEVICE_EVENT:I = 0x3ed

.field public static final GET_FIC_DATA:I = 0x9c4

.field public static final GET_FIC_DATA_SIZE:I = 0x9c5

.field public static final GET_FIRMWARE_VERSION:I = 0x1

.field public static final GET_HARDWARE_VERSION:I = 0x2

.field public static final GET_HW_BER:I = 0xbba

.field public static final GET_HW_INBANDPOWER:I = 0xbb8

.field public static final GET_HW_SNR:I = 0xbb9

.field public static final GET_SIGNAL_STRENGTH:I = 0x3

.field public static final RECEIVE_DATA:I = 0x3ea

.field public static final SETFILTERLIST_RESULT:I = 0x3eb

.field public static final SETPARAM_RESULT:I = 0x3ec

.field public static final SETPIDLIST_RESULT:I = 0x3eb

.field public static final TUNE:I = 0x3e9


# instance fields
.field protected outputStream:Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;

.field protected streamBuffer:Lcom/valups/util/StreamBuffer;


# direct methods
.method public constructor <init>(Landroid/os/Handler;I)V
    .locals 2
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "bufferSize"    # I

    .prologue
    .line 68
    invoke-direct {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;-><init>()V

    .line 69
    new-instance v0, Lcom/valups/util/StreamBuffer;

    invoke-direct {v0, p2}, Lcom/valups/util/StreamBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->streamBuffer:Lcom/valups/util/StreamBuffer;

    .line 70
    new-instance v0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->streamBuffer:Lcom/valups/util/StreamBuffer;

    invoke-direct {v0, p0, v1}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;-><init>(Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;Lcom/valups/util/StreamBuffer;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->outputStream:Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;

    .line 71
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->outputStream:Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;

    invoke-virtual {p0, v0, p1, v1}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->setNativeMode(ZLandroid/os/Handler;Ljava/io/OutputStream;)V

    .line 72
    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Ljava/io/OutputStream;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "streamOutput"    # Ljava/io/OutputStream;

    .prologue
    .line 36
    invoke-direct {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;-><init>()V

    .line 37
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->setNativeMode(ZLandroid/os/Handler;Ljava/io/OutputStream;)V

    .line 38
    return-void
.end method


# virtual methods
.method public getBER()I
    .locals 1

    .prologue
    .line 144
    const/16 v0, 0xbba

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getIntParam(I)I

    move-result v0

    return v0
.end method

.method public getFICData([B)I
    .locals 2
    .param p1, "data"    # [B

    .prologue
    .line 127
    new-instance v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;I)V

    .line 128
    .local v0, "mi":Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;
    const/16 v1, 0x9c4

    invoke-virtual {p0, v1, p1, v0}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getParam(I[BLjava/lang/Object;)Z

    .line 129
    iget v1, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    return v1
.end method

.method public getFICDataSize()I
    .locals 1

    .prologue
    .line 122
    const/16 v0, 0x9c5

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getIntParam(I)I

    move-result v0

    return v0
.end method

.method public getInbandPower()I
    .locals 1

    .prologue
    .line 134
    const/16 v0, 0xbb8

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getIntParam(I)I

    move-result v0

    return v0
.end method

.method protected getIntParam(I)I
    .locals 5
    .param p1, "id"    # I

    .prologue
    const/4 v4, 0x4

    const/4 v3, 0x0

    .line 110
    new-array v0, v4, [B

    .line 111
    .local v0, "data":[B
    new-instance v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;

    invoke-direct {v1, p0, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;-><init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;I)V

    .line 112
    .local v1, "mi":Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;
    invoke-virtual {p0, p1, v0, v1}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getParam(I[BLjava/lang/Object;)Z

    .line 113
    iget v2, v1, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    if-ne v2, v4, :cond_0

    .line 114
    invoke-static {v0, v3}, Lcom/valups/util/ByteUtil;->LE32([BI)I

    move-result v2

    .line 116
    :goto_0
    return v2

    :cond_0
    const/4 v2, -0x1

    goto :goto_0
.end method

.method public getSNR()I
    .locals 1

    .prologue
    .line 139
    const/16 v0, 0xbb9

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getIntParam(I)I

    move-result v0

    return v0
.end method

.method public getSignalStrength()I
    .locals 1

    .prologue
    .line 149
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->getIntParam(I)I

    move-result v0

    return v0
.end method

.method public getStreamData([BII)I
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 88
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->streamBuffer:Lcom/valups/util/StreamBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/valups/util/StreamBuffer;->read([BII)I

    move-result v0

    return v0
.end method

.method public isConnected()Z
    .locals 1

    .prologue
    .line 95
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    return v0
.end method

.method public isInReceive()Z
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsInReceive:Z

    return v0
.end method

.method public isTuned()Z
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTuned:Z

    return v0
.end method

.method public setIPList([Ljava/lang/String;)Z
    .locals 6
    .param p1, "ipList"    # [Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 154
    array-length v4, p1

    new-array v1, v4, [I

    .line 156
    .local v1, "filterList":[I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    :try_start_0
    array-length v4, p1
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    if-lt v2, v4, :cond_0

    .line 165
    invoke-virtual {p0, v1}, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->setFilterList([I)Z

    .line 166
    const/4 v3, 0x1

    :goto_1
    return v3

    .line 158
    :cond_0
    :try_start_1
    aget-object v4, p1, v2

    invoke-static {v4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v4}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/valups/util/ByteUtil;->BE32([BI)I

    move-result v4

    aput v4, v1, v2
    :try_end_1
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_0

    .line 156
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 160
    :catch_0
    move-exception v0

    .line 161
    .local v0, "e1":Ljava/net/UnknownHostException;
    invoke-virtual {v0}, Ljava/net/UnknownHostException;->printStackTrace()V

    goto :goto_1
.end method

.method public tune(Ljava/lang/String;)Z
    .locals 2
    .param p1, "tuneString"    # Ljava/lang/String;

    .prologue
    .line 77
    invoke-super {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->tune(Ljava/lang/String;)Z

    move-result v0

    .line 78
    .local v0, "ret":Z
    if-eqz v0, :cond_0

    .line 81
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;->streamBuffer:Lcom/valups/util/StreamBuffer;

    invoke-virtual {v1}, Lcom/valups/util/StreamBuffer;->reset()V

    .line 83
    :cond_0
    return v0
.end method
