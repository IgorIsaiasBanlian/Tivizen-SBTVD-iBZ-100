.class Lcom/valups/usbhost/AndroidUsbReceiver$2;
.super Ljava/lang/Object;
.source "AndroidUsbReceiver.java"

# interfaces
.implements Lcom/valups/usbhost/DeviceEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/usbhost/AndroidUsbReceiver;->connectDevice()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field alreadyDetached:Z

.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbReceiver;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->alreadyDetached:Z

    return-void
.end method


# virtual methods
.method public onDeviceAttach()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 186
    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->alreadyDetached:Z

    .line 187
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 188
    return-void
.end method

.method public onDeviceDetach()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 192
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->alreadyDetached:Z

    if-nez v0, :cond_0

    .line 194
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I

    .line 195
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v0, v4}, Lcom/valups/usbhost/AndroidUsbReceiver;->setEndOfStream(Z)V

    .line 196
    iput-boolean v4, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->alreadyDetached:Z

    .line 198
    :cond_0
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-static {v0, v4}, Lcom/valups/usbhost/AndroidUsbReceiver;->access$0(Lcom/valups/usbhost/AndroidUsbReceiver;Z)V

    .line 199
    return-void
.end method
