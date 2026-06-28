.class Lcom/mediagram/demuxplayer/PCMQueue;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/mediagram/demuxplayer/PCMBuffer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/mediagram/demuxplayer/PCMQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 22
    return-void
.end method


# virtual methods
.method dequeue()Lcom/mediagram/demuxplayer/PCMBuffer;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mediagram/demuxplayer/PCMBuffer;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method enqueue(Lcom/mediagram/demuxplayer/PCMBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/PCMBuffer;

    .prologue
    .line 24
    iget-object v0, p0, Lcom/mediagram/demuxplayer/PCMQueue;->queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method
