.class public Lcom/valups/cdcacm/AndroidArcReceiver;
.super Lcom/valups/usbhost/AndroidUsbReceiver;
.source "AndroidArcReceiver.java"


# static fields
.field static final TAG:Ljava/lang/String; = "AndroidArcReceiver"


# instance fields
.field protected cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

.field protected checkBegins:Z

.field checkConnection:Ljava/lang/Runnable;

.field protected final checkInterval:I

.field checkResponse:Ljava/lang/Runnable;

.field handler:Landroid/os/Handler;

.field protected isConnected:Z

.field protected final responseLimit:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 24
    invoke-direct {p0}, Lcom/valups/usbhost/AndroidUsbReceiver;-><init>()V

    .line 22
    iput-boolean v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->isConnected:Z

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    .line 69
    new-instance v0, Lcom/valups/cdcacm/AndroidArcReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/cdcacm/AndroidArcReceiver$1;-><init>(Lcom/valups/cdcacm/AndroidArcReceiver;)V

    iput-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkResponse:Ljava/lang/Runnable;

    .line 85
    const/16 v0, 0x3e8

    iput v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkInterval:I

    .line 86
    const/16 v0, 0xbb8

    iput v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->responseLimit:I

    .line 87
    iput-boolean v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkBegins:Z

    .line 89
    new-instance v0, Lcom/valups/cdcacm/AndroidArcReceiver$2;

    invoke-direct {v0, p0}, Lcom/valups/cdcacm/AndroidArcReceiver$2;-><init>(Lcom/valups/cdcacm/AndroidArcReceiver;)V

    iput-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkConnection:Ljava/lang/Runnable;

    .line 25
    return-void
.end method

.method static synthetic access$0(Lcom/valups/cdcacm/AndroidArcReceiver;Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0, p1}, Lcom/valups/cdcacm/AndroidArcReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method protected closeDevice()Z
    .locals 2

    .prologue
    .line 131
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkResponse:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 132
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkConnection:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkBegins:Z

    .line 134
    const-string v0, "AndroidArcReceiver"

    const-string v1, "acmReceiver closeDevice"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->isConnected:Z

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    invoke-virtual {v0}, Lcom/valups/cdcacm/CdcAcmReceiver;->close()V

    .line 137
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected connectDevice()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 45
    iget-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->isConnected:Z

    if-nez v0, :cond_0

    .line 46
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    if-eqz v0, :cond_1

    .line 49
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    invoke-virtual {v0}, Lcom/valups/cdcacm/CdcAcmReceiver;->connect()Z

    move-result v0

    .line 50
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected initDevice()Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 30
    new-instance v0, Lcom/valups/cdcacm/CdcAcmReceiver;

    invoke-direct {v0}, Lcom/valups/cdcacm/CdcAcmReceiver;-><init>()V

    iput-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    .line 32
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/valups/cdcacm/CdcAcmReceiver;->initialize(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 34
    const-string v0, "AndroidArcReceiver"

    const-string v1, "acmReceiver is not initialized."

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->isConnected:Z

    .line 40
    :goto_0
    return v2

    .line 38
    :cond_0
    iput-boolean v2, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->isConnected:Z

    goto :goto_0
.end method

.method protected onReceiveDownloadMicrocode(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 6
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    .line 112
    iget v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->microcodeSequence:I

    iget v2, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->microcodePacketSize:I

    mul-int v0, v1, v2

    .line 113
    .local v0, "microcodeOffset":I
    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->microcodeData:[B

    if-nez v1, :cond_0

    .line 115
    const-string v1, "AndroidArcReceiver"

    const-string v2, "Invalid DownloadMicrocode response"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const/4 v1, 0x0

    .line 126
    :goto_0
    return v1

    .line 118
    :cond_0
    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->microcodeData:[B

    array-length v1, v1

    if-le v0, v1, :cond_1

    .line 119
    const-string v1, "AndroidArcReceiver"

    const-string v2, "onReceiveDownloadMicrocode Complete"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    iget-boolean v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkBegins:Z

    if-nez v1, :cond_1

    .line 122
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkBegins:Z

    .line 123
    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkConnection:Ljava/lang/Runnable;

    const-wide/16 v4, 0x3e8

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 126
    :cond_1
    invoke-super {p0, p1}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveDownloadMicrocode(Lcom/valups/protocol/udp/CommandPacket;)Z

    move-result v1

    goto :goto_0
.end method

.method protected onReceiveGetDevInfo(Lcom/valups/protocol/udp/CommandPacket;)Z
    .locals 4
    .param p1, "recvPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    .line 101
    const-string v0, "AndroidArcReceiver"

    const-string v1, "onReceiveGetDevInfo"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkResponse:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 103
    iget-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkBegins:Z

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->checkConnection:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 107
    const/4 v0, 0x1

    :goto_0
    return v0

    .line 106
    :cond_0
    invoke-super {p0, p1}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveGetDevInfo(Lcom/valups/protocol/udp/CommandPacket;)Z

    move-result v0

    goto :goto_0
.end method

.method protected openInputDevice()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    iget-object v0, v0, Lcom/valups/cdcacm/CdcAcmReceiver;->in:Lcom/valups/cdcacm/AcmInputStream;

    .line 57
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected openOutputDevice()Ljava/io/OutputStream;
    .locals 1

    .prologue
    .line 62
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver;->cdcacmReceiver:Lcom/valups/cdcacm/CdcAcmReceiver;

    iget-object v0, v0, Lcom/valups/cdcacm/CdcAcmReceiver;->out:Lcom/valups/cdcacm/AcmOutputStream;

    .line 64
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
