.class public Lcom/mediagram/demuxplayer/VideoGLSurfaceView;
.super Landroid/opengl/GLSurfaceView;
.source "VideoGLSurfaceView.java"


# instance fields
.field art:Ljava/lang/Thread;

.field audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

.field videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 194
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 195
    invoke-virtual {p0, p1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->initView(Landroid/content/Context;)V

    .line 196
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 199
    invoke-direct {p0, p1, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 200
    invoke-virtual {p0, p1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->initView(Landroid/content/Context;)V

    .line 201
    return-void
.end method


# virtual methods
.method init()V
    .locals 0

    .prologue
    .line 253
    return-void
.end method

.method public initView(Landroid/content/Context;)V
    .locals 4
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 204
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    .line 206
    const-string v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 207
    .local v0, "disp":Landroid/view/Display;
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Display: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " x "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    .end local v0    # "disp":Landroid/view/Display;
    :cond_0
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->setEGLContextClientVersion(I)V

    .line 210
    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->setDebugFlags(I)V

    .line 212
    new-instance v1, Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-direct {v1, p0}, Lcom/mediagram/demuxplayer/VideoRenderer;-><init>(Landroid/opengl/GLSurfaceView;)V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 214
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->setRenderMode(I)V

    .line 216
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_1

    .line 217
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VERSION.RELEASE: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VERSION.SDK: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isAudioEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    if-nez v1, :cond_1

    .line 221
    const-string v1, "DemuxPlayer"

    const-string v2, "Has native audio (OpenSL)"

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    :cond_1
    return-void
.end method

.method onDestroy()V
    .locals 0

    .prologue
    .line 226
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->stop()V

    .line 227
    return-void
.end method

.method startAudioTrack(II)V
    .locals 3
    .param p1, "rate"    # I
    .param p2, "samples"    # I

    .prologue
    .line 257
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isAudioEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    if-eqz v0, :cond_1

    .line 258
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/AudioRenderer;->stop()V

    .line 260
    :try_start_0
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->art:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 262
    :cond_0
    :goto_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mediagram/demuxplayer/AudioRenderer;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2, p2}, Lcom/mediagram/demuxplayer/AudioRenderer;-><init>(III)V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->art:Ljava/lang/Thread;

    .line 263
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->art:Ljava/lang/Thread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 264
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->art:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 266
    :cond_1
    return-void

    .line 260
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method stop()V
    .locals 1

    .prologue
    .line 229
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isVideoEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableVideoStartStop:Z

    if-nez v0, :cond_0

    .line 230
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->setRenderMode(I)V

    .line 231
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->stop()V

    .line 232
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->NDKonSurfaceDestroyed()V

    .line 234
    :cond_0
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->isAudioEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    if-eqz v0, :cond_1

    .line 235
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    if-eqz v0, :cond_1

    .line 236
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/AudioRenderer;->stop()V

    .line 237
    :try_start_0
    iget-object v0, p0, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->art:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :cond_1
    :goto_0
    return-void

    .line 237
    :catch_0
    move-exception v0

    goto :goto_0
.end method
