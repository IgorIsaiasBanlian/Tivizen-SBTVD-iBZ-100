.class public Lcom/elgato/eyetv/portablelib/swig/g;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field private b:J


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->new_InUseInformation()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/g;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/g;->a:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->a:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_InUseInformation(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J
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

.method public b()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->InUseInformation_deviceInUse_get(JLcom/elgato/eyetv/portablelib/swig/g;)Z

    move-result v0

    return v0
.end method

.method public c()Z
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->InUseInformation_deviceInUseByUs_get(JLcom/elgato/eyetv/portablelib/swig/g;)Z

    move-result v0

    return v0
.end method

.method public d()Lcom/elgato/eyetv/portablelib/swig/l;
    .locals 5

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->InUseInformation_clientName_get(JLcom/elgato/eyetv/portablelib/swig/g;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/l;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/l;-><init>(JZ)V

    goto :goto_0
.end method

.method public e()Lcom/elgato/eyetv/portablelib/swig/a;
    .locals 5

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->InUseInformation_canBeStolen_get(JLcom/elgato/eyetv/portablelib/swig/g;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/a;-><init>(JZ)V

    goto :goto_0
.end method

.method public f()Lcom/elgato/eyetv/portablelib/swig/a;
    .locals 5

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->InUseInformation_inUse_get(JLcom/elgato/eyetv/portablelib/swig/g;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/a;-><init>(JZ)V

    goto :goto_0
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/g;->a()V

    return-void
.end method

.method public g()Lcom/elgato/eyetv/portablelib/swig/a;
    .locals 5

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/g;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->InUseInformation_inUseByUs_get(JLcom/elgato/eyetv/portablelib/swig/g;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/a;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/a;-><init>(JZ)V

    goto :goto_0
.end method
