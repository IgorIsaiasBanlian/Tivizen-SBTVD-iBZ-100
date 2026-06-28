.class public Lcom/valups/usbhost/UsbOutputStream;
.super Ljava/io/OutputStream;
.source "UsbOutputStream.java"


# instance fields
.field protected receiver:Lcom/valups/usbhost/UsbReceiver;

.field protected singleBuffer:[B


# direct methods
.method public constructor <init>(Lcom/valups/usbhost/UsbReceiver;)V
    .locals 1
    .param p1, "receiver"    # Lcom/valups/usbhost/UsbReceiver;

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 9
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/UsbOutputStream;->singleBuffer:[B

    .line 13
    iput-object p1, p0, Lcom/valups/usbhost/UsbOutputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    .line 14
    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 3
    .param p1, "oneByte"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 18
    iget-object v0, p0, Lcom/valups/usbhost/UsbOutputStream;->singleBuffer:[B

    const/4 v1, 0x0

    and-int/lit16 v2, p1, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 19
    iget-object v0, p0, Lcom/valups/usbhost/UsbOutputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v1, p0, Lcom/valups/usbhost/UsbOutputStream;->singleBuffer:[B

    invoke-virtual {v0, v1}, Lcom/valups/usbhost/UsbReceiver;->write([B)I

    move-result v0

    if-gez v0, :cond_0

    .line 20
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 21
    :cond_0
    return-void
.end method

.method public write([B)V
    .locals 1
    .param p1, "buffer"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 33
    iget-object v0, p0, Lcom/valups/usbhost/UsbOutputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0, p1}, Lcom/valups/usbhost/UsbReceiver;->write([B)I

    move-result v0

    if-gez v0, :cond_0

    .line 34
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    .line 35
    :cond_0
    return-void
.end method

.method public write([BII)V
    .locals 2
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "count"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 25
    new-array v0, p3, [B

    .line 26
    .local v0, "bigBuffer":[B
    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 27
    iget-object v1, p0, Lcom/valups/usbhost/UsbOutputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v1, v0}, Lcom/valups/usbhost/UsbReceiver;->write([B)I

    move-result v1

    if-gez v1, :cond_0

    .line 28
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1

    .line 29
    :cond_0
    return-void
.end method
