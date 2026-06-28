.class Lcom/valups/usbhost/AsyncUsbInputStream$1;
.super Ljava/lang/Object;
.source "AsyncUsbInputStream.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AsyncUsbInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/AsyncUsbInputStream;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/AsyncUsbInputStream;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/AsyncUsbInputStream$1;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 75
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream$1;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    iget-boolean v2, v2, Lcom/valups/usbhost/AsyncUsbInputStream;->bExit:Z

    if-eqz v2, :cond_1

    .line 88
    const-string v2, "AsyncUsbInputStream"

    const-string v3, "AsyncUsbInputStream stop thread"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    return-void

    .line 77
    :cond_1
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream$1;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/AsyncUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v2}, Lcom/valups/usbhost/UsbReceiver;->waitRequest()Landroid/hardware/usb/UsbRequest;

    move-result-object v1

    .line 78
    .local v1, "request":Landroid/hardware/usb/UsbRequest;
    if-eqz v1, :cond_0

    .line 80
    invoke-virtual {v1}, Landroid/hardware/usb/UsbRequest;->getClientData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;

    .line 81
    .local v0, "mbb":Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream$1;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    iget-boolean v2, v2, Lcom/valups/usbhost/AsyncUsbInputStream;->bStop:Z

    if-eqz v2, :cond_2

    .line 82
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream$1;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v2, v0}, Lcom/valups/usbhost/AsyncUsbInputStream;->recyclePacketBuffer(Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;)V

    goto :goto_0

    .line 84
    :cond_2
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream$1;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method
