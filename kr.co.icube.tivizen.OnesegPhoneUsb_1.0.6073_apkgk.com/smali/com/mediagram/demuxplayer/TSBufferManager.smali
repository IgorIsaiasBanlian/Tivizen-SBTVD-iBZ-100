.class Lcom/mediagram/demuxplayer/TSBufferManager;
.super Ljava/lang/Object;
.source "MediagramNativePlayer.java"


# instance fields
.field bufferSizeInBytes:I

.field freeList:Lcom/mediagram/demuxplayer/TSQueue;

.field playList:Lcom/mediagram/demuxplayer/TSQueue;


# direct methods
.method constructor <init>(II)V
    .locals 4
    .param p1, "bs"    # I
    .param p2, "n"    # I

    .prologue
    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput p1, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->bufferSizeInBytes:I

    .line 93
    new-instance v1, Lcom/mediagram/demuxplayer/TSQueue;

    invoke-direct {v1}, Lcom/mediagram/demuxplayer/TSQueue;-><init>()V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->freeList:Lcom/mediagram/demuxplayer/TSQueue;

    .line 94
    new-instance v1, Lcom/mediagram/demuxplayer/TSQueue;

    invoke-direct {v1}, Lcom/mediagram/demuxplayer/TSQueue;-><init>()V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->playList:Lcom/mediagram/demuxplayer/TSQueue;

    .line 95
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p2, :cond_0

    .line 97
    return-void

    .line 96
    :cond_0
    iget-object v1, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->freeList:Lcom/mediagram/demuxplayer/TSQueue;

    new-instance v2, Lcom/mediagram/demuxplayer/TSBuffer;

    iget v3, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->bufferSizeInBytes:I

    invoke-direct {v2, v3}, Lcom/mediagram/demuxplayer/TSBuffer;-><init>(I)V

    invoke-virtual {v1, v2}, Lcom/mediagram/demuxplayer/TSQueue;->enqueue(Lcom/mediagram/demuxplayer/TSBuffer;)V

    .line 95
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method acquire()Lcom/mediagram/demuxplayer/TSBuffer;
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->freeList:Lcom/mediagram/demuxplayer/TSQueue;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/TSQueue;->dequeue()Lcom/mediagram/demuxplayer/TSBuffer;

    move-result-object v0

    return-object v0
.end method

.method dequeue()Lcom/mediagram/demuxplayer/TSBuffer;
    .locals 1

    .prologue
    .line 108
    iget-object v0, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->playList:Lcom/mediagram/demuxplayer/TSQueue;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/TSQueue;->dequeue()Lcom/mediagram/demuxplayer/TSBuffer;

    move-result-object v0

    return-object v0
.end method

.method enqueue(Lcom/mediagram/demuxplayer/TSBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/TSBuffer;

    .prologue
    .line 104
    iget-object v0, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->playList:Lcom/mediagram/demuxplayer/TSQueue;

    invoke-virtual {v0, p1}, Lcom/mediagram/demuxplayer/TSQueue;->enqueue(Lcom/mediagram/demuxplayer/TSBuffer;)V

    .line 105
    return-void
.end method

.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 116
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 117
    const-string v0, "TSBufferManager"

    const-string v1, "finalize"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->freeList:Lcom/mediagram/demuxplayer/TSQueue;

    .line 120
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->playList:Lcom/mediagram/demuxplayer/TSQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 124
    return-void

    .line 121
    :catchall_0
    move-exception v0

    .line 122
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 123
    throw v0
.end method

.method release(Lcom/mediagram/demuxplayer/TSBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/TSBuffer;

    .prologue
    .line 112
    iget-object v0, p0, Lcom/mediagram/demuxplayer/TSBufferManager;->freeList:Lcom/mediagram/demuxplayer/TSQueue;

    invoke-virtual {v0, p1}, Lcom/mediagram/demuxplayer/TSQueue;->enqueue(Lcom/mediagram/demuxplayer/TSBuffer;)V

    .line 113
    return-void
.end method
