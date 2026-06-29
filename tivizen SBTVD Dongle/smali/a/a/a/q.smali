.class La/a/a/q;
.super La/a/a/k;


# direct methods
.method constructor <init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, La/a/a/k;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    return-void
.end method


# virtual methods
.method public a(La/a/a/am;Ljava/util/Set;)V
    .locals 7

    const/16 v4, 0xe10

    const/4 v3, 0x0

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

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

    invoke-virtual {p0, p1, p2, v0}, La/a/a/q;->a(La/a/a/am;Ljava/util/Set;La/a/a/bj;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, La/a/a/q;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, La/a/a/am;->I()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1}, La/a/a/am;->I()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, La/a/a/aw;

    new-instance v0, La/a/a/y;

    const-string v1, "_services._dns-sd._udp.local."

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {v5}, La/a/a/aw;->a()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, La/a/a/q;->k()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, La/a/a/q;->h()Ljava/util/Map;

    move-result-object v0

    sget-object v1, La/a/h;->d:La/a/h;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, La/a/a/q;->l()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    sget-object v1, La/a/a/a/e;->b:La/a/a/a/e;

    invoke-virtual {v0, v1, v3, v4}, La/a/a/aj;->b(La/a/a/a/e;ZI)La/a/a/y;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {p0}, La/a/a/q;->m()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    sget-object v1, La/a/a/a/e;->C:La/a/a/a/e;

    invoke-virtual {v0, v1, v3, v4}, La/a/a/aj;->b(La/a/a/a/e;ZI)La/a/a/y;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_3
    return-void

    :cond_4
    const-string v1, ""

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, La/a/a/q;->j()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_3
.end method
