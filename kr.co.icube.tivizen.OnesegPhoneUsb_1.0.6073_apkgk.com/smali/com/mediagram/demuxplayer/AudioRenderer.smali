.class public Lcom/mediagram/demuxplayer/AudioRenderer;
.super Ljava/lang/Object;
.source "AudioRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field protected audioConfig:I

.field protected audioReader:Lcom/mediagram/demuxplayer/AudioReader;

.field protected audioThread:Ljava/lang/Thread;

.field protected bufferSizeInBytes:I

.field protected channels:I

.field protected doReset:Z

.field protected m_nPCMWritten:I

.field protected maxBytesOfAudioFrame:I

.field protected minBufferSizeInBytes:I

.field protected final minBuffers:I

.field protected paused:Z

.field protected sampleRate:I

.field protected stopped:Z

.field protected final targetBufferTime:I

.field protected theNumberOfBuffers:I

.field protected final waitForBuffering:Z

.field protected writtenTotal:I


# direct methods
.method public constructor <init>(III)V
    .locals 6
    .param p1, "rate"    # I
    .param p2, "ch"    # I
    .param p3, "samples"    # I

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x4

    const/4 v2, 0x2

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->writtenTotal:I

    .line 113
    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->m_nPCMWritten:I

    .line 114
    iput v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    .line 115
    iput-boolean v5, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->waitForBuffering:Z

    .line 116
    const/16 v1, 0xc8

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->targetBufferTime:I

    .line 117
    const/16 v1, 0x2000

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->maxBytesOfAudioFrame:I

    .line 120
    iput v4, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->minBuffers:I

    .line 147
    sget v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    const/16 v3, 0xca

    if-ne v1, v3, :cond_0

    .line 149
    const/16 v1, 0x400

    if-eq p3, v1, :cond_0

    const/16 v1, 0x800

    if-eq p3, v1, :cond_0

    .line 150
    const/16 v1, 0x4800

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->maxBytesOfAudioFrame:I

    .line 152
    :cond_0
    iput p1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->sampleRate:I

    .line 153
    iput p2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->channels:I

    .line 154
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->channels:I

    if-ne v1, v5, :cond_6

    move v1, v2

    :goto_0
    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioConfig:I

    .line 155
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->sampleRate:I

    iget v3, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioConfig:I

    invoke-static {v1, v3, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v1

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->minBufferSizeInBytes:I

    .line 158
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->minBufferSizeInBytes:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    .line 163
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v1, :cond_1

    .line 164
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[ARENDER][AudioRenderer] buffersize: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 165
    :cond_1
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_2

    .line 166
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AudioTrack.getMinBufferSize = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    :cond_2
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugAudioTrackBiggerBuffer:Z

    if-eqz v1, :cond_7

    .line 168
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    mul-int/lit8 v1, v1, 0x10

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    .line 172
    :goto_1
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->sampleRate:I

    iget v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->channels:I

    mul-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x2

    mul-int/lit16 v1, v1, 0xc8

    div-int/lit16 v0, v1, 0x3e8

    .line 173
    .local v0, "targetBufferSize":I
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1

    iget v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    div-int/2addr v1, v2

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    .line 174
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    if-ge v1, v4, :cond_3

    .line 175
    iput v4, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    .line 176
    :cond_3
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugAudioTrackBiggerBuffer:Z

    if-eqz v1, :cond_4

    .line 177
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    mul-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    .line 178
    :cond_4
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_5

    .line 179
    const-string v1, "DemuxPlayer"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "AudioRenderer("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->sampleRate:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->channels:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "): minBufferSize="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", theNumberOfBuffers="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    :cond_5
    return-void

    .line 154
    .end local v0    # "targetBufferSize":I
    :cond_6
    const/4 v1, 0x3

    goto/16 :goto_0

    .line 170
    :cond_7
    iget v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    iget v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->maxBytesOfAudioFrame:I

    add-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    iget v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->maxBytesOfAudioFrame:I

    div-int/2addr v1, v2

    iget v2, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->maxBytesOfAudioFrame:I

    mul-int/2addr v1, v2

    iput v1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    goto :goto_1
.end method

.method static native NDKAudioLog(Ljava/lang/String;)V
.end method


# virtual methods
.method public pause(Z)V
    .locals 0
    .param p1, "pause"    # Z

    .prologue
    .line 135
    iput-boolean p1, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->paused:Z

    .line 136
    return-void
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 139
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v0, :cond_0

    .line 140
    const-string v0, "[ARENDER][reset]\n"

    invoke-static {v0}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 141
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->doReset:Z

    .line 142
    return-void
.end method

.method public run()V
    .locals 22

    .prologue
    .line 184
    const-wide/16 v14, 0x0

    .line 185
    .local v14, "TickStart":J
    const-wide/16 v12, 0x0

    .line 187
    .local v12, "Tick":J
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_0

    .line 189
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    .line 191
    :cond_0
    new-instance v19, Lcom/mediagram/demuxplayer/PCMBufferManager;

    move-object/from16 v0, p0

    iget v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->theNumberOfBuffers:I

    move-object/from16 v0, v19

    invoke-direct {v0, v3, v4}, Lcom/mediagram/demuxplayer/PCMBufferManager;-><init>(II)V

    .line 193
    .local v19, "pcmBufferManager":Lcom/mediagram/demuxplayer/PCMBufferManager;
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/mediagram/demuxplayer/AudioReader;

    move-object/from16 v0, v19

    invoke-direct {v4, v0}, Lcom/mediagram/demuxplayer/AudioReader;-><init>(Lcom/mediagram/demuxplayer/PCMBufferManager;)V

    move-object/from16 v0, p0

    iput-object v4, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioReader:Lcom/mediagram/demuxplayer/AudioReader;

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioThread:Ljava/lang/Thread;

    .line 194
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioThread:Ljava/lang/Thread;

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/Thread;->setPriority(I)V

    .line 195
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 196
    new-instance v2, Landroid/media/AudioTrack;

    const/4 v3, 0x3

    .line 197
    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->sampleRate:I

    .line 198
    move-object/from16 v0, p0

    iget v5, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioConfig:I

    .line 199
    const/4 v6, 0x2

    .line 200
    move-object/from16 v0, p0

    iget v7, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    .line 201
    const/4 v8, 0x1

    .line 196
    invoke-direct/range {v2 .. v8}, Landroid/media/AudioTrack;-><init>(IIIIII)V

    .line 208
    .local v2, "audioTrack":Landroid/media/AudioTrack;
    :goto_0
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->stopped:Z

    if-eqz v3, :cond_3

    .line 348
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    .line 349
    invoke-virtual {v2}, Landroid/media/AudioTrack;->stop()V

    .line 351
    :cond_1
    invoke-virtual {v2}, Landroid/media/AudioTrack;->flush()V

    .line 352
    invoke-virtual {v2}, Landroid/media/AudioTrack;->release()V

    .line 353
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_2

    .line 354
    const-string v3, "[ARENDER][run] Exit thread! \n"

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 355
    :cond_2
    return-void

    .line 210
    :cond_3
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->paused:Z

    if-eqz v3, :cond_8

    .line 212
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_4

    .line 213
    const-string v3, "DemuxPlayer"

    const-string v4, "AudioTrack paused"

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    :cond_4
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_5

    .line 215
    const-string v3, "[ARENDER][run] AudioTrack Paused\n"

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 217
    :cond_5
    invoke-virtual {v2}, Landroid/media/AudioTrack;->pause()V

    .line 219
    :cond_6
    const-wide/16 v4, 0x32

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 220
    :goto_1
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->stopped:Z

    if-eqz v3, :cond_9

    .line 223
    :goto_2
    invoke-virtual {v2}, Landroid/media/AudioTrack;->play()V

    .line 225
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_7

    .line 226
    const-string v3, "[ARENDER][run] AudioTrack Paused and play \n"

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 227
    :cond_7
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_8

    .line 228
    const-string v3, "DemuxPlayer"

    const-string v4, "AudioTrack resume"

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    :cond_8
    invoke-virtual/range {v19 .. v19}, Lcom/mediagram/demuxplayer/PCMBufferManager;->dequeue()Lcom/mediagram/demuxplayer/PCMBuffer;

    move-result-object v18

    .line 232
    .local v18, "pcmBuffer":Lcom/mediagram/demuxplayer/PCMBuffer;
    if-nez v18, :cond_a

    .line 234
    const-wide/16 v4, 0x32

    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    goto :goto_0

    .line 222
    .end local v18    # "pcmBuffer":Lcom/mediagram/demuxplayer/PCMBuffer;
    :cond_9
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->paused:Z

    if-nez v3, :cond_6

    goto :goto_2

    .line 238
    .restart local v18    # "pcmBuffer":Lcom/mediagram/demuxplayer/PCMBuffer;
    :cond_a
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableAudioTrack:Z

    if-eqz v3, :cond_b

    .line 240
    move-object/from16 v0, v19

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/mediagram/demuxplayer/PCMBufferManager;->release(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    goto :goto_0

    .line 244
    :cond_b
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_c

    .line 246
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    .line 248
    sub-long v4, v12, v14

    const-wide/16 v6, 0x7d0

    cmp-long v3, v4, v6

    if-lez v3, :cond_c

    .line 250
    move-wide v14, v12

    .line 252
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v9

    .line 253
    .local v9, "PlayStatus":I
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlaybackRate()I

    move-result v3

    int-to-long v10, v3

    .line 255
    .local v10, "PlaybackRate":J
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[ARENDER][run]-> S= "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "Rate="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " W="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->m_nPCMWritten:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 256
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->m_nPCMWritten:I

    .line 259
    .end local v9    # "PlayStatus":I
    .end local v10    # "PlaybackRate":J
    :cond_c
    move-object/from16 v0, v18

    iget v0, v0, Lcom/mediagram/demuxplayer/PCMBuffer;->count:I

    move/from16 v17, v0

    .line 260
    .local v17, "count":I
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->stopped:Z

    if-nez v3, :cond_11

    if-ltz v17, :cond_d

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->doReset:Z

    if-eqz v3, :cond_11

    .line 262
    :cond_d
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->doReset:Z

    .line 263
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_e

    .line 264
    const-string v3, "DemuxPlayer"

    const-string v4, "### AudioTrack() reset"

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    :cond_e
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_f

    .line 266
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[ARENDER][run]->Reset AudioTrack reset("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, v17

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")WaitB("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 272
    :cond_f
    invoke-virtual {v2}, Landroid/media/AudioTrack;->pause()V

    .line 273
    invoke-virtual {v2}, Landroid/media/AudioTrack;->flush()V

    .line 274
    invoke-virtual {v2}, Landroid/media/AudioTrack;->stop()V

    .line 275
    invoke-virtual/range {v19 .. v19}, Lcom/mediagram/demuxplayer/PCMBufferManager;->clear()V

    .line 283
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->writtenTotal:I

    .line 284
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_10

    .line 285
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->m_nPCMWritten:I

    .line 346
    :cond_10
    :goto_3
    move-object/from16 v0, v19

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lcom/mediagram/demuxplayer/PCMBufferManager;->release(Lcom/mediagram/demuxplayer/PCMBuffer;)V

    goto/16 :goto_0

    .line 288
    :cond_11
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->stopped:Z

    if-nez v3, :cond_10

    if-lez v17, :cond_10

    .line 290
    const/16 v20, 0x0

    .line 293
    .local v20, "writeOffset":I
    :cond_12
    if-eqz v20, :cond_14

    .line 295
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_13

    .line 296
    const-string v3, "DemuxPlayer"

    const-string v4, "too fast for playback, sleeping..."

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    :cond_13
    const-wide/16 v4, 0x32

    :try_start_2
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    .line 300
    :cond_14
    :goto_4
    move-object/from16 v0, v18

    iget-object v3, v0, Lcom/mediagram/demuxplayer/PCMBuffer;->data:[S

    move/from16 v0, v20

    move/from16 v1, v17

    invoke-virtual {v2, v3, v0, v1}, Landroid/media/AudioTrack;->write([SII)I

    move-result v21

    .line 301
    .local v21, "written":I
    if-gez v21, :cond_16

    .line 302
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_15

    .line 303
    const-string v3, "DemuxPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "error in playback feed: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, v21

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    :cond_15
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_10

    .line 305
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[ARENDER][run]<ERROR> playback feed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, v21

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    goto :goto_3

    .line 309
    :cond_16
    if-nez v21, :cond_19

    .line 311
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_17

    .line 312
    const-string v3, "DemuxPlayer"

    const-string v4, "AudioTrack blocked"

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    :cond_17
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_18

    .line 314
    const-string v3, "[ARENDER][run]<ERROR>AudioTrack blocked \n"

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 315
    :cond_18
    const-wide/16 v4, 0xa

    :try_start_3
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_3

    .line 344
    :goto_5
    if-lez v17, :cond_10

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->stopped:Z

    if-eqz v3, :cond_12

    goto/16 :goto_3

    .line 318
    :cond_19
    move-object/from16 v0, p0

    iget v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->writtenTotal:I

    add-int v3, v3, v21

    move-object/from16 v0, p0

    iput v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->writtenTotal:I

    .line 319
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_1a

    .line 320
    move-object/from16 v0, p0

    iget v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->m_nPCMWritten:I

    add-int v3, v3, v21

    move-object/from16 v0, p0

    iput v3, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->m_nPCMWritten:I

    .line 322
    :cond_1a
    invoke-virtual {v2}, Landroid/media/AudioTrack;->getPlayState()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1c

    .line 325
    move-object/from16 v0, p0

    iget v0, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->writtenTotal:I

    move/from16 v16, v0

    .line 326
    .local v16, "buffered":I
    mul-int/lit8 v3, v16, 0x2

    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    if-lt v3, v4, :cond_1d

    .line 328
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_1b

    .line 329
    const-string v3, "DemuxPlayer"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "start of AudioTrack - buffered "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " samples"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :cond_1b
    const-wide/16 v4, 0xc8

    :try_start_4
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_4

    .line 332
    :goto_6
    invoke-virtual {v2}, Landroid/media/AudioTrack;->play()V

    .line 333
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_1c

    .line 334
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "[ARENDER][run]-> Play buffered("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, v16

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") size("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v0, p0

    iget v4, v0, Lcom/mediagram/demuxplayer/AudioRenderer;->bufferSizeInBytes:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") \n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    .line 342
    .end local v16    # "buffered":I
    :cond_1c
    :goto_7
    add-int v20, v20, v21

    .line 343
    sub-int v17, v17, v21

    goto/16 :goto_5

    .line 336
    .restart local v16    # "buffered":I
    :cond_1d
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v3, :cond_1e

    .line 337
    const-string v3, "DemuxPlayer"

    const-string v4, "buffer not filled enough - AudioTrack not started yet"

    invoke-static {v3, v4}, Lcom/mediagram/demuxplayer/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    :cond_1e
    sget-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    if-eqz v3, :cond_1c

    .line 339
    const-string v3, "[ARENDER][run] buffer not filled enough - AudioTrack not started yet \n"

    invoke-static {v3}, Lcom/mediagram/demuxplayer/AudioRenderer;->NDKAudioLog(Ljava/lang/String;)V

    goto :goto_7

    .line 219
    .end local v16    # "buffered":I
    .end local v17    # "count":I
    .end local v18    # "pcmBuffer":Lcom/mediagram/demuxplayer/PCMBuffer;
    .end local v20    # "writeOffset":I
    .end local v21    # "written":I
    :catch_1
    move-exception v3

    goto/16 :goto_1

    .line 297
    .restart local v17    # "count":I
    .restart local v18    # "pcmBuffer":Lcom/mediagram/demuxplayer/PCMBuffer;
    .restart local v20    # "writeOffset":I
    :catch_2
    move-exception v3

    goto/16 :goto_4

    .line 315
    .restart local v21    # "written":I
    :catch_3
    move-exception v3

    goto/16 :goto_5

    .line 331
    .restart local v16    # "buffered":I
    :catch_4
    move-exception v3

    goto :goto_6
.end method

.method public stop()V
    .locals 1

    .prologue
    .line 128
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->stopped:Z

    .line 129
    iget-object v0, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioReader:Lcom/mediagram/demuxplayer/AudioReader;

    if-eqz v0, :cond_0

    .line 130
    iget-object v0, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioReader:Lcom/mediagram/demuxplayer/AudioReader;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/AudioReader;->stop()V

    .line 131
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mediagram/demuxplayer/AudioRenderer;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 132
    :goto_0
    return-void

    .line 131
    :catch_0
    move-exception v0

    goto :goto_0
.end method
