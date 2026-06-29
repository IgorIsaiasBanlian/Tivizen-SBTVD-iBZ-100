.class public abstract La/a/a/b/b/c;
.super La/a/a/b/a;


# static fields
.field static b:Ljava/util/logging/Logger;

.field private static c:I


# instance fields
.field private final a:I

.field private d:La/a/a/a/g;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/b/b/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/b/b/c;->b:Ljava/util/logging/Logger;

    const/16 v0, 0xe10

    sput v0, La/a/a/b/b/c;->c:I

    return-void
.end method

.method public constructor <init>(La/a/a/am;I)V
    .locals 1

    invoke-direct {p0, p1}, La/a/a/b/a;-><init>(La/a/a/am;)V

    const/4 v0, 0x0

    iput-object v0, p0, La/a/a/b/b/c;->d:La/a/a/a/g;

    iput p2, p0, La/a/a/b/b/c;->a:I

    return-void
.end method

.method public static g()I
    .locals 1

    sget v0, La/a/a/b/b/c;->c:I

    return v0
.end method


# virtual methods
.method protected abstract a(La/a/a/bj;La/a/a/i;)La/a/a/i;
.end method

.method protected abstract a(La/a/a/i;)La/a/a/i;
.end method

.method protected a(La/a/a/a/g;)V
    .locals 2

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, La/a/a/am;->a(La/a/a/b/a;La/a/a/a/g;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    check-cast v0, La/a/a/bj;

    invoke-virtual {v0, p0, p1}, La/a/a/bj;->a(La/a/a/b/a;La/a/a/a/g;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_0
    return-void
.end method

.method protected abstract a(Ljava/lang/Throwable;)V
.end method

.method protected a(Ljava/util/List;)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/ab;

    monitor-enter v0

    :try_start_0
    invoke-interface {v0, p0}, La/a/a/ab;->a(La/a/a/b/a;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    return-void
.end method

.method protected b(La/a/a/a/g;)V
    .locals 0

    iput-object p1, p0, La/a/a/b/b/c;->d:La/a/a/a/g;

    return-void
.end method

.method public abstract c()Ljava/lang/String;
.end method

.method protected abstract d()Z
.end method

.method protected abstract e()La/a/a/i;
.end method

.method protected abstract f()V
.end method

.method public h()I
    .locals 1

    iget v0, p0, La/a/a/b/b/c;->a:I

    return v0
.end method

.method protected i()V
    .locals 2

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0, p0}, La/a/a/am;->b(La/a/a/b/a;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    check-cast v0, La/a/a/bj;

    invoke-virtual {v0, p0}, La/a/a/bj;->b(La/a/a/b/a;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_0
    return-void
.end method

.method protected j()La/a/a/a/g;
    .locals 1

    iget-object v0, p0, La/a/a/b/b/c;->d:La/a/a/a/g;

    return-object v0
.end method

.method public run()V
    .locals 7

    invoke-virtual {p0}, La/a/a/b/b/c;->e()La/a/a/i;

    move-result-object v1

    :try_start_0
    invoke-virtual {p0}, La/a/a/b/b/c;->d()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/b/c;->cancel()Z

    :goto_0
    return-void

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v3

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/b/b/c;->j()La/a/a/a/g;

    move-result-object v4

    invoke-virtual {v0, p0, v4}, La/a/a/am;->b(La/a/a/b/a;La/a/a/a/g;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, La/a/a/b/b/c;->b:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/b/b/c;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".run() JmDNS "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, La/a/a/b/b/c;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v5

    invoke-virtual {v5}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v1}, La/a/a/b/b/c;->a(La/a/a/i;)La/a/a/i;

    move-result-object v1

    :cond_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    check-cast v0, La/a/a/bj;

    monitor-enter v0
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-virtual {p0}, La/a/a/b/b/c;->j()La/a/a/a/g;

    move-result-object v4

    invoke-virtual {v0, p0, v4}, La/a/a/bj;->b(La/a/a/b/a;La/a/a/a/g;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, La/a/a/b/b/c;->b:Ljava/util/logging/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/b/b/c;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".run() JmDNS "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {p0}, La/a/a/b/b/c;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v0, v1}, La/a/a/b/b/c;->a(La/a/a/bj;La/a/a/i;)La/a/a/i;

    move-result-object v1

    :cond_2
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/b/b/c;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/b/b/c;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".run() exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, La/a/a/b/b/c;->a(Ljava/lang/Throwable;)V

    :goto_2
    invoke-virtual {p0}, La/a/a/b/b/c;->f()V

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw v0

    :cond_3
    invoke-virtual {v1}, La/a/a/i;->v()Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, La/a/a/b/b/c;->b:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/b/b/c;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".run() JmDNS "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/b/b/c;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/b/b/c;->j()La/a/a/a/g;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/b/b/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0, v1}, La/a/a/am;->a(La/a/a/i;)V

    invoke-virtual {p0, v2}, La/a/a/b/b/c;->a(Ljava/util/List;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p0, v2}, La/a/a/b/b/c;->a(Ljava/util/List;)V

    invoke-virtual {p0}, La/a/a/b/b/c;->cancel()Z
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_0

    goto/16 :goto_0
.end method
