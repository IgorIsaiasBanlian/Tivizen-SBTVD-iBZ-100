.class Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"

# interfaces
.implements Lcom/valups/usbhost/DeviceEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/usbhost/AndroidUsbSianoReceiver;->initialize(Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field alreadyDetached:Z

.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 240
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->alreadyDetached:Z

    return-void
.end method


# virtual methods
.method public onDeviceAttach()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 244
    iput-boolean v3, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->alreadyDetached:Z

    .line 245
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 246
    return-void
.end method

.method public onDeviceDetach()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 250
    iget-boolean v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->alreadyDetached:Z

    if-nez v0, :cond_0

    .line 252
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    .line 253
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v0, v4}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->setEndOfStream(Z)V

    .line 254
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v0}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->finalizeIO()V

    .line 255
    iput-boolean v4, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->alreadyDetached:Z

    .line 257
    :cond_0
    iget-object v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$3;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iput-boolean v4, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->deviceDetached:Z

    .line 258
    return-void
.end method
