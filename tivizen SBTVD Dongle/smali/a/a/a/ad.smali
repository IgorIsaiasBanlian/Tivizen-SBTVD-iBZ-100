.class public La/a/a/ad;
.super Ljava/util/concurrent/locks/ReentrantLock;

# interfaces
.implements La/a/a/ab;


# static fields
.field private static c:Ljava/util/logging/Logger;


# instance fields
.field protected volatile a:La/a/a/b/a;

.field protected volatile b:La/a/a/a/g;

.field private volatile d:La/a/a/am;

.field private final e:La/a/a/ac;

.field private final f:La/a/a/ac;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/ad;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/ad;->c:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, La/a/a/ad;->d:La/a/a/am;

    iput-object v0, p0, La/a/a/ad;->a:La/a/a/b/a;

    sget-object v0, La/a/a/a/g;->a:La/a/a/a/g;

    iput-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    new-instance v0, La/a/a/ac;

    const-string v1, "Announce"

    invoke-direct {v0, v1}, La/a/a/ac;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, La/a/a/ad;->e:La/a/a/ac;

    new-instance v0, La/a/a/ac;

    const-string v1, "Cancel"

    invoke-direct {v0, v1}, La/a/a/ac;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, La/a/a/ad;->f:La/a/a/ac;

    return-void
.end method

.method private m()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->g()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private n()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->i()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public a()La/a/a/am;
    .locals 1

    iget-object v0, p0, La/a/a/ad;->d:La/a/a/am;

    return-object v0
.end method

.method protected a(La/a/a/a/g;)V
    .locals 1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    iput-object p1, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {p0}, La/a/a/ad;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/ad;->e:La/a/a/ac;

    invoke-virtual {v0}, La/a/a/ac;->a()V

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->j()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, La/a/a/ad;->f:La/a/a/ac;

    invoke-virtual {v0}, La/a/a/ac;->a()V

    iget-object v0, p0, La/a/a/ad;->e:La/a/a/ac;

    invoke-virtual {v0}, La/a/a/ac;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method protected a(La/a/a/am;)V
    .locals 0

    iput-object p1, p0, La/a/a/ad;->d:La/a/a/am;

    return-void
.end method

.method public a(La/a/a/b/a;La/a/a/a/g;)V
    .locals 1

    iget-object v0, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-nez v0, :cond_1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    if-ne v0, p2, :cond_1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    iget-object v0, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    if-ne v0, p2, :cond_0

    invoke-virtual {p0, p1}, La/a/a/ad;->c(La/a/a/b/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public a(J)Z
    .locals 3

    invoke-virtual {p0}, La/a/a/ad;->h()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, La/a/a/ad;->m()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/ad;->e:La/a/a/ac;

    invoke-virtual {v0, p1, p2}, La/a/a/ac;->a(J)V

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->h()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, La/a/a/ad;->m()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, La/a/a/ad;->n()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    sget-object v0, La/a/a/ad;->c:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wait for announced cancelled: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-virtual {p0}, La/a/a/ad;->h()Z

    move-result v0

    return v0

    :cond_3
    sget-object v0, La/a/a/ad;->c:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wait for announced timed out: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public a(La/a/a/b/a;)Z
    .locals 4

    const/4 v0, 0x1

    iget-object v1, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-ne v1, p1, :cond_0

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    iget-object v1, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-ne v1, p1, :cond_1

    iget-object v1, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v1}, La/a/a/a/g;->a()La/a/a/a/g;

    move-result-object v1

    invoke-virtual {p0, v1}, La/a/a/ad;->a(La/a/a/a/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    :cond_0
    return v0

    :cond_1
    :try_start_1
    sget-object v1, La/a/a/ad;->c:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trying to advance state whhen not the owner. owner: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, La/a/a/ad;->a:La/a/a/b/a;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " perpetrator: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public b(La/a/a/b/a;)V
    .locals 1

    iget-object v0, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-ne v0, p1, :cond_1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    iget-object v0, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-ne v0, p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/ad;->c(La/a/a/b/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public b()Z
    .locals 2

    const/4 v0, 0x1

    invoke-direct {p0}, La/a/a/ad;->m()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    invoke-direct {p0}, La/a/a/ad;->m()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v1}, La/a/a/a/g;->b()La/a/a/a/g;

    move-result-object v1

    invoke-virtual {p0, v1}, La/a/a/ad;->a(La/a/a/a/g;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, La/a/a/ad;->c(La/a/a/b/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    :cond_1
    return v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public b(J)Z
    .locals 3

    invoke-virtual {p0}, La/a/a/ad;->j()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/ad;->f:La/a/a/ac;

    invoke-virtual {v0, p1, p2}, La/a/a/ac;->a(J)V

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->j()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, La/a/a/ad;->n()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, La/a/a/ad;->c:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wait for canceled timed out: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, La/a/a/ad;->j()Z

    move-result v0

    return v0
.end method

.method public b(La/a/a/b/a;La/a/a/a/g;)Z
    .locals 1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    iget-object v0, p0, La/a/a/ad;->a:La/a/a/b/a;

    if-ne v0, p1, :cond_0

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, p2, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method protected c(La/a/a/b/a;)V
    .locals 0

    iput-object p1, p0, La/a/a/ad;->a:La/a/a/b/a;

    return-void
.end method

.method public c()Z
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0}, La/a/a/ad;->m()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    invoke-direct {p0}, La/a/a/ad;->m()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, La/a/a/a/g;->g:La/a/a/a/g;

    invoke-virtual {p0, v0}, La/a/a/ad;->a(La/a/a/a/g;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/ad;->c(La/a/a/b/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    :cond_1
    return v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public d()Z
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0}, La/a/a/ad;->n()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    invoke-direct {p0}, La/a/a/ad;->n()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, La/a/a/a/g;->k:La/a/a/a/g;

    invoke-virtual {p0, v0}, La/a/a/ad;->a(La/a/a/a/g;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/ad;->c(La/a/a/b/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    :cond_0
    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    :cond_1
    return v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public e()Z
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0}, La/a/a/ad;->lock()V

    :try_start_0
    sget-object v1, La/a/a/a/g;->a:La/a/a/a/g;

    invoke-virtual {p0, v1}, La/a/a/ad;->a(La/a/a/a/g;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, La/a/a/ad;->c(La/a/a/b/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    return v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/ad;->unlock()V

    throw v0
.end method

.method public f()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->c()Z

    move-result v0

    return v0
.end method

.method public g()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->d()Z

    move-result v0

    return v0
.end method

.method public h()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->e()Z

    move-result v0

    return v0
.end method

.method public i()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->f()Z

    move-result v0

    return v0
.end method

.method public j()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->g()Z

    move-result v0

    return v0
.end method

.method public k()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->h()Z

    move-result v0

    return v0
.end method

.method public l()Z
    .locals 1

    iget-object v0, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->i()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, La/a/a/ad;->d:La/a/a/am;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DNS: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, La/a/a/ad;->d:La/a/a/am;

    invoke-virtual {v2}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, La/a/a/ad;->d:La/a/a/am;

    invoke-virtual {v2}, La/a/a/am;->x()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " task: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/ad;->a:La/a/a/b/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    :cond_0
    const-string v0, "NO DNS"
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, La/a/a/ad;->d:La/a/a/am;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DNS: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, La/a/a/ad;->d:La/a/a/am;

    invoke-virtual {v2}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/ad;->b:La/a/a/a/g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " task: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/ad;->a:La/a/a/b/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "NO DNS"

    goto :goto_2
.end method
