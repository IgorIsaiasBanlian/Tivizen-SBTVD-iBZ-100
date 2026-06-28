.class Lcom/mediagram/demuxplayer/TSQueue;
.super Ljava/lang/Object;
.source "MediagramNativePlayer.java"


# instance fields
.field queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/mediagram/demuxplayer/TSBuffer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 58
    return-void
.end method


# virtual methods
.method dequeue()Lcom/mediagram/demuxplayer/TSBuffer;
    .locals 3

    .prologue
    .line 67
    const/4 v1, 0x0

    .line 69
    .local v1, "tb":Lcom/mediagram/demuxplayer/TSBuffer;
    :try_start_0
    iget-object v2, p0, Lcom/mediagram/demuxplayer/TSQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/mediagram/demuxplayer/TSBuffer;

    move-object v1, v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    :goto_0
    return-object v1

    .line 70
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method enqueue(Lcom/mediagram/demuxplayer/TSBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/TSBuffer;

    .prologue
    .line 62
    iget-object v0, p0, Lcom/mediagram/demuxplayer/TSQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 63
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
    .line 76
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 77
    const-string v0, "TSQueue"

    const-string v1, "finalize"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/mediagram/demuxplayer/TSQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 83
    return-void

    .line 80
    :catchall_0
    move-exception v0

    .line 81
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 82
    throw v0
.end method
