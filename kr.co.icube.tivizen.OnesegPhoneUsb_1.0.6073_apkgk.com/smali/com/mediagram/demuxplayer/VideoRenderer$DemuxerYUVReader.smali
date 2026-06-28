.class Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;
.super Lcom/mediagram/demuxplayer/YUVReader;
.source "VideoGLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediagram/demuxplayer/VideoRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DemuxerYUVReader"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

.field videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;


# direct methods
.method constructor <init>(Lcom/mediagram/demuxplayer/VideoRenderer;Lcom/mediagram/demuxplayer/VideoRenderer;)V
    .locals 2
    .param p2, "r"    # Lcom/mediagram/demuxplayer/VideoRenderer;

    .prologue
    .line 49
    iput-object p1, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-direct {p0}, Lcom/mediagram/demuxplayer/YUVReader;-><init>()V

    .line 50
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    const/16 v1, 0xc9

    if-ne v0, v1, :cond_0

    .line 51
    const/high16 v0, 0x40800000    # 4.0f

    iput v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mAspectW:F

    .line 52
    const/high16 v0, 0x40400000    # 3.0f

    iput v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mAspectH:F

    .line 54
    :cond_0
    iput-object p2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    .line 55
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isVideoEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 56
    const-string v1, ""

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v1, v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerStart(Ljava/lang/String;Z)V

    .line 57
    :cond_1
    return-void

    .line 56
    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method read()Z
    .locals 6

    .prologue
    .line 66
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetSerial()I

    move-result v2

    iput v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mSerial:I

    .line 67
    iget v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mWidth:I

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mHeight:I

    if-nez v2, :cond_1

    .line 68
    :cond_0
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetWidth()I

    move-result v2

    iput v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mWidth:I

    .line 69
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetHeight()I

    move-result v2

    iput v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mHeight:I

    .line 81
    :cond_1
    iget v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mWidth:I

    if-eqz v2, :cond_4

    iget v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mHeight:I

    if-eqz v2, :cond_4

    .line 82
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetWidth()I

    move-result v1

    .line 83
    .local v1, "w":I
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetHeight()I

    move-result v0

    .line 84
    .local v0, "h":I
    iget v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mWidth:I

    if-ne v1, v2, :cond_2

    iget v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mHeight:I

    if-eq v0, v2, :cond_3

    .line 85
    :cond_2
    sget-boolean v2, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v2, :cond_3

    .line 86
    const-string v2, "DemuxPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Thread "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 88
    const-string v4, ", ### DemuxerYUVReader.read() : mWidth = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 89
    const-string v4, ", mHeight = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 86
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    :cond_3
    iput v1, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mWidth:I

    .line 91
    iput v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mHeight:I

    .line 93
    .end local v0    # "h":I
    .end local v1    # "w":I
    :cond_4
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetAspectW()F

    move-result v2

    iput v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mAspectW:F

    .line 94
    iget-object v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->this$0:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemuxerGetAspectH()F

    move-result v2

    iput v2, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mAspectH:F

    .line 95
    const/4 v2, 0x1

    return v2
.end method

.method readIf()Z
    .locals 1

    .prologue
    .line 61
    iget v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mWidth:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->mHeight:I

    if-nez v0, :cond_1

    .line 62
    :cond_0
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;->read()Z

    move-result v0

    .line 63
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method
