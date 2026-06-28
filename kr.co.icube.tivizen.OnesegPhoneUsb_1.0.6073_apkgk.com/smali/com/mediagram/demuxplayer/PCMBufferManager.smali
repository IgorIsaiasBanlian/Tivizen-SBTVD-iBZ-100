.class Lcom/mediagram/demuxplayer/PCMBufferManager;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field bufferSizeInBytes:I

.field freeList:Lcom/mediagram/demuxplayer/PCMQueue;

.field playList:Lcom/mediagram/demuxplayer/PCMQueue;


# direct methods
.method constructor <init>(II)V
    .locals 4
    .param p1, "bs"    # I
    .param p2, "n"    # I

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->bufferSizeInBytes:I

    .line 34
    new-instance v1, Lcom/mediagram/demuxplayer/PCMQueue;

    invoke-direct {v1}, Lcom/mediagram/demuxplayer/PCMQueue;-><init>()V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->freeList:Lcom/mediagram/demuxplayer/PCMQueue;

    .line 35
    new-instance v1, Lcom/mediagram/demuxplayer/PCMQueue;

    invoke-direct {v1}, Lcom/mediagram/demuxplayer/PCMQueue;-><init>()V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->playList:Lcom/mediagram/demuxplayer/PCMQueue;

    .line 36
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    if-lt v0, p2, :cond_0

    .line 38
    return-void

    .line 37
    :cond_0
    iget-object v1, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->freeList:Lcom/mediagram/demuxplayer/PCMQueue;

    new-instance v2, Lcom/mediagram/demuxplayer/PCMBuffer;

    iget v3, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->bufferSizeInBytes:I

    invoke-direct {v2, v3}, Lcom/mediagram/demuxplayer/PCMBuffer;-><init>(I)V

    invoke-virtual {v1, v2}, Lcom/mediagram/demuxplayer/PCMQueue;->enqueue(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    .line 36
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method acquire()Lcom/mediagram/demuxplayer/PCMBuffer;
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->freeList:Lcom/mediagram/demuxplayer/PCMQueue;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/PCMQueue;->dequeue()Lcom/mediagram/demuxplayer/PCMBuffer;

    move-result-object v0

    return-object v0
.end method

.method clear()V
    .locals 1

    .prologue
    .line 45
    :goto_0
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/PCMBufferManager;->dequeue()Lcom/mediagram/demuxplayer/PCMBuffer;

    move-result-object v0

    .local v0, "pb":Lcom/mediagram/demuxplayer/PCMBuffer;
    if-nez v0, :cond_0

    .line 47
    return-void

    .line 46
    :cond_0
    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/PCMBufferManager;->release(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    goto :goto_0
.end method

.method dequeue()Lcom/mediagram/demuxplayer/PCMBuffer;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->playList:Lcom/mediagram/demuxplayer/PCMQueue;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/PCMQueue;->dequeue()Lcom/mediagram/demuxplayer/PCMBuffer;

    move-result-object v0

    return-object v0
.end method

.method enqueue(Lcom/mediagram/demuxplayer/PCMBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/PCMBuffer;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->playList:Lcom/mediagram/demuxplayer/PCMQueue;

    invoke-virtual {v0, p1}, Lcom/mediagram/demuxplayer/PCMQueue;->enqueue(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    return-void
.end method

.method release(Lcom/mediagram/demuxplayer/PCMBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/PCMBuffer;

    .prologue
    .line 42
    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMBufferManager;->freeList:Lcom/mediagram/demuxplayer/PCMQueue;

    invoke-virtual {v0, p1}, Lcom/mediagram/demuxplayer/PCMQueue;->enqueue(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    return-void
.end method
