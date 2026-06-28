.class Lcom/valups/usbhost/AndroidUsbSianoReceiver$5;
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
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$5;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    .line 987
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 991
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$5;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createGetStatisticPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 992
    return-void
.end method
