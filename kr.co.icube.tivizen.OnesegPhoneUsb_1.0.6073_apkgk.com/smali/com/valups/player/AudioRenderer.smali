.class public Lcom/valups/player/AudioRenderer;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# static fields
.field static final TAG:Ljava/lang/String; = "AudioPlayer"


# instance fields
.field private m_ThreadPlay:Ljava/lang/Thread;

.field private m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

.field private m_bStarted:Z

.field private m_nBitsPerSample:I

.field private m_nChannels:I

.field private m_nSampleRate:I

.field private m_nSamplesPerFrame:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    iput-object v0, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    .line 337
    iput-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    .line 338
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/player/AudioRenderer;->m_bStarted:Z

    .line 339
    return-void
.end method


# virtual methods
.method public GetFormat(Lcom/valups/player/CFormatAudio;)Z
    .locals 1
    .param p1, "Format"    # Lcom/valups/player/CFormatAudio;

    .prologue
    .line 345
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nSampleRate:I

    iput v0, p1, Lcom/valups/player/CFormatAudio;->m_nSampleRate:I

    .line 346
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nChannels:I

    iput v0, p1, Lcom/valups/player/CFormatAudio;->m_nChannels:I

    .line 347
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nSamplesPerFrame:I

    iput v0, p1, Lcom/valups/player/CFormatAudio;->m_nSamplesPerFrame:I

    .line 348
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nBitsPerSample:I

    iput v0, p1, Lcom/valups/player/CFormatAudio;->m_nBitsPerSample:I

    .line 349
    const/4 v0, 0x1

    return v0
.end method

.method public Pause()Z
    .locals 2

    .prologue
    .line 431
    const-string v0, "AudioPlayer"

    const-string v1, "Pause()"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    if-eqz v0, :cond_0

    .line 434
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    invoke-virtual {v0}, Lcom/valups/player/AudioTrackPlayer;->Pause()Z

    move-result v0

    .line 436
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public SetFormat(IIII)Z
    .locals 1
    .param p1, "SampleRate"    # I
    .param p2, "Channels"    # I
    .param p3, "SamplesPerFrame"    # I
    .param p4, "BitsPerSample"    # I

    .prologue
    .line 354
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nSampleRate:I

    if-eq p1, v0, :cond_0

    .line 357
    iput p1, p0, Lcom/valups/player/AudioRenderer;->m_nSampleRate:I

    .line 360
    :cond_0
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nChannels:I

    if-eq p2, v0, :cond_1

    .line 363
    iput p2, p0, Lcom/valups/player/AudioRenderer;->m_nChannels:I

    .line 366
    :cond_1
    iget v0, p0, Lcom/valups/player/AudioRenderer;->m_nSamplesPerFrame:I

    if-eq p3, v0, :cond_2

    .line 369
    iput p3, p0, Lcom/valups/player/AudioRenderer;->m_nSamplesPerFrame:I

    .line 371
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method public Start()Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 376
    const-string v0, "AudioPlayer"

    const-string v1, "Start(+)"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    iget-boolean v0, p0, Lcom/valups/player/AudioRenderer;->m_bStarted:Z

    if-eqz v0, :cond_0

    .line 388
    :goto_0
    return v2

    .line 381
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/valups/player/AudioTrackPlayer;

    invoke-direct {v1, p0}, Lcom/valups/player/AudioTrackPlayer;-><init>(Lcom/valups/player/AudioRenderer;)V

    iput-object v1, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    .line 382
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 383
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 385
    iput-boolean v2, p0, Lcom/valups/player/AudioRenderer;->m_bStarted:Z

    .line 387
    const-string v0, "AudioPlayer"

    const-string v1, "Start(-)"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public Stop()Z
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 392
    const-string v0, "AudioPlayer"

    const-string v1, "Stop()<+>"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    iget-boolean v0, p0, Lcom/valups/player/AudioRenderer;->m_bStarted:Z

    if-nez v0, :cond_0

    .line 395
    const-string v0, "AudioPlayer"

    const-string v1, "Stop()<-> already stopped "

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    :goto_0
    return v2

    .line 400
    :cond_0
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    if-eqz v0, :cond_1

    .line 402
    const-string v0, "AudioPlayer"

    const-string v1, "Stop() stop track player.  "

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    invoke-virtual {v0}, Lcom/valups/player/AudioTrackPlayer;->Stop()Z

    .line 406
    :cond_1
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    if-eqz v0, :cond_2

    .line 408
    const-string v0, "AudioPlayer"

    const-string v1, "Stop() stop track thread  "

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    :try_start_0
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 415
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    if-eqz v0, :cond_3

    .line 417
    const-string v0, "AudioPlayer"

    const-string v1, "Stop() release track player.  "

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    iget-object v0, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    invoke-virtual {v0}, Lcom/valups/player/AudioTrackPlayer;->Release()Z

    .line 421
    :cond_3
    iput-object v3, p0, Lcom/valups/player/AudioRenderer;->m_TrackPlayer:Lcom/valups/player/AudioTrackPlayer;

    .line 422
    iput-object v3, p0, Lcom/valups/player/AudioRenderer;->m_ThreadPlay:Ljava/lang/Thread;

    .line 424
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/player/AudioRenderer;->m_bStarted:Z

    .line 426
    const-string v0, "AudioPlayer"

    const-string v1, "Stop()<-> "

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 410
    :catch_0
    move-exception v0

    goto :goto_1
.end method
