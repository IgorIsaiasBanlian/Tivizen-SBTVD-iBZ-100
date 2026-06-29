.class public Lcom/elgato/eyetv/portablelib/swig/k;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field private b:J


# direct methods
.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/k;->a:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    return-void
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/swig/k;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;)Lcom/elgato/eyetv/portablelib/swig/k;
    .locals 5

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_DeserializeFromJSON(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/k;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/k;-><init>(JZ)V

    goto :goto_0
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->a:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_StoredChannelSWI(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J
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

.method public a(I)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_SetChannelIndex(JLcom/elgato/eyetv/portablelib/swig/k;I)V

    return-void
.end method

.method public a(II)Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_makeScreenShot(JLcom/elgato/eyetv/portablelib/swig/k;II)Z

    move-result v0

    return v0
.end method

.method public a(Ljava/lang/Object;)Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_updateScreenshotBitmap(JLcom/elgato/eyetv/portablelib/swig/k;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public b()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_SerializeToJSON(JLcom/elgato/eyetv/portablelib/swig/k;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_GetChannelName(JLcom/elgato/eyetv/portablelib/swig/k;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_GetProviderName(JLcom/elgato/eyetv/portablelib/swig/k;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public e()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_GetBroadcasterID(JLcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    return v0
.end method

.method public f()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_GetChannelNumber(JLcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    return v0
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/k;->a()V

    return-void
.end method

.method public g()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_GetChannelIndex(JLcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    return v0
.end method

.method public h()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_isRadioChannel(JLcom/elgato/eyetv/portablelib/swig/k;)Z

    move-result v0

    return v0
.end method

.method public i()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_cleanScreenShot(JLcom/elgato/eyetv/portablelib/swig/k;)Z

    move-result v0

    return v0
.end method

.method public j()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/k;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->StoredChannelSWI_getScreenshotSize(JLcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    return v0
.end method
