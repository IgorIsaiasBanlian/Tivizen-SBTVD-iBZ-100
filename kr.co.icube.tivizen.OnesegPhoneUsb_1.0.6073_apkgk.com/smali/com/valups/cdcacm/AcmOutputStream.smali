.class public Lcom/valups/cdcacm/AcmOutputStream;
.super Ljava/io/OutputStream;
.source "AcmOutputStream.java"


# instance fields
.field acm:Lcom/valups/cdcacm/AcmNativeIO;

.field nativeHandle:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    .line 13
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 10
    new-instance v0, Lcom/valups/cdcacm/AcmNativeIO;

    invoke-direct {v0}, Lcom/valups/cdcacm/AcmNativeIO;-><init>()V

    iput-object v0, p0, Lcom/valups/cdcacm/AcmOutputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    .line 14
    iget-object v0, p0, Lcom/valups/cdcacm/AcmOutputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    const/4 v1, 0x0

    const v2, 0xe1000

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/cdcacm/AcmNativeIO;->open(III)I

    move-result v0

    iput v0, p0, Lcom/valups/cdcacm/AcmOutputStream;->nativeHandle:I

    .line 15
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
    .line 19
    iget-object v0, p0, Lcom/valups/cdcacm/AcmOutputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v1, p0, Lcom/valups/cdcacm/AcmOutputStream;->nativeHandle:I

    invoke-virtual {v0, v1}, Lcom/valups/cdcacm/AcmNativeIO;->close(I)I

    .line 20
    invoke-super {p0}, Ljava/io/OutputStream;->close()V

    .line 21
    return-void
.end method

.method public write(I)V
    .locals 5
    .param p1, "arg0"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 39
    new-array v0, v4, [B

    .line 40
    .local v0, "singleBuffer":[B
    int-to-byte v1, p1

    aput-byte v1, v0, v3

    .line 41
    iget-object v1, p0, Lcom/valups/cdcacm/AcmOutputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v2, p0, Lcom/valups/cdcacm/AcmOutputStream;->nativeHandle:I

    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/valups/cdcacm/AcmNativeIO;->write(I[BII)I

    .line 42
    return-void
.end method

.method public write([B)V
    .locals 5
    .param p1, "buffer"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 30
    iget-object v1, p0, Lcom/valups/cdcacm/AcmOutputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v2, p0, Lcom/valups/cdcacm/AcmOutputStream;->nativeHandle:I

    const/4 v3, 0x0

    array-length v4, p1

    invoke-virtual {v1, v2, p1, v3, v4}, Lcom/valups/cdcacm/AcmNativeIO;->write(I[BII)I

    move-result v0

    .line 31
    .local v0, "written":I
    array-length v1, p1

    if-eq v0, v1, :cond_0

    .line 33
    const-string v1, "AcmOutputStream"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "write "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " byte only, it should be "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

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
    iget-object v0, p0, Lcom/valups/cdcacm/AcmOutputStream;->acm:Lcom/valups/cdcacm/AcmNativeIO;

    iget v1, p0, Lcom/valups/cdcacm/AcmOutputStream;->nativeHandle:I

    invoke-virtual {v0, v1, p1, p2, p3}, Lcom/valups/cdcacm/AcmNativeIO;->write(I[BII)I

    .line 26
    return-void
.end method
