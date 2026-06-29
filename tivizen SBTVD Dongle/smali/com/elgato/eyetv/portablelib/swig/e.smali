.class public Lcom/elgato/eyetv/portablelib/swig/e;
.super Ljava/lang/Object;


# instance fields
.field private a:J

.field protected g:Z


# direct methods
.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/e;->g:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    return-void
.end method

.method public static getCPtr(Lcom/elgato/eyetv/portablelib/swig/e;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    goto :goto_0
.end method


# virtual methods
.method public cancelAllCommands()V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_cancelAllCommands(JLcom/elgato/eyetv/portablelib/swig/e;)V

    return-void
.end method

.method public createPlayerInt()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_createPlayerInt(JLcom/elgato/eyetv/portablelib/swig/e;)I

    move-result v0

    return v0
.end method

.method public declared-synchronized delete()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->g:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_GenDevice(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J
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

.method public disconnect()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_disconnect(JLcom/elgato/eyetv/portablelib/swig/e;)Z

    move-result v0

    return v0
.end method

.method public dumpChannelsLists()V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_dumpChannelsLists(JLcom/elgato/eyetv/portablelib/swig/e;)V

    return-void
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/e;->delete()V

    return-void
.end method

.method public getInUseInformations()Lcom/elgato/eyetv/portablelib/swig/g;
    .locals 4

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/g;

    iget-wide v1, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v1, v2, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_getInUseInformations(JLcom/elgato/eyetv/portablelib/swig/e;)J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/g;-><init>(JZ)V

    return-object v0
.end method

.method public getPropertyValue(IZ)Lcom/elgato/eyetv/portablelib/swig/j;
    .locals 5

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_getPropertyValue(JLcom/elgato/eyetv/portablelib/swig/e;IZ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/j;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/j;-><init>(JZ)V

    goto :goto_0
.end method

.method public hasProperty(I)Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_hasProperty(JLcom/elgato/eyetv/portablelib/swig/e;I)Z

    move-result v0

    return v0
.end method

.method public initializeDevice()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_initializeDevice(JLcom/elgato/eyetv/portablelib/swig/e;)I

    move-result v0

    return v0
.end method

.method public isDeviceInitialized()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_isDeviceInitialized(JLcom/elgato/eyetv/portablelib/swig/e;)Z

    move-result v0

    return v0
.end method

.method public removeJavaDelegate()V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_removeJavaDelegate(JLcom/elgato/eyetv/portablelib/swig/e;)V

    return-void
.end method

.method public startAutoscanAsync(Ljava/lang/String;ILcom/elgato/eyetv/portablelib/swig/h;)Z
    .locals 8

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {p3}, Lcom/elgato/eyetv/portablelib/swig/h;->a(Lcom/elgato/eyetv/portablelib/swig/h;)J

    move-result-wide v5

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v7, p3

    invoke-static/range {v0 .. v7}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_startAutoscanAsync(JLcom/elgato/eyetv/portablelib/swig/e;Ljava/lang/String;IJLcom/elgato/eyetv/portablelib/swig/h;)Z

    move-result v0

    return v0
.end method

.method public stealDevice(Ljava/lang/String;)Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_stealDevice(JLcom/elgato/eyetv/portablelib/swig/e;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public terminate()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/e;->a:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GenDevice_terminate(JLcom/elgato/eyetv/portablelib/swig/e;)Z

    move-result v0

    return v0
.end method
