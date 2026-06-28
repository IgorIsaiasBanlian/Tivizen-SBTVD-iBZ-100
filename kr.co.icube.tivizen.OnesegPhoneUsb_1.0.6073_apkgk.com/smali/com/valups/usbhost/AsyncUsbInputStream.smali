.class public Lcom/valups/usbhost/AsyncUsbInputStream;
.super Ljava/lang/Object;
.source "AsyncUsbInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "AsyncUsbInputStream"

.field private static packetBufferSize:I


# instance fields
.field protected bExit:Z

.field protected bStop:Z

.field protected bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field protected bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field bufferingLoop:Ljava/lang/Runnable;

.field bufferingThread:Ljava/lang/Thread;

.field protected receiver:Lcom/valups/usbhost/UsbReceiver;

.field protected trashBuffer:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const/16 v0, 0x800

    sput v0, Lcom/valups/usbhost/AsyncUsbInputStream;->packetBufferSize:I

    return-void
.end method

.method public constructor <init>(Lcom/valups/usbhost/UsbReceiver;)V
    .locals 2
    .param p1, "receiver"    # Lcom/valups/usbhost/UsbReceiver;

    .prologue
    const/4 v1, 0x0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 26
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 27
    sget v0, Lcom/valups/usbhost/AsyncUsbInputStream;->packetBufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->trashBuffer:[B

    .line 66
    iput-boolean v1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bExit:Z

    .line 67
    iput-boolean v1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bStop:Z

    .line 70
    new-instance v0, Lcom/valups/usbhost/AsyncUsbInputStream$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AsyncUsbInputStream$1;-><init>(Lcom/valups/usbhost/AsyncUsbInputStream;)V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferingLoop:Ljava/lang/Runnable;

    .line 45
    iput-object p1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    .line 46
    const/16 v0, 0x400

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/AsyncUsbInputStream;->populatePool(I)V

    .line 47
    return-void
.end method

.method public constructor <init>(Lcom/valups/usbhost/UsbReceiver;II)V
    .locals 2
    .param p1, "receiver"    # Lcom/valups/usbhost/UsbReceiver;
    .param p2, "packetSize"    # I
    .param p3, "bufferPoolSize"    # I

    .prologue
    const/4 v1, 0x0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 26
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 27
    sget v0, Lcom/valups/usbhost/AsyncUsbInputStream;->packetBufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->trashBuffer:[B

    .line 66
    iput-boolean v1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bExit:Z

    .line 67
    iput-boolean v1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bStop:Z

    .line 70
    new-instance v0, Lcom/valups/usbhost/AsyncUsbInputStream$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/AsyncUsbInputStream$1;-><init>(Lcom/valups/usbhost/AsyncUsbInputStream;)V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferingLoop:Ljava/lang/Runnable;

    .line 51
    sput p2, Lcom/valups/usbhost/AsyncUsbInputStream;->packetBufferSize:I

    .line 52
    iput-object p1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    .line 53
    invoke-virtual {p0, p3}, Lcom/valups/usbhost/AsyncUsbInputStream;->populatePool(I)V

    .line 54
    return-void
.end method


# virtual methods
.method public clearBuffering()V
    .locals 0

    .prologue
    .line 121
    return-void
.end method

.method public getPacketBuffer()Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;

    return-object v0
.end method

.method protected populatePool(I)V
    .locals 5
    .param p1, "count"    # I

    .prologue
    .line 31
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p1, :cond_0

    .line 42
    return-void

    .line 33
    :cond_0
    new-instance v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;

    invoke-direct {v1, p0}, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;-><init>(Lcom/valups/usbhost/AsyncUsbInputStream;)V

    .line 34
    .local v1, "mbb":Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;
    new-instance v2, Landroid/hardware/usb/UsbRequest;

    invoke-direct {v2}, Landroid/hardware/usb/UsbRequest;-><init>()V

    iput-object v2, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->request:Landroid/hardware/usb/UsbRequest;

    .line 35
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v3, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->request:Landroid/hardware/usb/UsbRequest;

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->addRequest(Landroid/hardware/usb/UsbRequest;)Z

    .line 36
    iget-object v2, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->request:Landroid/hardware/usb/UsbRequest;

    invoke-virtual {v2, v1}, Landroid/hardware/usb/UsbRequest;->setClientData(Ljava/lang/Object;)V

    .line 37
    sget v2, Lcom/valups/usbhost/AsyncUsbInputStream;->packetBufferSize:I

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->buffer:Ljava/nio/ByteBuffer;

    .line 38
    sget v2, Lcom/valups/usbhost/AsyncUsbInputStream;->packetBufferSize:I

    iput v2, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->length:I

    .line 39
    iget-object v2, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 40
    iget-object v2, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->request:Landroid/hardware/usb/UsbRequest;

    iget-object v3, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->buffer:Ljava/nio/ByteBuffer;

    iget v4, v1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->length:I

    invoke-virtual {v2, v3, v4}, Landroid/hardware/usb/UsbRequest;->queue(Ljava/nio/ByteBuffer;I)Z

    .line 31
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public recyclePacketBuffer(Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;)V
    .locals 3
    .param p1, "bb"    # Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;

    .prologue
    .line 63
    iget-object v0, p1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->request:Landroid/hardware/usb/UsbRequest;

    iget-object v1, p1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->buffer:Ljava/nio/ByteBuffer;

    iget v2, p1, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->length:I

    invoke-virtual {v0, v1, v2}, Landroid/hardware/usb/UsbRequest;->queue(Ljava/nio/ByteBuffer;I)Z

    .line 64
    return-void
.end method

.method public resetBuffering()V
    .locals 1

    .prologue
    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bStop:Z

    .line 130
    return-void
.end method

.method public startBuffering()V
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bExit:Z

    .line 94
    iput-boolean v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bStop:Z

    .line 95
    iget-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferingThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 97
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferingLoop:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferingThread:Ljava/lang/Thread;

    .line 98
    iget-object v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bufferingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 101
    :cond_0
    return-void
.end method

.method public stopBuffering()V
    .locals 1

    .prologue
    .line 116
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/usbhost/AsyncUsbInputStream;->bStop:Z

    .line 117
    return-void
.end method
