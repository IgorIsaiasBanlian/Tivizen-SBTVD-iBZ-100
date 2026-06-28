.class public Lcom/valups/io/ByteArrayReader;
.super Ljava/lang/Object;
.source "ByteArrayReader.java"


# instance fields
.field protected array:[B

.field protected arrayLength:I

.field protected arrayOffset:I

.field protected pos:I


# direct methods
.method public constructor <init>([B)V
    .locals 1
    .param p1, "data"    # [B

    .prologue
    const/4 v0, 0x0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    .line 14
    iput v0, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 15
    iput v0, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    .line 16
    array-length v0, p1

    iput v0, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    .line 17
    return-void
.end method

.method public constructor <init>([BII)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    .line 21
    iput p2, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 22
    iput p2, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    .line 23
    array-length v0, p1

    iput v0, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    .line 24
    return-void
.end method


# virtual methods
.method public getPosition()I
    .locals 1

    .prologue
    .line 109
    iget v0, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    return v0
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 27
    iget v1, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    iget v2, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v2, v2, 0x1

    if-ge v1, v2, :cond_0

    .line 28
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    throw v1

    .line 30
    :cond_0
    iget-object v1, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v2, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    aget-byte v1, v1, v2

    and-int/lit16 v0, v1, 0xff

    .line 31
    .local v0, "val":I
    iget v1, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 32
    return v0
.end method

.method public read([BII)I
    .locals 3
    .param p1, "buf"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 82
    move v0, p3

    .line 84
    .local v0, "readlen":I
    iget v1, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    iget v2, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_0

    .line 85
    iget v1, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    iget v2, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    sub-int v0, v1, v2

    .line 87
    :cond_0
    if-lez v0, :cond_1

    .line 89
    iget-object v1, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v2, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 90
    iget v1, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 93
    :cond_1
    return v0
.end method

.method public readInt16()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 36
    iget v4, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v5, v5, 0x2

    if-ge v4, v5, :cond_0

    .line 37
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4}, Ljava/io/IOException;-><init>()V

    throw v4

    .line 39
    :cond_0
    iget-object v4, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-long v0, v4

    .line 40
    .local v0, "b1":J
    iget-object v4, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v5, v5, 0x1

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-long v2, v4

    .line 41
    .local v2, "b2":J
    iget v4, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v4, v4, 0x2

    iput v4, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 42
    const/16 v4, 0x8

    shl-long v4, v0, v4

    add-long/2addr v4, v2

    return-wide v4
.end method

.method public readInt16LE()J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 71
    iget v4, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v5, v5, 0x2

    if-ge v4, v5, :cond_0

    .line 72
    new-instance v4, Ljava/io/IOException;

    invoke-direct {v4}, Ljava/io/IOException;-><init>()V

    throw v4

    .line 74
    :cond_0
    iget-object v4, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-long v0, v4

    .line 75
    .local v0, "b1":J
    iget-object v4, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v5, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v5, v5, 0x1

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-long v2, v4

    .line 76
    .local v2, "b2":J
    iget v4, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v4, v4, 0x2

    iput v4, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 77
    const/16 v4, 0x8

    shl-long v4, v2, v4

    add-long/2addr v4, v0

    return-wide v4
.end method

.method public readInt32()J
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 58
    iget v8, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    iget v9, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    add-int/2addr v8, v9

    iget v9, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v9, v9, 0x4

    if-ge v8, v9, :cond_0

    .line 59
    new-instance v8, Ljava/io/IOException;

    invoke-direct {v8}, Ljava/io/IOException;-><init>()V

    throw v8

    .line 60
    :cond_0
    iget-object v8, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v9, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    int-to-long v0, v8

    .line 61
    .local v0, "b1":J
    iget-object v8, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v9, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v9, v9, 0x1

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    int-to-long v2, v8

    .line 62
    .local v2, "b2":J
    iget-object v8, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v9, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v9, v9, 0x2

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    int-to-long v4, v8

    .line 63
    .local v4, "b3":J
    iget-object v8, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v9, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v9, v9, 0x3

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    int-to-long v6, v8

    .line 65
    .local v6, "b4":J
    iget v8, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v8, v8, 0x4

    iput v8, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 67
    const/16 v8, 0x18

    shl-long v8, v0, v8

    const/16 v10, 0x10

    shl-long v10, v2, v10

    add-long/2addr v8, v10

    const/16 v10, 0x8

    shl-long v10, v4, v10

    add-long/2addr v8, v10

    add-long/2addr v8, v6

    return-wide v8
.end method

.method public readSignedInt16()J
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 46
    iget v6, p0, Lcom/valups/io/ByteArrayReader;->arrayOffset:I

    iget v7, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    add-int/2addr v6, v7

    iget v7, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v7, v7, 0x2

    if-ge v6, v7, :cond_0

    .line 47
    new-instance v6, Ljava/io/IOException;

    invoke-direct {v6}, Ljava/io/IOException;-><init>()V

    throw v6

    .line 48
    :cond_0
    iget-object v6, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v7, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    int-to-long v0, v6

    .line 49
    .local v0, "b1":J
    iget-object v6, p0, Lcom/valups/io/ByteArrayReader;->array:[B

    iget v7, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v7, v7, 0x1

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    int-to-long v2, v6

    .line 50
    .local v2, "b2":J
    iget v6, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    add-int/lit8 v6, v6, 0x2

    iput v6, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 51
    const/16 v6, 0x8

    shl-long v6, v0, v6

    add-long v4, v6, v2

    .line 52
    .local v4, "val":J
    const-wide/16 v6, 0x7fff

    cmp-long v6, v4, v6

    if-lez v6, :cond_1

    .line 53
    const-wide/32 v6, 0xffff

    sub-long/2addr v4, v6

    .line 54
    :cond_1
    return-wide v4
.end method

.method public skip(J)J
    .locals 3
    .param p1, "length"    # J

    .prologue
    .line 98
    iget v0, p0, Lcom/valups/io/ByteArrayReader;->arrayLength:I

    iget v1, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    cmp-long v0, p1, v0

    if-lez v0, :cond_0

    .line 100
    iget v0, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    int-to-long v0, v0

    add-long/2addr v0, p1

    long-to-int v0, v0

    iput v0, p0, Lcom/valups/io/ByteArrayReader;->pos:I

    .line 103
    .end local p1    # "length":J
    :goto_0
    return-wide p1

    .restart local p1    # "length":J
    :cond_0
    const-wide/16 p1, 0x0

    goto :goto_0
.end method
