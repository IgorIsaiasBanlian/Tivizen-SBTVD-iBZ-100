.class Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;
.super Ljava/lang/Object;
.source "MediagramNativePlayer.java"

# interfaces
.implements Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private arrayToString([B)Ljava/lang/String;
    .locals 2
    .param p1, "array"    # [B

    .prologue
    .line 174
    if-eqz p1, :cond_0

    const/4 v0, 0x0

    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;->arrayToString([BII)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private arrayToString([BII)Ljava/lang/String;
    .locals 1
    .param p1, "array"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 170
    invoke-static {p1, p2, p3}, Lcom/mediagram/demuxplayer/ARIBString;->aribToUtf([BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clearCaption()V
    .locals 2

    .prologue
    .line 178
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 179
    const-string v0, "MediagramNativePlayerCallbacksExample"

    const-string v1, "clearCaption"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    :cond_0
    return-void
.end method


# virtual methods
.method public onAudioStartStreaming()V
    .locals 2

    .prologue
    .line 209
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 210
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 211
    const-string v1, "onAudioStartStreaming()"

    .line 210
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    :cond_0
    return-void
.end method

.method public onAudioStopStreaming()V
    .locals 2

    .prologue
    .line 215
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 216
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 217
    const-string v1, "onAudioStopStreaming()"

    .line 216
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    :cond_0
    return-void
.end method

.method public onBufferingUpdate(I)V
    .locals 3
    .param p1, "param"    # I

    .prologue
    .line 257
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 258
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onBufferingUpdate("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 258
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    :cond_0
    return-void
.end method

.method public onCaptionShow(J[B)V
    .locals 5
    .param p1, "pts"    # J
    .param p3, "encodedCaption"    # [B

    .prologue
    .line 183
    const/4 v0, 0x0

    .line 184
    .local v0, "s":Ljava/lang/String;
    const/4 v1, 0x0

    aget-byte v1, p3, v1

    const/16 v2, 0xc

    if-ne v1, v2, :cond_1

    .line 185
    invoke-direct {p0}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;->clearCaption()V

    .line 186
    const/4 v1, 0x1

    array-length v2, p3

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p0, p3, v1, v2}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;->arrayToString([BII)Ljava/lang/String;

    move-result-object v0

    .line 189
    :goto_0
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 191
    const-string v1, "MediagramNativePlayerCallbacksExample"

    .line 192
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCaptionShow: pts="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", encodedCaption["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 193
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 192
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 190
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    :cond_0
    return-void

    .line 188
    :cond_1
    invoke-direct {p0, p3}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;->arrayToString([B)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public onEPGReady()V
    .locals 2

    .prologue
    .line 226
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 227
    const-string v0, "MediagramNativePlayerCallbacksExample"

    const-string v1, "onEPGReady()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    :cond_0
    return-void
.end method

.method public onError(I)V
    .locals 3
    .param p1, "param"    # I

    .prologue
    .line 263
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 264
    const-string v0, "MediagramNativePlayerCallbacksExample"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onError("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 265
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 264
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    :cond_0
    return-void
.end method

.method public onNetworkName([B)V
    .locals 4
    .param p1, "networkName"    # [B

    .prologue
    .line 238
    invoke-direct {p0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;->arrayToString([B)Ljava/lang/String;

    move-result-object v0

    .line 239
    .local v0, "s":Ljava/lang/String;
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 240
    const-string v1, "MediagramNativePlayerCallbacksExample"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onNetworkName: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 241
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 240
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    :cond_0
    return-void
.end method

.method public onServiceName([BI)V
    .locals 4
    .param p1, "serviceName"    # [B
    .param p2, "remoteKeyID"    # I

    .prologue
    .line 231
    invoke-direct {p0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacksExample;->arrayToString([B)Ljava/lang/String;

    move-result-object v0

    .line 232
    .local v0, "s":Ljava/lang/String;
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 233
    const-string v1, "MediagramNativePlayerCallbacksExample"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onServiceName: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 234
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", int remoteKeyID = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 233
    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    :cond_0
    return-void
.end method

.method public onSurfaceChanged()V
    .locals 2

    .prologue
    .line 269
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 270
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 271
    const-string v1, "onSurfaceChanged()"

    .line 270
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    :cond_0
    return-void
.end method

.method public onTimeLooped()V
    .locals 2

    .prologue
    .line 221
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 222
    const-string v0, "MediagramNativePlayerCallbacksExample"

    const-string v1, "onTimeLooped()"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    :cond_0
    return-void
.end method

.method public onVideoAspectRatioChanged(I)V
    .locals 3
    .param p1, "param"    # I

    .prologue
    .line 245
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 246
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 247
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onVideoAspectRatioChanged("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 246
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    :cond_0
    return-void
.end method

.method public onVideoSizeChanged(I)V
    .locals 3
    .param p1, "param"    # I

    .prologue
    .line 251
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 252
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onVideoSizeChanged("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 252
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_0
    return-void
.end method

.method public onVideoStartStreaming()V
    .locals 2

    .prologue
    .line 197
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 198
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 199
    const-string v1, "onVideoStartStreaming()"

    .line 198
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    :cond_0
    return-void
.end method

.method public onVideoStopStreaming()V
    .locals 2

    .prologue
    .line 203
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    if-eqz v0, :cond_0

    .line 204
    const-string v0, "MediagramNativePlayerCallbacksExample"

    .line 205
    const-string v1, "onVideoStopStreaming()"

    .line 204
    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    :cond_0
    return-void
.end method
