.class public Lcom/mediagram/demuxplayer/MediagramNativePlayer;
.super Lcom/mediagram/demuxplayer/VideoGLSurfaceView;
.source "MediagramNativePlayer.java"


# static fields
.field public static final AR_FIT_TO_16v9:I = 0x2

.field public static final AR_FIT_TO_4v3:I = 0x1

.field public static final AR_FIT_TO_AUTO_DETECTED:I = 0x0

.field public static final AUDIO_BOTH:I = 0x2

.field public static final AUDIO_MAIN:I = 0x0

.field public static final AUDIO_SUB:I = 0x1

.field static singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;


# instance fields
.field callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

.field tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

.field tc:Lcom/mediagram/demuxplayer/TSConsumer;

.field tct:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 379
    invoke-direct {p0, p1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 380
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->construct()V

    .line 381
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 384
    invoke-direct {p0, p1, p2}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 385
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->construct()V

    .line 386
    return-void
.end method

.method private native NDKend()V
.end method

.method private native NDKgetAirTime()J
.end method

.method private native NDKgetRemoteKeyID()I
.end method

.method private static native NDKgetVersion()Ljava/lang/String;
.end method

.method private native NDKpause(Z)V
.end method

.method private native NDKresetClock()V
.end method

.method private native NDKrestart()V
.end method

.method private native NDKselectAspectRatio(I)V
.end method

.method private native NDKselectAudio(I)V
.end method

.method private static native NDKsetPackageName(Ljava/lang/String;)V
.end method

.method private static native NDKsetStoragePath(Ljava/lang/String;)I
.end method

.method private native NDKstart()V
.end method

.method private static native NDKtune(I)V
.end method

.method private native NDKupdateEPG()V
.end method

.method private cleanUp()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 282
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    .line 283
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tc:Lcom/mediagram/demuxplayer/TSConsumer;

    .line 284
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tct:Ljava/lang/Thread;

    .line 285
    iput-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    .line 286
    return-void
.end method

.method private construct()V
    .locals 4

    .prologue
    .line 363
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKsetPackageName(Ljava/lang/String;)V

    .line 364
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->writeTSqueues:Z

    if-eqz v0, :cond_0

    .line 365
    new-instance v0, Lcom/mediagram/demuxplayer/TSBufferManager;

    const/16 v1, 0x7580

    const/16 v2, 0x40

    invoke-direct {v0, v1, v2}, Lcom/mediagram/demuxplayer/TSBufferManager;-><init>(II)V

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    .line 366
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mediagram/demuxplayer/TSConsumer;

    iget-object v2, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    iget-object v3, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-direct {v1, v2, v3}, Lcom/mediagram/demuxplayer/TSConsumer;-><init>(Lcom/mediagram/demuxplayer/TSBufferManager;Lcom/mediagram/demuxplayer/VideoRenderer;)V

    iput-object v1, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tc:Lcom/mediagram/demuxplayer/TSConsumer;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tct:Ljava/lang/Thread;

    .line 367
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tct:Ljava/lang/Thread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 368
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tct:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 370
    :cond_0
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v0, :cond_1

    .line 371
    new-instance v0, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;

    invoke-direct {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;-><init>()V

    invoke-virtual {p0, v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->setCallbacks(Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;)V

    .line 375
    :cond_1
    sput-object p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    .line 376
    return-void
.end method

.method public static getAirTime()J
    .locals 2

    .prologue
    .line 334
    sget-object v0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    if-eqz v0, :cond_0

    .line 335
    sget-object v0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-direct {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKgetAirTime()J

    move-result-wide v0

    .line 336
    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    goto :goto_0
.end method

.method public static getRemoteKeyID()I
    .locals 1

    .prologue
    .line 345
    sget-object v0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-direct {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKgetRemoteKeyID()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 643
    invoke-static {}, Lcom/mediagram/demuxplayer/Version;->getVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static setStoragePath(Ljava/lang/String;)I
    .locals 1
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 354
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->load()V

    .line 355
    invoke-static {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKsetStoragePath(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static tune(I)V
    .locals 0
    .param p0, "frequency"    # I

    .prologue
    .line 349
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->load()V

    .line 350
    invoke-static {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKtune(I)V

    .line 351
    return-void
.end method

.method public static updateEPG()V
    .locals 1

    .prologue
    .line 340
    sget-object v0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    if-eqz v0, :cond_0

    .line 341
    sget-object v0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->singleton:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-direct {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKupdateEPG()V

    .line 342
    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .prologue
    .line 535
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v0, :cond_5

    .line 536
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tc:Lcom/mediagram/demuxplayer/TSConsumer;

    if-eqz v0, :cond_2

    .line 537
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 538
    const-string v0, "MediagramNativePlayer"

    const-string v1, "call tc.stop()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    :cond_0
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tc:Lcom/mediagram/demuxplayer/TSConsumer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/TSConsumer;->stop()V

    .line 540
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_1

    .line 541
    const-string v0, "MediagramNativePlayer"

    const-string v1, "call tct.join()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    :cond_1
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tct:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 544
    :try_start_0
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tct:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 548
    :cond_2
    :goto_0
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_3

    .line 549
    const-string v0, "MediagramNativePlayer"

    const-string v1, "super.stop()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    :cond_3
    invoke-super {p0}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->stop()V

    .line 551
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_4

    .line 552
    const-string v0, "MediagramNativePlayer"

    const-string v1, "NDKend()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    :cond_4
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKend()V

    .line 554
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_5

    .line 555
    const-string v0, "MediagramNativePlayer"

    const-string v1, "close() done"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    :cond_5
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->cleanUp()V

    .line 558
    return-void

    .line 545
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .prologue
    .line 289
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 290
    const-string v0, "MediagramNativePlayer"

    const-string v1, "finalize"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->cleanUp()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 296
    return-void

    .line 293
    :catchall_0
    move-exception v0

    .line 294
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 295
    throw v0
.end method

.method public init()V
    .locals 2

    .prologue
    .line 506
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 507
    const-string v0, "MediagramNativePlayer"

    const-string v1, "init()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    :cond_0
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v0, :cond_1

    .line 509
    invoke-super {p0}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->init()V

    .line 510
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->invalidate()V

    .line 512
    :cond_1
    return-void
.end method

.method public isPlaying()Z
    .locals 1

    .prologue
    .line 639
    const/4 v0, 0x0

    return v0
.end method

.method public onAudioStartStreaming()V
    .locals 1

    .prologue
    .line 414
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 415
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onAudioStartStreaming()V

    .line 416
    :cond_0
    return-void
.end method

.method public onAudioStopStreaming()V
    .locals 1

    .prologue
    .line 419
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 420
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onAudioStopStreaming()V

    .line 421
    :cond_0
    return-void
.end method

.method public onBufferingUpdate(I)V
    .locals 1
    .param p1, "param"    # I

    .prologue
    .line 454
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 455
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onBufferingUpdate(I)V

    .line 456
    :cond_0
    return-void
.end method

.method public onCaptionShow(J[B)V
    .locals 1
    .param p1, "pts"    # J
    .param p3, "encodedCaption"    # [B

    .prologue
    .line 399
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 400
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1, p2, p3}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onCaptionShow(J[B)V

    .line 401
    :cond_0
    return-void
.end method

.method public onEPGReady()V
    .locals 1

    .prologue
    .line 429
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 430
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onEPGReady()V

    .line 431
    :cond_0
    return-void
.end method

.method public onError(I)V
    .locals 1
    .param p1, "param"    # I

    .prologue
    .line 459
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 460
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onError(I)V

    .line 461
    :cond_0
    return-void
.end method

.method public onNetworkName([B)V
    .locals 1
    .param p1, "networkName"    # [B

    .prologue
    .line 439
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 440
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onNetworkName([B)V

    .line 441
    :cond_0
    return-void
.end method

.method public onServiceName([BI)V
    .locals 1
    .param p1, "serviceName"    # [B
    .param p2, "remoteKeyID"    # I

    .prologue
    .line 434
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 435
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1, p2}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onServiceName([BI)V

    .line 436
    :cond_0
    return-void
.end method

.method public onSurfaceChanged()V
    .locals 1

    .prologue
    .line 464
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 465
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onSurfaceChanged()V

    .line 466
    :cond_0
    return-void
.end method

.method public onTimeLooped()V
    .locals 1

    .prologue
    .line 424
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 425
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onTimeLooped()V

    .line 426
    :cond_0
    return-void
.end method

.method public onVideoAspectRatioChanged(I)V
    .locals 1
    .param p1, "param"    # I

    .prologue
    .line 444
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 445
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onVideoAspectRatioChanged(I)V

    .line 446
    :cond_0
    return-void
.end method

.method public onVideoFrame()V
    .locals 2

    .prologue
    .line 470
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 471
    const-string v0, "MediagramNativePlayer"

    const-string v1, "onVideoFrame()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    :cond_0
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->USE_onVideoFrame:Z

    if-eqz v0, :cond_1

    .line 475
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->requestRender()V

    .line 476
    :cond_1
    return-void
.end method

.method public onVideoSizeChanged(I)V
    .locals 1
    .param p1, "param"    # I

    .prologue
    .line 449
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 450
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onVideoSizeChanged(I)V

    .line 451
    :cond_0
    return-void
.end method

.method public onVideoStartStreaming()V
    .locals 1

    .prologue
    .line 404
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 405
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onVideoStartStreaming()V

    .line 406
    :cond_0
    return-void
.end method

.method public onVideoStopStreaming()V
    .locals 1

    .prologue
    .line 409
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    if-eqz v0, :cond_0

    .line 410
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    invoke-interface {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;->onVideoStopStreaming()V

    .line 411
    :cond_0
    return-void
.end method

.method public open(Ljava/lang/String;)I
    .locals 2
    .param p1, "file"    # Ljava/lang/String;

    .prologue
    .line 527
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 528
    const-string v0, "MediagramNativePlayer"

    const-string v1, "open()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public pause()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 597
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 598
    const-string v0, "MediagramNativePlayer"

    const-string v1, "pause()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    :cond_0
    invoke-direct {p0, v2}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKpause(Z)V

    .line 601
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    if-eqz v0, :cond_1

    .line 602
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    invoke-virtual {v0, v2}, Lcom/mediagram/demuxplayer/AudioRenderer;->pause(Z)V

    .line 603
    :cond_1
    return-void
.end method

.method public play(DIII)I
    .locals 2
    .param p1, "start"    # D
    .param p3, "ast"    # I
    .param p4, "vst"    # I
    .param p5, "sst"    # I

    .prologue
    .line 561
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 562
    const-string v0, "MediagramNativePlayer"

    const-string v1, "play()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    :cond_0
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKstart()V

    .line 564
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->start()V

    .line 565
    const/4 v0, 0x0

    return v0
.end method

.method public resetAudio()V
    .locals 1

    .prologue
    .line 628
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    if-eqz v0, :cond_0

    .line 629
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/AudioRenderer;->reset()V

    .line 630
    :cond_0
    return-void
.end method

.method public resetClock()V
    .locals 2

    .prologue
    .line 622
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 623
    const-string v0, "MediagramNativePlayer"

    const-string v1, "resetClock()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 624
    :cond_0
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKresetClock()V

    .line 625
    return-void
.end method

.method public restart()V
    .locals 2

    .prologue
    .line 616
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 617
    const-string v0, "MediagramNativePlayer"

    const-string v1, "restart()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    :cond_0
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKrestart()V

    .line 619
    return-void
.end method

.method public resume()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 606
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 607
    const-string v0, "MediagramNativePlayer"

    const-string v1, "resume()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    :cond_0
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    if-eqz v0, :cond_1

    .line 609
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->audioRenderer:Lcom/mediagram/demuxplayer/AudioRenderer;

    invoke-virtual {v0, v2}, Lcom/mediagram/demuxplayer/AudioRenderer;->pause(Z)V

    .line 610
    :cond_1
    invoke-direct {p0, v2}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKpause(Z)V

    .line 611
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->resetViewport()V

    .line 613
    return-void
.end method

.method public selectAspectRatio(I)V
    .locals 3
    .param p1, "fitMode"    # I

    .prologue
    .line 496
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 497
    const-string v0, "MediagramNativePlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "selectAspectRatio("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 498
    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 497
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    :cond_0
    invoke-direct {p0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKselectAspectRatio(I)V

    .line 500
    return-void
.end method

.method public selectAudio(I)V
    .locals 3
    .param p1, "whichAudio"    # I

    .prologue
    .line 482
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 483
    const-string v0, "MediagramNativePlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "selectAudio("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    :cond_0
    invoke-direct {p0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->NDKselectAudio(I)V

    .line 485
    return-void
.end method

.method public setCallbacks(Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;)V
    .locals 0
    .param p1, "cb"    # Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    .prologue
    .line 389
    iput-object p1, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->callbacks:Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;

    .line 390
    return-void
.end method

.method public setVideoMode(I)I
    .locals 2
    .param p1, "mode"    # I

    .prologue
    .line 633
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 634
    const-string v0, "MediagramNativePlayer"

    const-string v1, "setVideoMode()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 635
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public start()V
    .locals 0

    .prologue
    .line 589
    invoke-virtual {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->init()V

    .line 590
    return-void
.end method

.method public startAudioTrack(I)V
    .locals 5
    .param p1, "intParam"    # I

    .prologue
    const v3, 0xffff

    .line 517
    and-int v0, p1, v3

    .line 518
    .local v0, "rate":I
    shr-int/lit8 v2, p1, 0x10

    and-int v1, v2, v3

    .line 519
    .local v1, "samples":I
    sget-boolean v2, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v2, :cond_0

    .line 520
    const-string v2, "MediagramNativePlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startAudioTrack("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 521
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 520
    invoke-static {v2, v3}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    :cond_0
    sget-boolean v2, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v2, :cond_1

    .line 523
    invoke-super {p0, v0, v1}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->startAudioTrack(II)V

    .line 524
    :cond_1
    return-void
.end method

.method public stop()V
    .locals 0

    .prologue
    .line 593
    invoke-super {p0}, Lcom/mediagram/demuxplayer/VideoGLSurfaceView;->stop()V

    .line 594
    return-void
.end method

.method public waitForPlayerCreated()V
    .locals 1

    .prologue
    .line 359
    iget-object v0, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/VideoRenderer;->waitForSurfaceCreated()V

    .line 360
    return-void
.end method

.method public writeTS([BII)I
    .locals 3
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .prologue
    .line 572
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v1, :cond_0

    .line 573
    iget-object v1, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    if-eqz v1, :cond_2

    .line 574
    iget-object v1, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/TSBufferManager;->acquire()Lcom/mediagram/demuxplayer/TSBuffer;

    move-result-object v0

    .line 575
    .local v0, "tb":Lcom/mediagram/demuxplayer/TSBuffer;
    if-eqz v0, :cond_1

    .line 576
    invoke-virtual {v0, p1, p2, p3}, Lcom/mediagram/demuxplayer/TSBuffer;->put([BII)V

    .line 577
    iget-object v1, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tbm:Lcom/mediagram/demuxplayer/TSBufferManager;

    invoke-virtual {v1, v0}, Lcom/mediagram/demuxplayer/TSBufferManager;->enqueue(Lcom/mediagram/demuxplayer/TSBuffer;)V

    .line 584
    .end local v0    # "tb":Lcom/mediagram/demuxplayer/TSBuffer;
    :cond_0
    :goto_0
    return p3

    .line 578
    .restart local v0    # "tb":Lcom/mediagram/demuxplayer/TSBuffer;
    :cond_1
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    .line 579
    const-string v1, "MediagramNativePlayer"

    .line 580
    const-string v2, "writeTS() failed to acquire buffer"

    .line 579
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 582
    .end local v0    # "tb":Lcom/mediagram/demuxplayer/TSBuffer;
    :cond_2
    iget-object v1, p0, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->videoRenderer:Lcom/mediagram/demuxplayer/VideoRenderer;

    invoke-virtual {v1, p1, p2, p3}, Lcom/mediagram/demuxplayer/VideoRenderer;->demux([BII)V

    goto :goto_0
.end method
