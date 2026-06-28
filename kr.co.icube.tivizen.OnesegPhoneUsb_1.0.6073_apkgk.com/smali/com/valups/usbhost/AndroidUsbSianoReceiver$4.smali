.class Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onConnectCompleted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    .line 973
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 977
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->cmmbSmdSerialNumber:Ljava/lang/String;

    const-string v1, ""

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v0, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->cmmbSmdSerialNumber:Ljava/lang/String;

    const-string v1, "Error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 979
    :cond_0
    const-string v0, "AndroidUsbSianoReceiver"

    const-string v1, "adding GET SMD_SN"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 980
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$4;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createCmmbSmdSnPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 982
    :cond_1
    return-void
.end method
