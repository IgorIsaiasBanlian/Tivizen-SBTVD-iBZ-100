.class public Lcom/valups/io/UDPReader;
.super Ljava/lang/Object;
.source "UDPReader.java"


# static fields
.field static final TAG:Ljava/lang/String; = "UDPReader"


# instance fields
.field protected input:Ljava/io/InputStream;

.field protected offsetBegin:I

.field protected offsetEnd:I

.field protected readBuffer:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .locals 1
    .param p1, "input"    # Ljava/io/InputStream;
    .param p2, "maxPacketSize"    # I

    .prologue
    const/4 v0, 0x0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput v0, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    .line 21
    iput v0, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    .line 22
    iput-object p1, p0, Lcom/valups/io/UDPReader;->input:Ljava/io/InputStream;

    .line 23
    new-array v0, p2, [B

    iput-object v0, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    .line 24
    return-void
.end method


# virtual methods
.method public read()Ljava/net/DatagramPacket;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 27
    const/4 v0, 0x0

    .line 28
    .local v0, "len":I
    iget v8, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    if-nez v8, :cond_0

    iget v8, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    if-nez v8, :cond_0

    .line 30
    iget-object v8, p0, Lcom/valups/io/UDPReader;->input:Ljava/io/InputStream;

    iget-object v9, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    invoke-virtual {v8, v9}, Ljava/io/InputStream;->read([B)I

    move-result v0

    .line 47
    :goto_0
    if-gtz v0, :cond_2

    .line 48
    const/4 v4, 0x0

    .line 93
    :goto_1
    return-object v4

    .line 34
    :cond_0
    iget v8, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    iget v9, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    sub-int v1, v8, v9

    .line 35
    .local v1, "offsetLen":I
    iget v8, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    if-lez v8, :cond_1

    .line 37
    iget-object v8, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    iget v9, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    iget-object v10, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    const/4 v11, 0x0

    invoke-static {v8, v9, v10, v11, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 38
    const/4 v8, 0x0

    iput v8, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    .line 39
    iput v1, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    .line 42
    :cond_1
    iget-object v8, p0, Lcom/valups/io/UDPReader;->input:Ljava/io/InputStream;

    iget-object v9, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    iget-object v10, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    array-length v10, v10

    sub-int/2addr v10, v1

    invoke-virtual {v8, v9, v1, v10}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    .line 44
    add-int/2addr v0, v1

    goto :goto_0

    .line 50
    .end local v1    # "offsetLen":I
    :cond_2
    new-instance v5, Lcom/valups/io/ByteReader;

    new-instance v8, Ljava/io/ByteArrayInputStream;

    iget-object v9, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    const/4 v10, 0x0

    invoke-direct {v8, v9, v10, v0}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v5, v8}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 51
    .local v5, "reader":Lcom/valups/io/ByteReader;
    invoke-virtual {v5}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v6

    .line 52
    .local v6, "source_port":J
    invoke-virtual {v5}, Lcom/valups/io/ByteReader;->readInt16()J

    .line 53
    invoke-virtual {v5}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v2

    .line 54
    .local v2, "length":J
    invoke-virtual {v5}, Lcom/valups/io/ByteReader;->readInt16()J

    .line 56
    const-wide/16 v8, 0x8

    sub-long v8, v2, v8

    iget-object v10, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    array-length v10, v10

    int-to-long v10, v10

    cmp-long v8, v8, v10

    if-lez v8, :cond_3

    .line 58
    const-string v8, "UDPReader"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Too big packet! this packet length is "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", really read size is "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const/4 v4, 0x0

    goto :goto_1

    .line 61
    :cond_3
    const-wide/16 v8, 0x8

    sub-long v8, v2, v8

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-gtz v8, :cond_4

    .line 63
    const-string v8, "UDPReader"

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Too small packet! this packet length is "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", really read size is "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const/4 v4, 0x0

    goto/16 :goto_1

    .line 67
    :cond_4
    int-to-long v8, v0

    cmp-long v8, v2, v8

    if-lez v8, :cond_5

    .line 70
    const/4 v8, 0x0

    iput v8, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    .line 71
    iput v0, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    .line 74
    const/4 v4, 0x0

    goto/16 :goto_1

    .line 77
    :cond_5
    new-instance v4, Ljava/net/DatagramPacket;

    iget-object v8, p0, Lcom/valups/io/UDPReader;->readBuffer:[B

    const/16 v9, 0x8

    long-to-int v10, v2

    add-int/lit8 v10, v10, -0x8

    invoke-direct {v4, v8, v9, v10}, Ljava/net/DatagramPacket;-><init>([BII)V

    .line 78
    .local v4, "packet":Ljava/net/DatagramPacket;
    long-to-int v8, v6

    invoke-virtual {v4, v8}, Ljava/net/DatagramPacket;->setPort(I)V

    .line 80
    int-to-long v8, v0

    cmp-long v8, v2, v8

    if-gez v8, :cond_6

    .line 83
    long-to-int v8, v2

    iput v8, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    .line 84
    iput v0, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    goto/16 :goto_1

    .line 89
    :cond_6
    const/4 v8, 0x0

    iput v8, p0, Lcom/valups/io/UDPReader;->offsetBegin:I

    .line 90
    const/4 v8, 0x0

    iput v8, p0, Lcom/valups/io/UDPReader;->offsetEnd:I

    goto/16 :goto_1
.end method
