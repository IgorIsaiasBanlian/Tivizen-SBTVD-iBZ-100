.class Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;
.super Ljava/lang/Object;
.source "AndroidUdpSianoReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;


# direct methods
.method constructor <init>(Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 90
    :goto_0
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;

    iget-boolean v1, v1, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->streamOn:Z

    if-nez v1, :cond_0

    .line 104
    return-void

    .line 92
    :cond_0
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;

    iget-object v1, v1, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->udpReceiver:Lcom/valups/transport/UDPReceiver;

    invoke-virtual {v1}, Lcom/valups/transport/UDPReceiver;->readStreamPacket()Ljava/net/DatagramPacket;

    move-result-object v0

    .line 93
    .local v0, "packet":Ljava/net/DatagramPacket;
    if-nez v0, :cond_1

    .line 96
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 97
    :catch_0
    move-exception v1

    goto :goto_0

    .line 102
    :cond_1
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getOffset()I

    move-result v3

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getLength()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/valups/brengine/receiver/AndroidUdpSianoReceiver;->pushTSData([BII)I

    goto :goto_0
.end method
