.class Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;
.super Ljava/lang/Object;
.source "GLES20VideoRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediagram/demuxplayer/GLES20VideoRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Mutex"
.end annotation


# instance fields
.field inUse:Z

.field final synthetic this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;


# direct methods
.method constructor <init>(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;)V
    .locals 1

    .prologue
    .line 30
    iput-object p1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;->this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;->inUse:Z

    return-void
.end method


# virtual methods
.method public acquire()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    .line 33
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    .line 34
    :cond_0
    monitor-enter p0

    .line 36
    :cond_1
    :try_start_0
    iget-boolean v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;->inUse:Z

    if-nez v1, :cond_2

    .line 40
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;->inUse:Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    return-void

    .line 37
    :cond_2
    const-wide/16 v2, 0xa

    :try_start_2
    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V

    .line 38
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 42
    :catch_0
    move-exception v0

    .line 43
    .local v0, "ex":Ljava/lang/InterruptedException;
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V

    .line 44
    throw v0

    .line 34
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method

.method public declared-synchronized release()V
    .locals 1

    .prologue
    .line 49
    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;->inUse:Z

    .line 50
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    monitor-exit p0

    return-void

    .line 49
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
