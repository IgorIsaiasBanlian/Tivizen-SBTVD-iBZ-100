.class public Lcom/valups/cdcacm/AcmInputStream;
.super Ljava/io/InputStream;
.source "AcmInputStream.java"


# static fields
.field static final TAG:Ljava/lang/String; = "AcmInputStream"


# instance fields
.field acm:Lcom/valups/cdcacm/AcmNativeIO;

.field nativeHandle:I

.field singleByte:[B


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 15
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 11
    new-instance v0, Lcom/valups/cdcacm/AcmNativeIO;

    invoke-direct {v0}, Lcom/valups/cdcacm/AcmNativeIO;-><init>()V

    iput-object v0, p0, Lcom/valups/cdcacm/AcmInputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    .line 13
    new-array v0, v3, [B

    iput-object v0, p0, Lcom/valups/cdcacm/AcmInputStream;->singleByte:[B

    .line 16
    iget-object v0, p0, Lcom/valups/cdcacm/AcmInputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    const/4 v1, 0x0

    const v2, 0xe1000

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/cdcacm/AcmNativeIO;->open(III)I

    move-result v0

    iput v0, p0, Lcom/valups/cdcacm/AcmInputStream;->nativeHandle:I

    .line 17
    const-string v0, "AcmInputStream"

    const-string v1, "open 0, 921600, 1"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 42
    const-string v0, "AcmInputStream"

    const-string v1, "close ACM"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    iget-object v0, p0, Lcom/valups/cdcacm/AcmInputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v1, p0, Lcom/valups/cdcacm/AcmInputStream;->nativeHandle:I

    invoke-virtual {v0, v1}, Lcom/valups/cdcacm/AcmNativeIO;->close(I)I

    .line 44
    return-void
.end method

.method public read()I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 22
    iget-object v1, p0, Lcom/valups/cdcacm/AcmInputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v2, p0, Lcom/valups/cdcacm/AcmInputStream;->nativeHandle:I

    iget-object v3, p0, Lcom/valups/cdcacm/AcmInputStream;->singleByte:[B

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/valups/cdcacm/AcmNativeIO;->read(I[BII)I

    move-result v0

    .line 23
    .local v0, "ret":I
    if-ne v0, v5, :cond_0

    .line 24
    iget-object v1, p0, Lcom/valups/cdcacm/AcmInputStream;->singleByte:[B

    aget-byte v1, v1, v4

    .line 25
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public read([B)I
    .locals 5
    .param p1, "b"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 36
    iget-object v1, p0, Lcom/valups/cdcacm/AcmInputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v2, p0, Lcom/valups/cdcacm/AcmInputStream;->nativeHandle:I

    const/4 v3, 0x0

    array-length v4, p1

    invoke-virtual {v1, v2, p1, v3, v4}, Lcom/valups/cdcacm/AcmNativeIO;->read(I[BII)I

    move-result v0

    .line 37
    .local v0, "ret":I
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
    .line 30
    iget-object v1, p0, Lcom/valups/cdcacm/AcmInputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v2, p0, Lcom/valups/cdcacm/AcmInputStream;->nativeHandle:I

    invoke-virtual {v1, v2, p1, p2, p3}, Lcom/valups/cdcacm/AcmNativeIO;->read(I[BII)I

    move-result v0

    .line 31
    .local v0, "ret":I
    return v0
.end method
