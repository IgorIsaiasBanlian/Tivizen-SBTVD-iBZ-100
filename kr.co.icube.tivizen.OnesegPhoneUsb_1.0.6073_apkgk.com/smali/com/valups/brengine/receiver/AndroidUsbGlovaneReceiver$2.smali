.class Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;
.super Ljava/lang/Object;
.source "AndroidUsbGlovaneReceiver.java"

# interfaces
.implements Lcom/valups/usbhost/DeviceEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->initialize(Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field alreadyDetached:Z

.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;


# direct methods
.method constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->alreadyDetached:Z

    return-void
.end method


# virtual methods
.method public onDeviceAttach()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 139
    iput-boolean v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->alreadyDetached:Z

    .line 140
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 141
    return-void
.end method

.method public onDeviceDetach()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 145
    iget-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->alreadyDetached:Z

    if-nez v0, :cond_0

    .line 147
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 148
    iput-boolean v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->alreadyDetached:Z

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-static {v0, v4}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->access$6(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Z)V

    .line 151
    return-void
.end method
