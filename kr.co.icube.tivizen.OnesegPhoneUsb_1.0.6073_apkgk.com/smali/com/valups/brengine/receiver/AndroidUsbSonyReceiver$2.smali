.class Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;
.super Ljava/lang/Object;
.source "AndroidUsbSonyReceiver.java"

# interfaces
.implements Lcom/valups/usbhost/DeviceEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->initialize(Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field alreadyDetached:Z

.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;


# direct methods
.method constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->alreadyDetached:Z

    return-void
.end method


# virtual methods
.method public onDeviceAttach()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 84
    iput-boolean v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->alreadyDetached:Z

    .line 85
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    .line 86
    return-void
.end method

.method public onDeviceDetach()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 90
    iget-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->alreadyDetached:Z

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->pushEvent(III)I

    .line 93
    iput-boolean v4, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->alreadyDetached:Z

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iput-boolean v4, v0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbDetached:Z

    .line 96
    return-void
.end method
