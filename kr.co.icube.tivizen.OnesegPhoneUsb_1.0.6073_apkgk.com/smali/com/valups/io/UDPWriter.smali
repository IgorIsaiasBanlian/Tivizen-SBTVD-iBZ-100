.class public Lcom/valups/io/UDPWriter;
.super Ljava/lang/Object;
.source "UDPWriter.java"


# instance fields
.field protected output:Ljava/io/OutputStream;

.field protected writeBuffer:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;I)V
    .locals 1
    .param p1, "output"    # Ljava/io/OutputStream;
    .param p2, "maxPacketSize"    # I

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/valups/io/UDPWriter;->output:Ljava/io/OutputStream;

    .line 16
    new-array v0, p2, [B

    iput-object v0, p0, Lcom/valups/io/UDPWriter;->writeBuffer:[B

    .line 17
    return-void
.end method


# virtual methods
.method public Write(Ljava/net/DatagramPacket;)V
    .locals 6
    .param p1, "packet"    # Ljava/net/DatagramPacket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 21
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 22
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 23
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getPort()I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 24
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getPort()I

    move-result v3

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 25
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v3

    add-int/lit8 v3, v3, 0x8

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 26
    const-wide/16 v4, 0x0

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 27
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write([B)V

    .line 28
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 33
    .local v0, "data":[B
    iget-object v3, p0, Lcom/valups/io/UDPWriter;->output:Ljava/io/OutputStream;

    invoke-virtual {v3, v0}, Ljava/io/OutputStream;->write([B)V

    .line 34
    return-void
.end method
