.class public La/a/a/y;
.super La/a/a/t;


# instance fields
.field private final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V
    .locals 6

    sget-object v2, La/a/a/a/e;->m:La/a/a/a/e;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, La/a/a/t;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V

    iput-object p5, p0, La/a/a/y;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Z)La/a/g;
    .locals 7

    const/4 v6, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0}, La/a/a/y;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/y;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/a/a/bj;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    new-instance v0, La/a/a/bj;

    check-cast v6, [B

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, La/a/a/y;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/y;->h()Ljava/util/Map;

    move-result-object v1

    check-cast v6, [B

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, La/a/a/y;->j()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/y;->h()Ljava/util/Map;

    move-result-object v1

    check-cast v6, [B

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, La/a/a/y;->s()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/a/a/bj;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    sget-object v0, La/a/h;->e:La/a/h;

    invoke-virtual {p0}, La/a/a/y;->h()Ljava/util/Map;

    move-result-object v3

    sget-object v4, La/a/h;->e:La/a/h;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/y;->s()Ljava/lang/String;

    move-result-object v6

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZLjava/lang/String;)V

    goto :goto_0
.end method

.method a(La/a/a/j;)V
    .locals 1

    iget-object v0, p0, La/a/a/y;->c:Ljava/lang/String;

    invoke-virtual {p1, v0}, La/a/a/j;->a(Ljava/lang/String;)V

    return-void
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .locals 2

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/lang/StringBuilder;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " alias: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, La/a/a/y;->c:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/y;->c:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_0
    const-string v0, "null"

    goto :goto_0
.end method

.method a(La/a/a/am;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method a(La/a/a/am;J)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public a(La/a/a/c;)Z
    .locals 1

    invoke-super {p0, p1}, La/a/a/t;->a(La/a/a/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    instance-of v0, p1, La/a/a/y;

    if-eqz v0, :cond_0

    check-cast p1, La/a/a/y;

    invoke-virtual {p0, p1}, La/a/a/y;->a(La/a/a/t;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method a(La/a/a/t;)Z
    .locals 2

    const/4 v0, 0x0

    instance-of v1, p1, La/a/a/y;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    check-cast p1, La/a/a/y;

    iget-object v1, p0, La/a/a/y;->c:Ljava/lang/String;

    if-nez v1, :cond_2

    iget-object v1, p1, La/a/a/y;->c:Ljava/lang/String;

    if-nez v1, :cond_0

    :cond_2
    iget-object v0, p0, La/a/a/y;->c:Ljava/lang/String;

    iget-object v1, p1, La/a/a/y;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public b(La/a/a/am;)La/a/f;
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/y;->a(Z)La/a/g;

    move-result-object v1

    move-object v0, v1

    check-cast v0, La/a/a/bj;

    invoke-virtual {v0, p1}, La/a/a/bj;->a(La/a/a/am;)V

    invoke-virtual {v1}, La/a/g;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/y;->s()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, La/a/a/am;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, La/a/a/bi;

    invoke-direct {v3, p1, v0, v2, v1}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    return-object v3
.end method

.method public o()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method s()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/y;->c:Ljava/lang/String;

    return-object v0
.end method
