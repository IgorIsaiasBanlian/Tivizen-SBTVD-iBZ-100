.class public Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;
.super Lcom/valups/usbhost/AndroidUsbSianoReceiver;
.source "AndroidUdpSianoReceiver.java"


# static fields
.field static final TAG:Ljava/lang/String; = "AndroidUdpSianoReceiver"


# instance fields
.field protected streamOn:Z

.field protected streamReceiver:Ljava/lang/Runnable;

.field protected udpReceiver:Lcom/valups/transport/UDPReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 11
    invoke-direct {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;-><init>()V

    .line 86
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->streamOn:Z

    .line 87
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;-><init>(Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->streamReceiver:Ljava/lang/Runnable;

    .line 11
    return-void
.end method


# virtual methods
.method public connectReceiver()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 39
    const-string v0, "AndroidUdpSianoReceiver"

    const-string v1, "connectReceiver"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->udpReceiver:Lcom/valups/transport/UDPReceiver;

    invoke-virtual {v0}, Lcom/valups/transport/UDPReceiver;->connect()Z

    move-result v0

    return v0
.end method

.method public disconnect()Z
    .locals 2

    .prologue
    .line 30
    const-string v0, "AndroidUdpSianoReceiver"

    const-string v1, "disconnect"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    invoke-super {p0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->disconnect()Z

    .line 32
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->udpReceiver:Lcom/valups/transport/UDPReceiver;

    invoke-virtual {v0}, Lcom/valups/transport/UDPReceiver;->disconnect()V

    .line 33
    const/4 v0, 0x1

    return v0
.end method

.method public finalizeIO()V
    .locals 1

    .prologue
    .line 58
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->streamOn:Z

    .line 59
    return-void
.end method

.method public initialize(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "arg"    # Ljava/lang/Object;

    .prologue
    .line 20
    invoke-super {p0, p1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->initialize(Ljava/lang/Object;)Z

    .line 22
    const-string v0, "AndroidUdpSianoReceiver"

    const-string v1, "intialize"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    new-instance v0, Lcom/valups/transport/UDPReceiver;

    invoke-direct {v0}, Lcom/valups/transport/UDPReceiver;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->udpReceiver:Lcom/valups/transport/UDPReceiver;

    .line 24
    const/4 v0, 0x1

    return v0
.end method

.method public initializeIO()V
    .locals 2

    .prologue
    .line 46
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->streamOn:Z

    .line 47
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->streamReceiver:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 48
    return-void
.end method

.method public readCommandPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 5

    .prologue
    .line 71
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->udpReceiver:Lcom/valups/transport/UDPReceiver;

    invoke-virtual {v2}, Lcom/valups/transport/UDPReceiver;->readCommandPacket()Ljava/net/DatagramPacket;

    move-result-object v1

    .line 73
    .local v1, "packet":Ljava/net/DatagramPacket;
    if-nez v1, :cond_0

    .line 74
    const/4 v0, 0x0

    .line 77
    :goto_0
    return-object v0

    .line 76
    :cond_0
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v3

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v4

    invoke-direct {v0, v2, v3, v4}, Lcom/valups/protocol/siano/CommandPacket;-><init>([BII)V

    .line 77
    .local v0, "cmdPacket":Lcom/valups/protocol/siano/CommandPacket;
    goto :goto_0
.end method

.method public releaseCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)V
    .locals 0
    .param p1, "packet"    # Lcom/valups/protocol/siano/CommandPacket;

    .prologue
    .line 83
    return-void
.end method

.method public resetIO()V
    .locals 0

    .prologue
    .line 53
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
    .line 65
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->udpReceiver:Lcom/valups/transport/UDPReceiver;

    invoke-virtual {v0, p1}, Lcom/valups/transport/UDPReceiver;->writePacket([B)V

    .line 66
    return-void
.end method
