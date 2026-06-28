.class public Lcom/valups/usbhost/UsbInputStream;
.super Ljava/io/InputStream;
.source "UsbInputStream.java"


# instance fields
.field protected bigBuffer:[B

.field protected oneByteBuffer:[B

.field protected receiver:Lcom/valups/usbhost/UsbReceiver;


# direct methods
.method public constructor <init>(Lcom/valups/usbhost/UsbReceiver;)V
    .locals 1
    .param p1, "receiver"    # Lcom/valups/usbhost/UsbReceiver;

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 14
    const/16 v0, 0x2000

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/UsbInputStream;->bigBuffer:[B

    .line 30
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/usbhost/UsbInputStream;->oneByteBuffer:[B

    .line 11
    iput-object p1, p0, Lcom/valups/usbhost/UsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    .line 12
    return-void
.end method


# virtual methods
.method public read()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v2, -0x1

    .line 35
    iget-object v3, p0, Lcom/valups/usbhost/UsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v4, p0, Lcom/valups/usbhost/UsbInputStream;->oneByteBuffer:[B

    invoke-virtual {v3, v4}, Lcom/valups/usbhost/UsbReceiver;->read([B)I

    move-result v1

    .line 36
    .local v1, "ret":I
    if-gez v1, :cond_2

    .line 52
    :cond_0
    :goto_0
    return v2

    .line 42
    :cond_1
    const-wide/16 v4, 0xa

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    iget-object v3, p0, Lcom/valups/usbhost/UsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v4, p0, Lcom/valups/usbhost/UsbInputStream;->oneByteBuffer:[B

    invoke-virtual {v3, v4}, Lcom/valups/usbhost/UsbReceiver;->read([B)I

    move-result v1

    .line 48
    if-ltz v1, :cond_0

    .line 39
    :cond_2
    if-eqz v1, :cond_1

    .line 52
    iget-object v2, p0, Lcom/valups/usbhost/UsbInputStream;->oneByteBuffer:[B

    const/4 v3, 0x0

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    goto :goto_0

    .line 43
    :catch_0
    move-exception v0

    .line 44
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method public read([B)I
    .locals 1
    .param p1, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 27
    iget-object v0, p0, Lcom/valups/usbhost/UsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v0, p1}, Lcom/valups/usbhost/UsbReceiver;->read([B)I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 3
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 18
    iget-object v1, p0, Lcom/valups/usbhost/UsbInputStream;->bigBuffer:[B

    array-length v1, v1

    if-le p3, v1, :cond_0

    .line 19
    new-array v1, p3, [B

    iput-object v1, p0, Lcom/valups/usbhost/UsbInputStream;->bigBuffer:[B

    .line 20
    :cond_0
    iget-object v1, p0, Lcom/valups/usbhost/UsbInputStream;->receiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, p0, Lcom/valups/usbhost/UsbInputStream;->bigBuffer:[B

    invoke-virtual {v1, v2}, Lcom/valups/usbhost/UsbReceiver;->read([B)I

    move-result v0

    .line 21
    .local v0, "ret":I
    iget-object v1, p0, Lcom/valups/usbhost/UsbInputStream;->bigBuffer:[B

    const/4 v2, 0x0

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 22
    return v0
.end method
