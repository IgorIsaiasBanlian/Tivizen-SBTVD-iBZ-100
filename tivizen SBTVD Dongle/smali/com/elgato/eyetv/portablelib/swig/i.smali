.class public Lcom/elgato/eyetv/portablelib/swig/i;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field private b:J


# direct methods
.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/i;->a:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    return-void
.end method


# virtual methods
.method public a(I)I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_tuneSync(JLcom/elgato/eyetv/portablelib/swig/i;I)I

    move-result v0

    return v0
.end method

.method public a(IIZII)I
    .locals 8

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-static/range {v0 .. v7}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_initTsPlayer(JLcom/elgato/eyetv/portablelib/swig/i;IIZII)I

    move-result v0

    return v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/swig/k;)I
    .locals 6

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {p1}, Lcom/elgato/eyetv/portablelib/swig/k;->a(Lcom/elgato/eyetv/portablelib/swig/k;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_queryEPGForChannel(JLcom/elgato/eyetv/portablelib/swig/i;JLcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    return v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/swig/k;Z)I
    .locals 7

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {p1}, Lcom/elgato/eyetv/portablelib/swig/k;->a(Lcom/elgato/eyetv/portablelib/swig/k;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setPidsAndSid(JLcom/elgato/eyetv/portablelib/swig/i;JLcom/elgato/eyetv/portablelib/swig/k;Z)I

    move-result v0

    return v0
.end method

.method public a(Z)I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_initProcessor(JLcom/elgato/eyetv/portablelib/swig/i;Z)I

    move-result v0

    return v0
.end method

.method public declared-synchronized a()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->a:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_PlayerSWI(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(III)V
    .locals 6

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setSurfaceSize(JLcom/elgato/eyetv/portablelib/swig/i;III)V

    return-void
.end method

.method public a(IJ)V
    .locals 6

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    move-object v2, p0

    move v3, p1

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setTrickPlayMode(JLcom/elgato/eyetv/portablelib/swig/i;IJ)V

    return-void
.end method

.method public a(IZ)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setZoomType(JLcom/elgato/eyetv/portablelib/swig/i;IZ)V

    return-void
.end method

.method public a(J)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setTimeShiftMaxSize(JLcom/elgato/eyetv/portablelib/swig/i;J)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setBasePath(JLcom/elgato/eyetv/portablelib/swig/i;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/elgato/eyetv/portablelib/swig/k;)I
    .locals 6

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {p1}, Lcom/elgato/eyetv/portablelib/swig/k;->a(Lcom/elgato/eyetv/portablelib/swig/k;)J

    move-result-wide v3

    move-object v2, p0

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_tuneChannel(JLcom/elgato/eyetv/portablelib/swig/i;JLcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    return v0
.end method

.method public b(I)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setCurrentCountryCode(JLcom/elgato/eyetv/portablelib/swig/i;I)V

    return-void
.end method

.method public b(Z)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setPaused(JLcom/elgato/eyetv/portablelib/swig/i;Z)V

    return-void
.end method

.method public b()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_cancelTimeoutOperation(JLcom/elgato/eyetv/portablelib/swig/i;)Z

    move-result v0

    return v0
.end method

.method public c()Lcom/elgato/eyetv/portablelib/swig/d;
    .locals 4

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/d;

    iget-wide v1, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v1, v2, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getNextEPGEntry(JLcom/elgato/eyetv/portablelib/swig/i;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/d;-><init>(JZ)V

    return-object v0
.end method

.method public c(I)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setAudioIndex(JLcom/elgato/eyetv/portablelib/swig/i;I)V

    return-void
.end method

.method public c(Z)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setCoverZoomAllowed(JLcom/elgato/eyetv/portablelib/swig/i;Z)V

    return-void
.end method

.method public d(I)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setSubtitleIndex(JLcom/elgato/eyetv/portablelib/swig/i;I)V

    return-void
.end method

.method public d()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_drawViewFromCallback(JLcom/elgato/eyetv/portablelib/swig/i;)Z

    move-result v0

    return v0
.end method

.method public d(Z)Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_advanceToNextZoomAnimated(JLcom/elgato/eyetv/portablelib/swig/i;Z)Z

    move-result v0

    return v0
.end method

.method public e()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getIDOfFrameThatWouldBeDrawn(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public e(I)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_setPreferredSubtitleLanguage(JLcom/elgato/eyetv/portablelib/swig/i;I)V

    return-void
.end method

.method public f()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_releaseProcessor(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/i;->a()V

    return-void
.end method

.method public g()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_releaseTsPlayer(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public h()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_startStreaming(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public i()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_stopStreaming(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public j()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_startPlayback(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public k()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_stopPlayback(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public l()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getCurrentPlaybackTime(JLcom/elgato/eyetv/portablelib/swig/i;)J

    move-result-wide v0

    return-wide v0
.end method

.method public m()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getMinimumPlaybackTime(JLcom/elgato/eyetv/portablelib/swig/i;)J

    move-result-wide v0

    return-wide v0
.end method

.method public n()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getMaximumPlaybackTime(JLcom/elgato/eyetv/portablelib/swig/i;)J

    move-result-wide v0

    return-wide v0
.end method

.method public o()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getStreamCurrentTime(JLcom/elgato/eyetv/portablelib/swig/i;)J

    move-result-wide v0

    return-wide v0
.end method

.method public p()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_isPaused(JLcom/elgato/eyetv/portablelib/swig/i;)Z

    move-result v0

    return v0
.end method

.method public q()V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_jumpToLive(JLcom/elgato/eyetv/portablelib/swig/i;)V

    return-void
.end method

.method public r()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getZoomType(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public s()[I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getCountOfAvailableZoomTypes(JLcom/elgato/eyetv/portablelib/swig/i;)[I

    move-result-object v0

    return-object v0
.end method

.method public t()[I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getAudioPIDInfoList(JLcom/elgato/eyetv/portablelib/swig/i;)[I

    move-result-object v0

    return-object v0
.end method

.method public u()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getAudioIndex(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method

.method public v()[I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getSubtitlePIDInfoList(JLcom/elgato/eyetv/portablelib/swig/i;)[I

    move-result-object v0

    return-object v0
.end method

.method public w()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/i;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->PlayerSWI_getSubtitleIndex(JLcom/elgato/eyetv/portablelib/swig/i;)I

    move-result v0

    return v0
.end method
