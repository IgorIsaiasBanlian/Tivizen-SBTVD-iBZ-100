.class public La/a/a/b/a/b;
.super La/a/a/b/a/a;


# instance fields
.field private final b:La/a/a/bj;


# direct methods
.method public constructor <init>(La/a/a/am;La/a/a/bj;)V
    .locals 5

    invoke-direct {p0, p1}, La/a/a/b/a/a;-><init>(La/a/a/am;)V

    iput-object p2, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {p2, v0}, La/a/a/bj;->a(La/a/a/am;)V

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {p2}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/e;->ag:La/a/a/a/e;

    sget-object v3, La/a/a/a/d;->b:La/a/a/a/d;

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, La/a/a/am;->a(La/a/a/g;La/a/a/k;)V

    return-void
.end method


# virtual methods
.method protected a(La/a/a/i;)La/a/a/i;
    .locals 5

    const/4 v4, 0x0

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->a()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v0

    sget-object v1, La/a/a/a/e;->H:La/a/a/a/e;

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-static {v0, v1, v2, v4}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/k;)La/a/a/i;

    move-result-object v0

    iget-object v1, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v1}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/e;->q:La/a/a/a/e;

    sget-object v3, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-static {v1, v2, v3, v4}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/k;)La/a/a/i;

    move-result-object p1

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v0

    sget-object v1, La/a/a/a/e;->b:La/a/a/a/e;

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-static {v0, v1, v2, v4}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/k;)La/a/a/i;

    move-result-object v0

    iget-object v1, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v1}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/e;->C:La/a/a/a/e;

    sget-object v3, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-static {v1, v2, v3, v4}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/k;)La/a/a/i;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method protected b(La/a/a/i;)La/a/a/i;
    .locals 7

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->a()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    iget-object v1, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v1}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v4, La/a/a/a/e;->H:La/a/a/a/e;

    sget-object v5, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {v0, v1, v4, v5}, La/a/a/a;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)La/a/a/c;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, p1, v0, v2, v3}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/t;J)La/a/a/i;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    iget-object v4, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v4}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v4

    sget-object v5, La/a/a/a/e;->q:La/a/a/a/e;

    sget-object v6, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {v0, v4, v5, v6}, La/a/a/a;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)La/a/a/c;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, v1, v0, v2, v3}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/t;J)La/a/a/i;

    move-result-object v0

    iget-object v1, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v1}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/am;->u()La/a/a/a;

    move-result-object v1

    iget-object v4, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v4}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v4

    sget-object v5, La/a/a/a/e;->b:La/a/a/a/e;

    sget-object v6, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {v1, v4, v5, v6}, La/a/a/a;->b(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v1, v0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, v1, v0, v2, v3}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/t;J)La/a/a/i;

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    iget-object v4, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v4}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v4

    sget-object v5, La/a/a/a/e;->C:La/a/a/a/e;

    sget-object v6, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {v0, v4, v5, v6}, La/a/a/a;->b(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, v1, v0, v2, v3}, La/a/a/b/a/b;->a(La/a/a/i;La/a/a/t;J)La/a/a/i;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v0

    :cond_2
    :goto_2
    return-object v1

    :cond_3
    move-object v1, p1

    goto :goto_2
.end method

.method public b()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServiceInfoResolver("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method protected c()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "querying service info: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "null"

    goto :goto_0
.end method

.method public cancel()Z
    .locals 3

    invoke-super {p0}, La/a/a/b/a/a;->cancel()Z

    move-result v0

    iget-object v1, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v1}, La/a/a/bj;->n()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, La/a/a/b/a/b;->a()La/a/a/am;

    move-result-object v1

    iget-object v2, p0, La/a/a/b/a/b;->b:La/a/a/bj;

    invoke-virtual {v1, v2}, La/a/a/am;->a(La/a/a/g;)V

    :cond_0
    return v0
.end method
