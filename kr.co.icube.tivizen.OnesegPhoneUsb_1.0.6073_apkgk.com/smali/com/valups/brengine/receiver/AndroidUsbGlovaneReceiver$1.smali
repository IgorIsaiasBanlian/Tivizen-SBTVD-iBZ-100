.class Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;
.super Ljava/lang/Object;
.source "AndroidUsbGlovaneReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;


# direct methods
.method constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    .line 728
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .prologue
    const/16 v8, 0x3e8

    const/4 v7, 0x2

    const/4 v6, 0x1

    .line 733
    :cond_0
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-boolean v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopRun:Z

    if-nez v2, :cond_1

    .line 786
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "main loop exited"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iput-boolean v6, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopTerminated:Z

    .line 788
    return-void

    .line 735
    :cond_1
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-static {v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$0(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 738
    :try_start_0
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v2}, Lcom/valups/usbhost/UsbReceiver;->connect()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 739
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    new-instance v3, Lcom/valups/usbhost/UsbInputStream;

    iget-object v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v4, v4, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v3, v4}, Lcom/valups/usbhost/UsbInputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    invoke-static {v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$1(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Lcom/valups/usbhost/UsbInputStream;)V

    .line 743
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    new-instance v3, Lcom/valups/usbhost/UsbOutputStream;

    iget-object v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v4, v4, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-direct {v3, v4}, Lcom/valups/usbhost/UsbOutputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    invoke-static {v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$2(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Lcom/valups/usbhost/UsbOutputStream;)V

    .line 744
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$3(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Z)V

    .line 746
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "adding get version packet to queue"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 747
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createGetVersionPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    .line 748
    .local v1, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-static {v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$4(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Lcom/valups/usbhost/UsbOutputStream;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 750
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "writing to usb has failed"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    const/16 v3, 0x3e8

    const/4 v4, 0x1

    const/4 v5, 0x2

    invoke-virtual {v2, v3, v4, v5}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 765
    .end local v1    # "packet":Lcom/valups/protocol/glovane/CommandPacket;
    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-static {v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$0(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 779
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->packetParser:Lcom/valups/protocol/glovane/PacketParser;

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-static {v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$5(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Lcom/valups/usbhost/UsbInputStream;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/PacketParser;->readFromStream(Ljava/io/InputStream;)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    .line 780
    .restart local v1    # "packet":Lcom/valups/protocol/glovane/CommandPacket;
    :goto_1
    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-boolean v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopRun:Z

    if-eqz v2, :cond_0

    .line 781
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->packetParser:Lcom/valups/protocol/glovane/PacketParser;

    invoke-virtual {v2, v1}, Lcom/valups/protocol/glovane/PacketParser;->parsePacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    .line 782
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->packetParser:Lcom/valups/protocol/glovane/PacketParser;

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-static {v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$5(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Lcom/valups/usbhost/UsbInputStream;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/PacketParser;->readFromStream(Ljava/io/InputStream;)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    goto :goto_1

    .line 755
    .end local v1    # "packet":Lcom/valups/protocol/glovane/CommandPacket;
    :cond_3
    const-wide/16 v2, 0x1f4

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 757
    :catch_0
    move-exception v0

    .line 759
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "usbReceiver is null, this means no device connected"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 760
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    iget-object v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    .line 761
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-virtual {v2, v8, v6, v7}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0
.end method
