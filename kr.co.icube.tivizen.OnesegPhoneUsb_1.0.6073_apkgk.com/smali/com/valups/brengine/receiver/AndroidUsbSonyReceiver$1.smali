.class Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;
.super Ljava/lang/Object;
.source "AndroidUsbSonyReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;


# direct methods
.method constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    .line 325
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 330
    const/4 v2, 0x0

    .line 331
    .local v2, "dropCountMax":I
    const/4 v1, 0x0

    .line 333
    .local v1, "dropCount":I
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    if-nez v3, :cond_0

    .line 334
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    new-instance v4, Lcom/valups/usbhost/AsyncUsbInputStream;

    iget-object v5, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v5, v5, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v6, 0x2000

    const/16 v7, 0x400

    invoke-direct {v4, v5, v6, v7}, Lcom/valups/usbhost/AsyncUsbInputStream;-><init>(Lcom/valups/usbhost/UsbReceiver;II)V

    iput-object v4, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    .line 336
    :cond_0
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v3}, Lcom/valups/usbhost/AsyncUsbInputStream;->resetBuffering()V

    .line 337
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v3}, Lcom/valups/usbhost/AsyncUsbInputStream;->startBuffering()V

    .line 338
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;

    iget-boolean v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->bIsTryToStop:Z

    if-eqz v3, :cond_2

    .line 351
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v3}, Lcom/valups/usbhost/AsyncUsbInputStream;->stopBuffering()V

    .line 352
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v3}, Lcom/valups/usbhost/AsyncUsbInputStream;->clearBuffering()V

    .line 353
    return-void

    .line 340
    :cond_2
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v3}, Lcom/valups/usbhost/AsyncUsbInputStream;->getPacketBuffer()Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;

    move-result-object v0

    .line 341
    .local v0, "bb":Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;
    if-eqz v0, :cond_1

    .line 343
    if-ge v1, v2, :cond_4

    .line 344
    iget v3, v0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->length:I

    add-int/2addr v1, v3

    .line 348
    :cond_3
    :goto_1
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->input:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-virtual {v3, v0}, Lcom/valups/usbhost/AsyncUsbInputStream;->recyclePacketBuffer(Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;)V

    goto :goto_0

    .line 346
    :cond_4
    iget v3, v0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->length:I

    if-lez v3, :cond_3

    .line 347
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$1;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget-object v4, v0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->buffer:Ljava/nio/ByteBuffer;

    iget v5, v0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->length:I

    invoke-static {v3, v4, v5}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->access$0(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;Ljava/nio/ByteBuffer;I)I

    goto :goto_1
.end method
