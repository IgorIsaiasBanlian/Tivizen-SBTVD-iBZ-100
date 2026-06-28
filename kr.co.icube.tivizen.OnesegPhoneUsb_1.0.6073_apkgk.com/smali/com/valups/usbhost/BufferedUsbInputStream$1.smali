.class Lcom/valups/usbhost/BufferedUsbInputStream$1;
.super Ljava/lang/Object;
.source "BufferedUsbInputStream.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/BufferedUsbInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/BufferedUsbInputStream;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/BufferedUsbInputStream;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 63
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-boolean v2, v2, Lcom/valups/usbhost/BufferedUsbInputStream;->bExit:Z

    if-eqz v2, :cond_1

    .line 85
    const-string v2, "BufferedUsbInputStream"

    const-string v3, "BufferedUsbInputStream stop thread"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    return-void

    .line 65
    :cond_1
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    .line 66
    .local v0, "bb":Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    if-nez v0, :cond_2

    .line 68
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/BufferedUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v3, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v3, v3, Lcom/valups/usbhost/BufferedUsbInputStream;->trashBuffer:[B

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->read([B)I

    move-result v1

    .line 69
    .local v1, "len":I
    if-lez v1, :cond_0

    .line 70
    const-string v2, "BufferedUsbInputStream"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Read and throw "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bytes"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 74
    .end local v1    # "len":I
    :cond_2
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/BufferedUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v3, v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->buffer:[B

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->read([B)I

    move-result v1

    .line 75
    .restart local v1    # "len":I
    if-lez v1, :cond_3

    .line 77
    iput v1, v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->length:I

    .line 78
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 81
    :cond_3
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream$1;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    iget-object v2, v2, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method
