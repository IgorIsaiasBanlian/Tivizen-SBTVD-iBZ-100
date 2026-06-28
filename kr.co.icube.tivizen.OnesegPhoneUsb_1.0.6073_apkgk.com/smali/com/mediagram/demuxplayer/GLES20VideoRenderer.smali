.class abstract Lcom/mediagram/demuxplayer/GLES20VideoRenderer;
.super Lcom/mediagram/demuxplayer/MgGLYUVShader;
.source "GLES20VideoRenderer.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;
.implements Lcom/mediagram/demuxplayer/YUVReaderOwner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;,
        Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;
    }
.end annotation


# instance fields
.field private defaultAspectH:F

.field private defaultAspectW:F

.field private final doAR:Z

.field private lastSerial:I

.field protected mReader:Lcom/mediagram/demuxplayer/YUVReader;

.field private mReaderMutex:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;

.field private stopped:Z

.field protected surfaceHeight:I

.field protected surfaceWidth:I

.field private yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;


# direct methods
.method public constructor <init>()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 82
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MgGLYUVShader;-><init>()V

    .line 24
    iput v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceWidth:I

    iput v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceHeight:I

    .line 25
    const/high16 v0, 0x41800000    # 16.0f

    iput v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->defaultAspectW:F

    .line 26
    const/high16 v0, 0x41100000    # 9.0f

    iput v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->defaultAspectH:F

    .line 27
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    .line 28
    iput-boolean v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    .line 53
    iput-boolean v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->doAR:Z

    .line 54
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->mReaderMutex:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$Mutex;

    .line 79
    new-instance v0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-direct {v0, p0, p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;-><init>(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;Lcom/mediagram/demuxplayer/YUVReaderOwner;)V

    iput-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    .line 83
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 84
    const-string v0, "DemuxPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 85
    const-string v2, ", GLES20VideoRenderer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 84
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    :cond_0
    return-void
.end method

.method static synthetic access$0(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;)F
    .locals 1

    .prologue
    .line 25
    iget v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->defaultAspectW:F

    return v0
.end method

.method static synthetic access$1(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;)F
    .locals 1

    .prologue
    .line 26
    iget v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->defaultAspectH:F

    return v0
.end method


# virtual methods
.method public acquire()Lcom/mediagram/demuxplayer/YUVReader;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->mReader:Lcom/mediagram/demuxplayer/YUVReader;

    return-object v0
.end method

.method public abstract createReader()Lcom/mediagram/demuxplayer/YUVReader;
.end method

.method drawFrame()V
    .locals 1

    .prologue
    .line 194
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    if-eqz v0, :cond_0

    .line 195
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->NDKlockYUV(Z)V

    .line 196
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->updateViewport()V

    .line 197
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-super {p0, v0}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->drawFrame(Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;)V

    .line 198
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->NDKlockYUV(Z)V

    .line 200
    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 4

    .prologue
    .line 203
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 204
    const-string v0, "DemuxPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", GLES20VideoRenderer.onDestroy()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    :cond_0
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stop()V

    .line 206
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_1

    .line 207
    const-string v0, "DemuxPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Thread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", GLES20VideoRenderer.onDestroy() done"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    :cond_1
    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 4
    .param p1, "glUnused"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 160
    sget-boolean v2, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->USE_onVideoFrame:Z

    if-eqz v2, :cond_5

    .line 161
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .line 162
    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->readIf()Z

    .line 164
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->release()V

    .line 166
    :cond_0
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->drawFrame()V

    .line 192
    .end local v0    # "reader":Lcom/mediagram/demuxplayer/YUVReader;
    :cond_1
    :goto_0
    return-void

    .line 178
    :cond_2
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .line 179
    .restart local v0    # "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_3

    .line 180
    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->read()Z

    .line 181
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->release()V

    .line 183
    :cond_3
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->getSerial()I

    move-result v1

    .line 184
    .local v1, "serial":I
    iget v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    if-eq v2, v1, :cond_4

    .line 185
    iput v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    .line 190
    .end local v0    # "reader":Lcom/mediagram/demuxplayer/YUVReader;
    .end local v1    # "serial":I
    :goto_1
    iget-boolean v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    if-nez v2, :cond_1

    iget v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceWidth:I

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceHeight:I

    if-eqz v2, :cond_1

    .line 191
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->drawFrame()V

    goto :goto_0

    .line 188
    .restart local v0    # "reader":Lcom/mediagram/demuxplayer/YUVReader;
    .restart local v1    # "serial":I
    :cond_4
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    .end local v0    # "reader":Lcom/mediagram/demuxplayer/YUVReader;
    .end local v1    # "serial":I
    :cond_5
    :goto_2
    iget-boolean v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    if-eqz v2, :cond_2

    goto :goto_1

    .line 188
    .restart local v0    # "reader":Lcom/mediagram/demuxplayer/YUVReader;
    .restart local v1    # "serial":I
    :catch_0
    move-exception v2

    goto :goto_2
.end method

.method public onDrawFrame_XXX(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 2
    .param p1, "glUnused"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 134
    iget-object v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->getSerial()I

    move-result v0

    .line 135
    .local v0, "serial":I
    iget v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    if-eq v1, v0, :cond_0

    .line 136
    iput v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    .line 137
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->updateViewport()V

    .line 138
    iget-object v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-super {p0, v1}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->drawFrame(Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;)V

    .line 141
    :cond_0
    return-void
.end method

.method public onDrawFrame_ok(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 4
    .param p1, "glUnused"    # Ljavax/microedition/khronos/opengles/GL10;

    .prologue
    .line 143
    :goto_0
    iget-boolean v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    if-eqz v2, :cond_1

    .line 156
    :goto_1
    iget-boolean v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    if-nez v2, :cond_0

    .line 157
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->drawFrame()V

    .line 158
    :cond_0
    return-void

    .line 144
    :cond_1
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .line 145
    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_2

    .line 146
    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->read()Z

    .line 147
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->release()V

    .line 149
    :cond_2
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-virtual {v2}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->getSerial()I

    move-result v1

    .line 150
    .local v1, "serial":I
    iget v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    if-eq v2, v1, :cond_3

    .line 151
    iput v1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->lastSerial:I

    goto :goto_1

    .line 154
    :cond_3
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 6
    .param p1, "glUnused"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .prologue
    .line 117
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->NDKlockYUV(Z)V

    .line 118
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .line 119
    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->read()Z

    .line 121
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->release()V

    .line 123
    :cond_0
    iput p2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceWidth:I

    .line 124
    iput p3, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceHeight:I

    .line 125
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_1

    .line 126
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

    .line 127
    const-string v3, ", GLES20VideoRenderer.onSurfaceChanged: width="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 128
    const-string v3, ", height="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 126
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    :cond_1
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->updateViewport()V

    .line 130
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->NDKlockYUV(Z)V

    .line 131
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0
    .param p1, "glUnused"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .prologue
    .line 106
    invoke-super {p0, p1, p2}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 107
    return-void
.end method

.method public release()V
    .locals 0

    .prologue
    .line 63
    return-void
.end method

.method public start()V
    .locals 1

    .prologue
    .line 89
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->mReader:Lcom/mediagram/demuxplayer/YUVReader;

    if-nez v0, :cond_0

    .line 90
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->createReader()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    iput-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->mReader:Lcom/mediagram/demuxplayer/YUVReader;

    .line 94
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    .line 96
    return-void
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 98
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->stopped:Z

    .line 99
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    .line 102
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->mReader:Lcom/mediagram/demuxplayer/YUVReader;

    .line 103
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->release()V

    .line 104
    return-void
.end method

.method public updateViewport()V
    .locals 1

    .prologue
    .line 112
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    if-eqz v0, :cond_0

    .line 113
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->yuv:Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;

    invoke-super {p0, v0}, Lcom/mediagram/demuxplayer/MgGLYUVShader;->updateViewport(Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;)V

    .line 114
    :cond_0
    return-void
.end method
