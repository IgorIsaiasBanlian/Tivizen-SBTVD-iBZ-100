.class public Lcom/elgato/eyetv/portablelib/swig/f;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field private b:J


# direct methods
.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/f;->a:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    return-void
.end method

.method public static b()Lcom/elgato/eyetv/portablelib/swig/f;
    .locals 5

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_createInstance()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/f;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/f;-><init>(JZ)V

    goto :goto_0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_getBroadcasterIDIcon(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized a()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->a:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_GeneralSWI(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J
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

.method public a(Ljava/lang/String;)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_setConfigurationFolderPath(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_setDumpOutputFolderPath(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V

    return-void
.end method

.method public c()V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_initPlatform(JLcom/elgato/eyetv/portablelib/swig/f;)V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_setDeviceName(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V

    return-void
.end method

.method public d()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_getCPUSpeedMHz(JLcom/elgato/eyetv/portablelib/swig/f;)I

    move-result v0

    return v0
.end method

.method public d(Ljava/lang/String;)V
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_setDeviceUUID(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V

    return-void
.end method

.method public e()I
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_getCPUCount(JLcom/elgato/eyetv/portablelib/swig/f;)I

    move-result v0

    return v0
.end method

.method public f()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/f;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->GeneralSWI_isNEONAvailable(JLcom/elgato/eyetv/portablelib/swig/f;)Z

    move-result v0

    return v0
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/f;->a()V

    return-void
.end method
