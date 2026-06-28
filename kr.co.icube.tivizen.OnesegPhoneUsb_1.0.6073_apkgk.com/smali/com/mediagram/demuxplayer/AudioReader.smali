.class Lcom/mediagram/demuxplayer/AudioReader;
.super Ljava/lang/Object;
.source "AudioRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private pbm:Lcom/mediagram/demuxplayer/PCMBufferManager;

.field private stopped:Z


# direct methods
.method constructor <init>(Lcom/mediagram/demuxplayer/PCMBufferManager;)V
    .locals 1
    .param p1, "m"    # Lcom/mediagram/demuxplayer/PCMBufferManager;

    .prologue
    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/AudioReader;->stopped:Z

    .line 96
    iput-object p1, p0, Lcom/mediagram/demuxplayer/AudioReader;->pbm:Lcom/mediagram/demuxplayer/PCMBufferManager;

    return-void
.end method

.method private native JNIinitPCM()V
.end method

.method private native JNIreadPCM([SII)I
.end method

.method private native JNItermPCM()V
.end method


# virtual methods
.method protected readPCM(Lcom/mediagram/demuxplayer/PCMBuffer;)I
    .locals 6
    .param p1, "pb"    # Lcom/mediagram/demuxplayer/PCMBuffer;

    .prologue
    .line 57
    const/4 v2, 0x0

    .line 59
    .local v2, "samplesRead":I
    :goto_0
    :try_start_0
    iget-boolean v3, p0, Lcom/mediagram/demuxplayer/AudioReader;->stopped:Z

    if-nez v3, :cond_0

    iget-object v3, p1, Lcom/mediagram/demuxplayer/PCMBuffer;->data:[S

    array-length v3, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-lt v2, v3, :cond_2

    .line 74
    :cond_0
    :goto_1
    iput v2, p1, Lcom/mediagram/demuxplayer/PCMBuffer;->count:I

    .line 76
    iget-boolean v3, p0, Lcom/mediagram/demuxplayer/AudioReader;->stopped:Z

    if-eqz v3, :cond_1

    const/4 v2, 0x0

    .end local v2    # "samplesRead":I
    :cond_1
    return v2

    .line 60
    .restart local v2    # "samplesRead":I
    :cond_2
    :try_start_1
    iget-object v3, p1, Lcom/mediagram/demuxplayer/PCMBuffer;->data:[S

    iget-object v4, p1, Lcom/mediagram/demuxplayer/PCMBuffer;->data:[S

    array-length v4, v4

    sub-int/2addr v4, v2

    invoke-direct {p0, v3, v2, v4}, Lcom/mediagram/demuxplayer/AudioReader;->JNIreadPCM([SII)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result v1

    .line 61
    .local v1, "n":I
    if-lez v1, :cond_3

    .line 62
    add-int/2addr v2, v1

    .line 64
    goto :goto_0

    :cond_3
    if-nez v1, :cond_4

    .line 65
    const-wide/16 v4, 0x32

    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_0
    move-exception v3

    goto :goto_0

    .line 67
    :cond_4
    const/4 v2, -0x1

    .line 68
    goto :goto_1

    .line 71
    .end local v1    # "n":I
    :catch_1
    move-exception v0

    .line 72
    .local v0, "e":Ljava/lang/Exception;
    const-string v3, "DemuxPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "### readPCM(): "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method public run()V
    .locals 4

    .prologue
    .line 79
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/AudioReader;->JNIinitPCM()V

    .line 80
    :goto_0
    iget-boolean v1, p0, Lcom/mediagram/demuxplayer/AudioReader;->stopped:Z

    if-eqz v1, :cond_0

    .line 90
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/AudioReader;->JNItermPCM()V

    .line 91
    return-void

    .line 81
    :cond_0
    iget-object v1, p0, Lcom/mediagram/demuxplayer/AudioReader;->pbm:Lcom/mediagram/demuxplayer/PCMBufferManager;

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/PCMBufferManager;->acquire()Lcom/mediagram/demuxplayer/PCMBuffer;

    move-result-object v0

    .line 82
    .local v0, "pb":Lcom/mediagram/demuxplayer/PCMBuffer;
    if-eqz v0, :cond_1

    .line 83
    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/AudioReader;->readPCM(Lcom/mediagram/demuxplayer/PCMBuffer;)I

    move-result v1

    if-eqz v1, :cond_2

    .line 84
    iget-object v1, p0, Lcom/mediagram/demuxplayer/AudioReader;->pbm:Lcom/mediagram/demuxplayer/PCMBufferManager;

    invoke-virtual {v1, v0}, Lcom/mediagram/demuxplayer/PCMBufferManager;->enqueue(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    .line 88
    :cond_1
    :goto_1
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0

    .line 86
    :cond_2
    iget-object v1, p0, Lcom/mediagram/demuxplayer/AudioReader;->pbm:Lcom/mediagram/demuxplayer/PCMBufferManager;

    invoke-virtual {v1, v0}, Lcom/mediagram/demuxplayer/PCMBufferManager;->release(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    goto :goto_1
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 94
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/AudioReader;->stopped:Z

    .line 95
    return-void
.end method
