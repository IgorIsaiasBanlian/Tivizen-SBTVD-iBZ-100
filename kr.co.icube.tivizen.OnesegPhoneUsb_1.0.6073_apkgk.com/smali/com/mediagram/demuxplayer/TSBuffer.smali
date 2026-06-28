.class Lcom/mediagram/demuxplayer/TSBuffer;
.super Ljava/lang/Object;
.source "MediagramNativePlayer.java"


# instance fields
.field count:I

.field data:[B


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "bufferSizeInBytes"    # I

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-array v0, p1, [B

    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSBuffer;->data:[B

    .line 32
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediagram/demuxplayer/TSBuffer;->count:I

    .line 33
    return-void
.end method


# virtual methods
.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 48
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 49
    const-string v0, "TSBuffer"

    const-string v1, "finalize"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSBuffer;->data:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 55
    return-void

    .line 52
    :catchall_0
    move-exception v0

    .line 53
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 54
    throw v0
.end method

.method put([BII)V
    .locals 4
    .param p1, "src"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .prologue
    const/4 v1, 0x0

    .line 36
    iput v1, p0, Lcom/mediagram/demuxplayer/TSBuffer;->count:I

    .line 38
    :try_start_0
    iget-object v1, p0, Lcom/mediagram/demuxplayer/TSBuffer;->data:[B

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 39
    iput p3, p0, Lcom/mediagram/demuxplayer/TSBuffer;->count:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    :cond_0
    :goto_0
    return-void

    .line 40
    :catch_0
    move-exception v0

    .line 41
    .local v0, "e":Ljava/lang/Exception;
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    .line 42
    const-string v1, "MediagramNativePlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "put(len="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 43
    const-string v3, "), count="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediagram/demuxplayer/TSBuffer;->count:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 42
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
