.class public final La/a/d;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:La/a/c;

.field private static final b:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, La/a/d;->b:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static a()La/a/c;
    .locals 2

    const/4 v1, 0x0

    sget-object v0, La/a/d;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/e;

    if-eqz v0, :cond_1

    invoke-interface {v0}, La/a/e;->a()La/a/c;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    :goto_1
    return-object v0

    :cond_0
    new-instance v0, La/a/a/bh;

    invoke-direct {v0}, La/a/a/bh;-><init>()V

    goto :goto_1

    :cond_1
    move-object v0, v1

    goto :goto_0
.end method

.method public static b()La/a/c;
    .locals 2

    sget-object v0, La/a/d;->a:La/a/c;

    if-nez v0, :cond_1

    const-class v1, La/a/d;

    monitor-enter v1

    :try_start_0
    sget-object v0, La/a/d;->a:La/a/c;

    if-nez v0, :cond_0

    invoke-static {}, La/a/d;->a()La/a/c;

    move-result-object v0

    sput-object v0, La/a/d;->a:La/a/c;

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    sget-object v0, La/a/d;->a:La/a/c;

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
