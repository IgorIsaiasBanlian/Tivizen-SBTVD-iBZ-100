.class Lcom/valups/player/AudioTrackPlayer;
.super Ljava/lang/Object;
.source "AudioRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static final TAG:Ljava/lang/String; = "AudioPlayer"


# instance fields
.field private m_AudioBuffer:Lcom/valups/player/PCMBuffer;

.field private m_AudioRender:Lcom/valups/player/AudioRenderer;

.field private m_AudioTrack:Landroid/media/AudioTrack;

.field private m_FormatAudio:Lcom/valups/player/CFormatAudio;

.field private m_PositionUpdateListener:Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;

.field private m_bPlaying:Z

.field private m_nBufferSizeInByte:I

.field private m_nByteAlign:I

.field private m_nFeedSampleTolerance:I

.field private m_nFeedSamples:I

.field private m_nMimumSleep:J

.field private m_nOneFrameTime:J

.field private m_nSampleBuffering:I


# direct methods
.method constructor <init>(Lcom/valups/player/AudioRenderer;)V
    .locals 2
    .param p1, "RenderAudio"    # Lcom/valups/player/AudioRenderer;

    .prologue
    const/4 v0, 0x0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p1, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioRender:Lcom/valups/player/AudioRenderer;

    .line 133
    iput v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    .line 134
    iput v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSampleTolerance:I

    .line 135
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_bPlaying:Z

    .line 137
    new-instance v0, Lcom/valups/player/CFormatAudio;

    invoke-direct {v0}, Lcom/valups/player/CFormatAudio;-><init>()V

    iput-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    .line 139
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    invoke-virtual {p1, v0}, Lcom/valups/player/AudioRenderer;->GetFormat(Lcom/valups/player/CFormatAudio;)Z

    .line 141
    invoke-direct {p0}, Lcom/valups/player/AudioTrackPlayer;->CreateAudioTrack()V

    .line 143
    new-instance v0, Lcom/valups/player/PCMBuffer;

    iget v1, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    invoke-direct {v0, v1}, Lcom/valups/player/PCMBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioBuffer:Lcom/valups/player/PCMBuffer;

    .line 144
    return-void
.end method

.method private CreateAudioTrack()V
    .locals 14

    .prologue
    const-wide/16 v12, 0xa

    const/4 v1, 0x3

    const/4 v6, 0x1

    const/4 v4, 0x2

    .line 147
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v0, v0, Lcom/valups/player/CFormatAudio;->m_nChannels:I

    if-ne v0, v6, :cond_2

    move v3, v4

    .line 148
    .local v3, "audioConfig":I
    :goto_0
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v0, v0, Lcom/valups/player/CFormatAudio;->m_nSamplesPerFrame:I

    iget-object v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v2, v2, Lcom/valups/player/CFormatAudio;->m_nChannels:I

    mul-int/2addr v0, v2

    mul-int/lit8 v7, v0, 0x2

    .line 150
    .local v7, "OneFrameInByte":I
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v0, v0, Lcom/valups/player/CFormatAudio;->m_nSampleRate:I

    invoke-static {v0, v3, v4}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v0

    iput v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    .line 152
    iget v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    if-gt v0, v7, :cond_0

    .line 154
    iput v7, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v0, v0, Lcom/valups/player/CFormatAudio;->m_nChannels:I

    mul-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    .line 161
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v0, v0, Lcom/valups/player/CFormatAudio;->m_nSamplesPerFrame:I

    mul-int/lit16 v0, v0, 0x3e8

    iget-object v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v2, v2, Lcom/valups/player/CFormatAudio;->m_nSampleRate:I

    div-int/2addr v0, v2

    int-to-long v8, v0

    iput-wide v8, p0, Lcom/valups/player/AudioTrackPlayer;->m_nOneFrameTime:J

    .line 162
    iget-wide v8, p0, Lcom/valups/player/AudioTrackPlayer;->m_nOneFrameTime:J

    const-wide/16 v10, 0x3

    div-long/2addr v8, v10

    iput-wide v8, p0, Lcom/valups/player/AudioTrackPlayer;->m_nMimumSleep:J

    .line 163
    iget-wide v8, p0, Lcom/valups/player/AudioTrackPlayer;->m_nMimumSleep:J

    cmp-long v0, v8, v12

    if-gez v0, :cond_1

    .line 164
    iput-wide v12, p0, Lcom/valups/player/AudioTrackPlayer;->m_nMimumSleep:J

    .line 168
    :cond_1
    iget v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    iget v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    div-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nSampleBuffering:I

    .line 172
    iget v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    iget v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    div-int/2addr v0, v2

    iput v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSampleTolerance:I

    .line 174
    const-string v0, "AudioPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "m_nBufferSizeInByte="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    const-string v0, "AudioPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "BtyeAling="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " OneFrameTime="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v8, p0, Lcom/valups/player/AudioTrackPlayer;->m_nOneFrameTime:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    const-string v0, "AudioPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "MimumSleep="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v8, p0, Lcom/valups/player/AudioTrackPlayer;->m_nMimumSleep:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " Buffering="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p0, Lcom/valups/player/AudioTrackPlayer;->m_nSampleBuffering:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " Tolerance="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSampleTolerance:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    new-instance v0, Lcom/valups/player/AudioTrackPlayer$1;

    invoke-direct {v0, p0}, Lcom/valups/player/AudioTrackPlayer$1;-><init>(Lcom/valups/player/AudioTrackPlayer;)V

    iput-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_PositionUpdateListener:Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;

    .line 195
    new-instance v0, Landroid/media/AudioTrack;

    .line 197
    iget-object v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v2, v2, Lcom/valups/player/CFormatAudio;->m_nSampleRate:I

    .line 200
    iget v5, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    .line 201
    invoke-direct/range {v0 .. v6}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    .line 195
    iput-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    .line 203
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    iget v1, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    iget v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    div-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->setPositionNotificationPeriod(I)I

    .line 204
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    iget-object v1, p0, Lcom/valups/player/AudioTrackPlayer;->m_PositionUpdateListener:Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioTrack;->setPlaybackPositionUpdateListener(Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;)V

    .line 205
    return-void

    .end local v3    # "audioConfig":I
    .end local v7    # "OneFrameInByte":I
    :cond_2
    move v3, v1

    .line 147
    goto/16 :goto_0
.end method

.method private native JNIFillPCMOut([BII)I
.end method

.method static synthetic access$0(Lcom/valups/player/AudioTrackPlayer;)I
    .locals 1

    .prologue
    .line 118
    iget v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    return v0
.end method

.method static synthetic access$1(Lcom/valups/player/AudioTrackPlayer;)I
    .locals 1

    .prologue
    .line 121
    iget v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    return v0
.end method

.method static synthetic access$2(Lcom/valups/player/AudioTrackPlayer;)I
    .locals 1

    .prologue
    .line 117
    iget v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    return v0
.end method

.method static synthetic access$3(Lcom/valups/player/AudioTrackPlayer;I)V
    .locals 0

    .prologue
    .line 118
    iput p1, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    return-void
.end method


# virtual methods
.method public Pause()Z
    .locals 2

    .prologue
    .line 290
    const-string v0, "AudioPlayer"

    const-string v1, "[Track] Pause()"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 291
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    .line 293
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->pause()V

    .line 295
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public Release()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 310
    const-string v0, "AudioPlayer"

    const-string v1, "[Track] Release()"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    .line 314
    iput-object v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    .line 316
    :cond_0
    iput-object v2, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioBuffer:Lcom/valups/player/PCMBuffer;

    .line 317
    const/4 v0, 0x1

    return v0
.end method

.method public Stop()Z
    .locals 2

    .prologue
    .line 299
    const-string v0, "AudioPlayer"

    const-string v1, "[Track] Stop()<+>"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_bPlaying:Z

    .line 301
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    if-eqz v0, :cond_0

    .line 303
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V

    .line 305
    :cond_0
    const-string v0, "AudioPlayer"

    const-string v1, "[Track] Stop()<->"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    const/4 v0, 0x1

    return v0
.end method

.method public run()V
    .locals 9

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x0

    .line 211
    const-string v3, "AudioPlayer"

    const-string v4, "[Track] Run Entry"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    :goto_0
    iget-boolean v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_bPlaying:Z

    if-nez v3, :cond_0

    .line 286
    const-string v3, "AudioPlayer"

    const-string v4, "[Track] Run Exit."

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    return-void

    .line 215
    :cond_0
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v3}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v0

    .line 216
    .local v0, "PlayState":I
    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 218
    :try_start_0
    iget-wide v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nOneFrameTime:J

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    goto :goto_0

    .line 222
    :cond_1
    if-ne v0, v8, :cond_2

    .line 224
    iget v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    iget v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nSampleBuffering:I

    if-lt v3, v4, :cond_2

    .line 226
    :try_start_1
    iget-wide v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nOneFrameTime:J

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v3

    goto :goto_0

    .line 232
    :cond_2
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioBuffer:Lcom/valups/player/PCMBuffer;

    iget-object v3, v3, Lcom/valups/player/PCMBuffer;->m_pData:[B

    iget v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nBufferSizeInByte:I

    invoke-direct {p0, v3, v7, v4}, Lcom/valups/player/AudioTrackPlayer;->JNIFillPCMOut([BII)I

    move-result v1

    .line 233
    .local v1, "ReadByte":I
    if-gtz v1, :cond_4

    .line 236
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v3}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v3

    if-ne v3, v8, :cond_3

    iget v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    iget v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSampleTolerance:I

    if-ge v3, v4, :cond_3

    .line 239
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioBuffer:Lcom/valups/player/PCMBuffer;

    iget-object v3, v3, Lcom/valups/player/PCMBuffer;->m_pData:[B

    invoke-static {v3, v7}, Ljava/util/Arrays;->fill([BB)V

    .line 240
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    iget-object v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioBuffer:Lcom/valups/player/PCMBuffer;

    iget-object v4, v4, Lcom/valups/player/PCMBuffer;->m_pData:[B

    iget-object v5, p0, Lcom/valups/player/AudioTrackPlayer;->m_FormatAudio:Lcom/valups/player/CFormatAudio;

    iget v5, v5, Lcom/valups/player/CFormatAudio;->m_nSamplesPerFrame:I

    iget v6, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    mul-int/2addr v5, v6

    invoke-virtual {v3, v4, v7, v5}, Landroid/media/AudioTrack;->write([BII)I

    .line 241
    const-string v3, "AudioPlayer"

    const-string v4, "<WARN> Feeding silent data"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    :goto_1
    :try_start_2
    iget-wide v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nMimumSleep:J

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    :catch_2
    move-exception v3

    goto :goto_0

    .line 245
    :cond_3
    const-string v3, "AudioPlayer"

    const-string v4, "<WARN> Read Fail."

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 255
    :cond_4
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v3}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    .line 257
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    invoke-virtual {v3}, Landroid/media/AudioTrack;->play()V

    .line 265
    :cond_5
    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioTrack:Landroid/media/AudioTrack;

    iget-object v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_AudioBuffer:Lcom/valups/player/PCMBuffer;

    iget-object v4, v4, Lcom/valups/player/PCMBuffer;->m_pData:[B

    invoke-virtual {v3, v4, v7, v1}, Landroid/media/AudioTrack;->write([BII)I

    move-result v2

    .line 266
    .local v2, "Result":I
    if-eq v2, v1, :cond_6

    .line 268
    const-string v3, "AudioPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "<ERROR> AudioTrack Write("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "Read("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    :cond_6
    iget v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    iget v4, p0, Lcom/valups/player/AudioTrackPlayer;->m_nByteAlign:I

    div-int v4, v1, v4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/valups/player/AudioTrackPlayer;->m_nFeedSamples:I

    goto/16 :goto_0
.end method
