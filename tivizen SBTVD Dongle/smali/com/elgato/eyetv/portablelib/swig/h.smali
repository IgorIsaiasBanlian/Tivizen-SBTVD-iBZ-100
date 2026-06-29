.class public Lcom/elgato/eyetv/portablelib/swig/h;
.super Ljava/lang/Object;


# instance fields
.field protected a:Z

.field private b:J


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->new_IntVector__SWIG_0()J

    move-result-wide v0

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/h;-><init>(JZ)V

    return-void
.end method

.method public constructor <init>(JZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Lcom/elgato/eyetv/portablelib/swig/h;->a:Z

    iput-wide p1, p0, Lcom/elgato/eyetv/portablelib/swig/h;->b:J

    return-void
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/swig/h;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->b:J

    goto :goto_0
.end method


# virtual methods
.method public declared-synchronized a()V
    .locals 4

    const-wide/16 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->b:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->a:Z

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->b:J

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->delete_IntVector(J)V

    :cond_0
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->b:J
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

    iget-wide v0, p0, Lcom/elgato/eyetv/portablelib/swig/h;->b:J

    invoke-static {v0, v1, p0, p1}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->IntVector_add(JLcom/elgato/eyetv/portablelib/swig/h;I)V

    return-void
.end method

.method protected finalize()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/h;->a()V

    return-void
.end method
