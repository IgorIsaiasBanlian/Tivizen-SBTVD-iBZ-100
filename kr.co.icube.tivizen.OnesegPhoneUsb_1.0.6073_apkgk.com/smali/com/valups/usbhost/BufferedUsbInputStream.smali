.class public Lcom/valups/usbhost/BufferedUsbInputStream;
.super Ljava/lang/Object;
.source "BufferedUsbInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "BufferedUsbInputStream"

.field private static packetBufferSize:I


# instance fields
.field protected bExit:Z

.field protected bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field protected bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field bufferingLoop:Ljava/lang/Runnable;

.field protected receiver:Lcom/valups/usbhost/UsbReceiver;

.field protected trashBuffer:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 11
    const/16 v0, 0x2000

    sput v0, Lcom/valups/usbhost/BufferedUsbInputStream;->packetBufferSize:I

    return-void
.end method

.method public constructor <init>(Lcom/valups/usbhost/UsbReceiver;)V
    .locals 1
    .param p1, "receiver"    # Lcom/valups/usbhost/UsbReceiver;

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 20
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 21
    sget v0, Lcom/valups/usbhost/BufferedUsbInputStream;->packetBufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->trashBuffer:[B

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bExit:Z

    .line 58
    new-instance v0, Lcom/valups/usbhost/BufferedUsbInputStream$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/BufferedUsbInputStream$1;-><init>(Lcom/valups/usbhost/BufferedUsbInputStream;)V

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferingLoop:Ljava/lang/Runnable;

    .line 35
    iput-object p1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    .line 36
    const/16 v0, 0x100

    invoke-virtual {p0, v0}, Lcom/valups/usbhost/BufferedUsbInputStream;->populatePool(I)V

    .line 37
    return-void
.end method

.method public constructor <init>(Lcom/valups/usbhost/UsbReceiver;II)V
    .locals 1
    .param p1, "receiver"    # Lcom/valups/usbhost/UsbReceiver;
    .param p2, "packetSize"    # I
    .param p3, "bufferPoolSize"    # I

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 20
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 21
    sget v0, Lcom/valups/usbhost/BufferedUsbInputStream;->packetBufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->trashBuffer:[B

    .line 56
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bExit:Z

    .line 58
    new-instance v0, Lcom/valups/usbhost/BufferedUsbInputStream$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/BufferedUsbInputStream$1;-><init>(Lcom/valups/usbhost/BufferedUsbInputStream;)V

    iput-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferingLoop:Ljava/lang/Runnable;

    .line 41
    sput p2, Lcom/valups/usbhost/BufferedUsbInputStream;->packetBufferSize:I

    .line 42
    iput-object p1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    .line 43
    invoke-virtual {p0, p3}, Lcom/valups/usbhost/BufferedUsbInputStream;->populatePool(I)V

    .line 44
    return-void
.end method


# virtual methods
.method public clearBuffering()V
    .locals 2

    .prologue
    .line 101
    iget-object v1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    .line 102
    .local v0, "bb":Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    :goto_0
    if-nez v0, :cond_0

    .line 107
    return-void

    .line 104
    :cond_0
    iget-object v1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "bb":Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    check-cast v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    .restart local v0    # "bb":Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    goto :goto_0
.end method

.method public getPacketBuffer()Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    return-object v0
.end method

.method protected populatePool(I)V
    .locals 3
    .param p1, "count"    # I

    .prologue
    .line 25
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-lt v1, p1, :cond_0

    .line 32
    return-void

    .line 27
    :cond_0
    new-instance v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;-><init>(Lcom/valups/usbhost/BufferedUsbInputStream;)V

    .line 28
    .local v0, "bb":Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
    sget v2, Lcom/valups/usbhost/BufferedUsbInputStream;->packetBufferSize:I

    new-array v2, v2, [B

    iput-object v2, v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->buffer:[B

    .line 29
    sget v2, Lcom/valups/usbhost/BufferedUsbInputStream;->packetBufferSize:I

    iput v2, v0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->length:I

    .line 30
    iget-object v2, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 25
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public recyclePacketBuffer(Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;)V
    .locals 1
    .param p1, "bb"    # Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferPool:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 54
    return-void
.end method

.method public startBuffering()V
    .locals 2

    .prologue
    .line 90
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bExit:Z

    .line 91
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bufferingLoop:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 92
    .local v0, "bufferingThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 93
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 94
    return-void
.end method

.method public stopBuffering()V
    .locals 1

    .prologue
    .line 97
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/usbhost/BufferedUsbInputStream;->bExit:Z

    .line 98
    return-void
.end method
