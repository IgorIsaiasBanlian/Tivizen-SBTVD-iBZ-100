.class public Lcom/valups/io/ByteReader;
.super Ljava/lang/Object;
.source "ByteReader.java"


# instance fields
.field private input:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0
    .param p1, "input"    # Ljava/io/InputStream;

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    .line 13
    return-void
.end method

.method public constructor <init>([BII)V
    .locals 1
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1, p2, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    iput-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    .line 17
    return-void
.end method


# virtual methods
.method protected getInputStream()Ljava/io/InputStream;
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    return-object v0
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 20
    iget-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 1
    .param p1, "buf"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 24
    iget-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    return v0
.end method

.method public read([BII)I
    .locals 1
    .param p1, "buf"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 28
    iget-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    return v0
.end method

.method public readInt16()J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v4, -0x1

    .line 36
    invoke-virtual {p0}, Lcom/valups/io/ByteReader;->readInt8()J

    move-result-wide v0

    .line 37
    .local v0, "b1":J
    invoke-virtual {p0}, Lcom/valups/io/ByteReader;->readInt8()J

    move-result-wide v2

    .line 38
    .local v2, "b2":J
    cmp-long v6, v0, v4

    if-eqz v6, :cond_0

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    .line 40
    :cond_0
    :goto_0
    return-wide v4

    :cond_1
    const/16 v4, 0x8

    shl-long v4, v0, v4

    add-long/2addr v4, v2

    goto :goto_0
.end method

.method public readInt16LE()J
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v4, -0x1

    .line 55
    invoke-virtual {p0}, Lcom/valups/io/ByteReader;->readInt8()J

    move-result-wide v0

    .line 56
    .local v0, "b1":J
    invoke-virtual {p0}, Lcom/valups/io/ByteReader;->readInt8()J

    move-result-wide v2

    .line 57
    .local v2, "b2":J
    cmp-long v6, v0, v4

    if-eqz v6, :cond_0

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    .line 59
    :cond_0
    :goto_0
    return-wide v4

    :cond_1
    const/16 v4, 0x8

    shl-long v4, v2, v4

    add-long/2addr v4, v0

    goto :goto_0
.end method

.method public readInt32()J
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v8, -0x1

    .line 63
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v0, v10

    .line 64
    .local v0, "b1":J
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v2, v10

    .line 65
    .local v2, "b2":J
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v4, v10

    .line 66
    .local v4, "b3":J
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v6, v10

    .line 68
    .local v6, "b4":J
    cmp-long v10, v0, v8

    if-eqz v10, :cond_0

    cmp-long v10, v2, v8

    if-eqz v10, :cond_0

    cmp-long v10, v4, v8

    if-eqz v10, :cond_0

    cmp-long v10, v6, v8

    if-nez v10, :cond_1

    .line 71
    :cond_0
    :goto_0
    return-wide v8

    :cond_1
    const/16 v8, 0x18

    shl-long v8, v0, v8

    const/16 v10, 0x10

    shl-long v10, v2, v10

    add-long/2addr v8, v10

    const/16 v10, 0x8

    shl-long v10, v4, v10

    add-long/2addr v8, v10

    add-long/2addr v8, v6

    goto :goto_0
.end method

.method public readInt32LE()J
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v8, -0x1

    .line 75
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v0, v10

    .line 76
    .local v0, "b1":J
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v2, v10

    .line 77
    .local v2, "b2":J
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v4, v10

    .line 78
    .local v4, "b3":J
    iget-object v10, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    int-to-long v6, v10

    .line 80
    .local v6, "b4":J
    cmp-long v10, v0, v8

    if-eqz v10, :cond_0

    cmp-long v10, v2, v8

    if-eqz v10, :cond_0

    cmp-long v10, v4, v8

    if-eqz v10, :cond_0

    cmp-long v10, v6, v8

    if-nez v10, :cond_1

    .line 83
    :cond_0
    :goto_0
    return-wide v8

    :cond_1
    const/16 v8, 0x18

    shl-long v8, v6, v8

    const/16 v10, 0x10

    shl-long v10, v4, v10

    add-long/2addr v8, v10

    const/16 v10, 0x8

    shl-long v10, v2, v10

    add-long/2addr v8, v10

    add-long/2addr v8, v0

    goto :goto_0
.end method

.method public readInt64()J
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 87
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v2, v0

    .line 88
    .local v2, "b1":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v4, v0

    .line 89
    .local v4, "b2":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v6, v0

    .line 90
    .local v6, "b3":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v8, v0

    .line 91
    .local v8, "b4":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v10, v0

    .line 92
    .local v10, "b5":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v12, v0

    .line 93
    .local v12, "b6":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v14, v0

    .line 94
    .local v14, "b7":J
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Ljava/io/InputStream;->read()I

    move-result v18

    move/from16 v0, v18

    int-to-long v0, v0

    move-wide/from16 v16, v0

    .line 96
    .local v16, "b8":J
    const-wide/16 v18, -0x1

    cmp-long v18, v2, v18

    if-eqz v18, :cond_0

    const-wide/16 v18, -0x1

    cmp-long v18, v4, v18

    if-eqz v18, :cond_0

    const-wide/16 v18, -0x1

    cmp-long v18, v6, v18

    if-eqz v18, :cond_0

    const-wide/16 v18, -0x1

    cmp-long v18, v8, v18

    if-eqz v18, :cond_0

    const-wide/16 v18, -0x1

    cmp-long v18, v10, v18

    if-eqz v18, :cond_0

    .line 97
    const-wide/16 v18, -0x1

    cmp-long v18, v12, v18

    if-eqz v18, :cond_0

    const-wide/16 v18, -0x1

    cmp-long v18, v14, v18

    if-eqz v18, :cond_0

    const-wide/16 v18, -0x1

    cmp-long v18, v16, v18

    if-nez v18, :cond_1

    .line 98
    :cond_0
    const-wide/16 v18, -0x1

    .line 100
    :goto_0
    return-wide v18

    :cond_1
    const/16 v18, 0x38

    shl-long v18, v2, v18

    const/16 v20, 0x30

    shl-long v20, v4, v20

    add-long v18, v18, v20

    const/16 v20, 0x28

    shl-long v20, v6, v20

    add-long v18, v18, v20

    const/16 v20, 0x20

    shl-long v20, v8, v20

    add-long v18, v18, v20

    const/16 v20, 0x18

    shl-long v20, v10, v20

    add-long v18, v18, v20

    .line 101
    const/16 v20, 0x10

    shl-long v20, v12, v20

    .line 100
    add-long v18, v18, v20

    .line 101
    const/16 v20, 0x8

    shl-long v20, v14, v20

    .line 100
    add-long v18, v18, v20

    add-long v18, v18, v16

    goto :goto_0
.end method

.method public readInt8()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 32
    iget-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public readSignedInt16()J
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const-wide/16 v8, -0x1

    .line 44
    invoke-virtual {p0}, Lcom/valups/io/ByteReader;->readInt8()J

    move-result-wide v0

    .line 45
    .local v0, "b1":J
    invoke-virtual {p0}, Lcom/valups/io/ByteReader;->readInt8()J

    move-result-wide v2

    .line 46
    .local v2, "b2":J
    cmp-long v6, v0, v8

    if-eqz v6, :cond_0

    cmp-long v6, v2, v8

    if-nez v6, :cond_1

    .line 47
    :cond_0
    new-instance v6, Ljava/io/IOException;

    invoke-direct {v6}, Ljava/io/IOException;-><init>()V

    throw v6

    .line 48
    :cond_1
    const/16 v6, 0x8

    shl-long v6, v0, v6

    add-long v4, v6, v2

    .line 49
    .local v4, "val":J
    const-wide/16 v6, 0x7fff

    cmp-long v6, v4, v6

    if-lez v6, :cond_2

    .line 50
    const-wide/32 v6, 0xffff

    sub-long/2addr v4, v6

    .line 51
    :cond_2
    return-wide v4
.end method

.method public skip(J)J
    .locals 3
    .param p1, "byteCount"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 106
    iget-object v0, p0, Lcom/valups/io/ByteReader;->input:Ljava/io/InputStream;

    invoke-virtual {v0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0

    return-wide v0
.end method
