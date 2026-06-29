.class public Lcom/elgato/eyetv/portablelib/swig/d;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field private b:J


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->new_EPGEntry()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/d;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/d;->a:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    return-void
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->a:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_EPGEntry(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J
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

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->EPGEntry_mValid_get(JLcom/elgato/eyetv/portablelib/swig/d;)Z

    move-result v0

    return v0
.end method

.method public c()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->EPGEntry_mTitle_get(JLcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()D
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->EPGEntry_mStartTimeUTC_get(JLcom/elgato/eyetv/portablelib/swig/d;)D

    move-result-wide v0

    return-wide v0
.end method

.method public e()D
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/d;->b:J

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->EPGEntry_mEndTimeUTC_get(JLcom/elgato/eyetv/portablelib/swig/d;)D

    move-result-wide v0

    return-wide v0
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/d;->a()V

    return-void
.end method
