.class Lcom/valups/usbhost/AndroidUsbSianoReceiver$1;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AndroidUsbSianoReceiver;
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
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    .line 627
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 631
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-static {v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->access$0(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)[I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->setPIDListToReceive([I)Z

    .line 632
    return-void
.end method
