.class Lcom/mediagram/demuxplayer/TSConsumer;
.super Ljava/lang/Object;
.source "MediagramNativePlayer.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private stopped:Z

.field private tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

.field videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;


# direct methods
.method constructor <init>(Lcom/mediagram/demuxplayer/TSBufferManager;Lcom/mediagram/demuxplayer/VideoRenderer;)V
    .locals 1
    .param p1, "m"    # Lcom/mediagram/demuxplayer/TSBufferManager;
    .param p2, "r"    # Lcom/mediagram/demuxplayer/VideoRenderer;

    .prologue
    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/TSConsumer;->stopped:Z

    .line 151
    iput-object p1, p0, Lcom/mediagram/demuxplayer/TSConsumer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    .line 152
    iput-object p2, p0, Lcom/mediagram/demuxplayer/TSConsumer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    .line 153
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
    .line 156
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 157
    const-string v0, "TSConsumer"

    const-string v1, "finalize"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSConsumer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    .line 160
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSConsumer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 162
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 164
    return-void

    .line 161
    :catchall_0
    move-exception v0

    .line 162
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 163
    throw v0
.end method

.method public run()V
    .locals 5

    .prologue
    .line 133
    :goto_0
    iget-boolean v1, p0, Lcom/mediagram/demuxplayer/TSConsumer;->stopped:Z

    if-eqz v1, :cond_0

    .line 144
    return-void

    .line 134
    :cond_0
    iget-object v1, p0, Lcom/mediagram/demuxplayer/TSConsumer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/TSBufferManager;->dequeue()Lcom/mediagram/demuxplayer/TSBuffer;

    move-result-object v0

    .line 135
    .local v0, "tb":Lcom/mediagram/demuxplayer/TSBuffer;
    if-eqz v0, :cond_1

    .line 136
    iget-object v1, p0, Lcom/mediagram/demuxplayer/TSConsumer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    iget-object v2, v0, Lcom/mediagram/demuxplayer/TSBuffer;->data:[B

    const/4 v3, 0x0

    iget v4, v0, Lcom/mediagram/demuxplayer/TSBuffer;->count:I

    invoke-virtual {v1, v2, v3, v4}, Lcom/mediagram/demuxplayer/VideoRenderer;->demux([BII)V

    .line 137
    iget-object v1, p0, Lcom/mediagram/demuxplayer/TSConsumer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    invoke-virtual {v1, v0}, Lcom/mediagram/demuxplayer/TSBufferManager;->release(Lcom/mediagram/demuxplayer/TSBuffer;)V

    goto :goto_0

    .line 140
    :cond_1
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 141
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 147
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/TSConsumer;->stopped:Z

    .line 148
    return-void
.end method
