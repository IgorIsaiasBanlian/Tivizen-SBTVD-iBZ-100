.class La/a/a/m;
.super La/a/a/k;


# direct methods
.method constructor <init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, La/a/a/k;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    return-void
.end method


# virtual methods
.method public a(La/a/a/am;Ljava/util/Set;)V
    .locals 5

    invoke-virtual {p0}, La/a/a/m;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/m;->f()La/a/a/a/d;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/m;->g()Z

    move-result v2

    const/16 v3, 0xe10

    invoke-virtual {v0, v1, v2, v3}, La/a/a/aj;->a(La/a/a/a/d;ZI)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, La/a/a/am;->I()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, La/a/a/q;

    invoke-virtual {p0}, La/a/a/m;->b()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/e;->m:La/a/a/a/e;

    invoke-virtual {p0}, La/a/a/m;->f()La/a/a/a/d;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/m;->g()Z

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, La/a/a/q;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    invoke-virtual {v0, p1, p2}, La/a/a/k;->a(La/a/a/am;Ljava/util/Set;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/bj;

    invoke-virtual {p0, p1, p2, v0}, La/a/a/m;->a(La/a/a/am;Ljava/util/Set;La/a/a/bj;)V

    goto :goto_0
.end method

.method public a(La/a/a/am;)Z
    .locals 2

    invoke-virtual {p0}, La/a/a/m;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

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

.method public d(La/a/a/c;)Z
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
