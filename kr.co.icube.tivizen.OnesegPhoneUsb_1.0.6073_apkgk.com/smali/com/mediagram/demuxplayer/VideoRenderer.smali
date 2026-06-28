.class Lcom/mediagram/demuxplayer/VideoRenderer;
.super Lcom/mediagram/demuxplayer/GLES20VideoRenderer;
.source "VideoGLSurfaceView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;
    }
.end annotation


# instance fields
.field glview:Landroid/opengl/GLSurfaceView;

.field private mSurfaceCreated:Z


# direct methods
.method constructor <init>(Landroid/opengl/GLSurfaceView;)V
    .locals 1
    .param p1, "gv"    # Landroid/opengl/GLSurfaceView;

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->glview:Landroid/opengl/GLSurfaceView;

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->mSurfaceCreated:Z

    .line 44
    return-void
.end method


# virtual methods
.method public native NDKdemux([BII)V
.end method

.method public native NDKdemuxerGetAspectH()F
.end method

.method public native NDKdemuxerGetAspectW()F
.end method

.method public native NDKdemuxerGetHeight()I
.end method

.method public native NDKdemuxerGetSerial()I
.end method

.method public native NDKdemuxerGetWidth()I
.end method

.method public native NDKdemuxerStart(Ljava/lang/String;Z)V
.end method

.method public native NDKonSurfaceChanged(II)V
.end method

.method public native NDKonSurfaceCreated(Ljava/lang/String;)V
.end method

.method public native NDKonSurfaceDestroyed()V
.end method

.method public createReader()Lcom/mediagram/demuxplayer/YUVReader;
    .locals 1

    .prologue
    .line 104
    new-instance v0, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;

    invoke-direct {v0, p0, p0}, Lcom/mediagram/demuxplayer/VideoRenderer$DemuxerYUVReader;-><init>(Lcom/mediagram/demuxplayer/VideoRenderer;Lcom/mediagram/demuxplayer/VideoRenderer;)V

    return-object v0
.end method

.method demux([BII)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .prologue
    .line 167
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableDemux:Z

    if-nez v0, :cond_0

    .line 168
    invoke-virtual {p0, p1, p2, p3}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKdemux([BII)V

    .line 171
    :cond_0
    return-void
.end method

.method dumpView(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 122
    const-string v2, "DemuxPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Thread "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 123
    const-string v4, ", width = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 124
    const-string v4, ", height = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 125
    const-string v4, ", left = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 126
    const-string v4, ", right = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 127
    const-string v4, ", top = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 128
    const-string v4, ", bottom = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 122
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 131
    .local v1, "p":Landroid/view/ViewParent;
    if-eqz v1, :cond_0

    .line 132
    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/VideoRenderer;->toGroup(Landroid/view/ViewParent;)Landroid/view/ViewGroup;

    move-result-object v0

    .line 133
    .local v0, "g":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->dumpView(Landroid/view/View;)V

    .line 136
    .end local v0    # "g":Landroid/view/ViewGroup;
    :cond_0
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 161
    invoke-super {p0, p1}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    .line 164
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 1
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "w"    # I
    .param p3, "h"    # I

    .prologue
    .line 146
    invoke-super {p0, p1, p2, p3}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 149
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->glview:Landroid/opengl/GLSurfaceView;

    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->dumpView(Landroid/view/View;)V

    .line 151
    :cond_0
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isVideoEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    invoke-virtual {p0, p2, p3}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKonSurfaceChanged(II)V

    .line 153
    :cond_1
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isVideoEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->glview:Landroid/opengl/GLSurfaceView;

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableVideoStartStop:Z

    if-nez v0, :cond_2

    .line 154
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/VideoRenderer;->start()V

    .line 155
    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->mSurfaceCreated:Z

    .line 156
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 6
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 108
    invoke-super {p0, p1, p2}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 109
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 110
    .local v0, "sdcardDir":Ljava/lang/String;
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    .line 111
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Thread "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getId()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", VideoRenderer.onSurfaceCreated"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    :cond_0
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isVideoEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 113
    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKonSurfaceCreated(Ljava/lang/String;)V

    .line 114
    :cond_1
    return-void
.end method

.method public start()V
    .locals 2

    .prologue
    .line 139
    invoke-super {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->start()V

    .line 140
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/VideoRenderer;->resetViewport()V

    .line 141
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->USE_onVideoFrame:Z

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->glview:Landroid/opengl/GLSurfaceView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    .line 143
    :cond_0
    return-void
.end method

.method toGroup(Landroid/view/ViewParent;)Landroid/view/ViewGroup;
    .locals 3
    .param p1, "parent"    # Landroid/view/ViewParent;

    .prologue
    .line 116
    const/4 v1, 0x0

    .line 117
    .local v1, "g":Landroid/view/ViewGroup;
    :try_start_0
    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    :goto_0
    return-object v1

    .line 118
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method waitForSurfaceCreated()V
    .locals 4

    .prologue
    .line 173
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    .line 174
    const-string v1, "DemuxPlayer"

    const-string v2, "waitForSurfaceCreated()"

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    :cond_0
    const/16 v0, 0x3c

    .line 176
    .local v0, "retry":I
    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-lez v0, :cond_1

    iget-boolean v1, p0, Lcom/mediagram/demuxplayer/VideoRenderer;->mSurfaceCreated:Z

    if-eqz v1, :cond_3

    .line 179
    :cond_1
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_2

    .line 180
    if-lez v0, :cond_4

    .line 181
    const-string v1, "DemuxPlayer"

    const-string v2, "waitForSurfaceCreated() done"

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    :cond_2
    :goto_1
    return-void

    .line 177
    :cond_3
    const-wide/16 v2, 0x32

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0

    .line 183
    :cond_4
    const-string v1, "DemuxPlayer"

    const-string v2, "waitForSurfaceCreated() timeout"

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method
