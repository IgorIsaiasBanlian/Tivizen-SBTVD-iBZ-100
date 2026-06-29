.class public final La/a/a/ah;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:La/a/a/ah;

.field private static final c:Ljava/util/concurrent/atomic/AtomicReference;


# instance fields
.field private final b:Ljava/util/concurrent/ConcurrentMap;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, La/a/a/ah;->c:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, La/a/a/ah;->b:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method protected static a(La/a/a/am;)La/a/a/ae;
    .locals 2

    const/4 v1, 0x0

    sget-object v0, La/a/a/ah;->c:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/ai;

    if-eqz v0, :cond_1

    invoke-interface {v0, p0}, La/a/a/ai;->a(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    :goto_1
    return-object v0

    :cond_0
    new-instance v0, La/a/a/af;

    invoke-direct {v0, p0}, La/a/a/af;-><init>(La/a/a/am;)V

    goto :goto_1

    :cond_1
    move-object v0, v1

    goto :goto_0
.end method

.method public static a()La/a/a/ah;
    .locals 2

    sget-object v0, La/a/a/ah;->a:La/a/a/ah;

    if-nez v0, :cond_1

    const-class v1, La/a/a/ah;

    monitor-enter v1

    :try_start_0
    sget-object v0, La/a/a/ah;->a:La/a/a/ah;

    if-nez v0, :cond_0

    new-instance v0, La/a/a/ah;

    invoke-direct {v0}, La/a/a/ah;-><init>()V

    sput-object v0, La/a/a/ah;->a:La/a/a/ah;

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    sget-object v0, La/a/a/ah;->a:La/a/a/ah;

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public b(La/a/a/am;)La/a/a/ae;
    .locals 2

    iget-object v0, p0, La/a/a/ah;->b:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/ae;

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/ah;->b:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p1}, La/a/a/ah;->a(La/a/a/am;)La/a/a/ae;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, La/a/a/ah;->b:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/ae;

    :cond_0
    return-object v0
.end method

.method public c(La/a/a/am;)V
    .locals 1

    iget-object v0, p0, La/a/a/ah;->b:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
