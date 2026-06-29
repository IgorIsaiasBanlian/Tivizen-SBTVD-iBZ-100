.class public Lcom/elgato/eyetv/d/b;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lcom/elgato/eyetv/a/a;Lcom/elgato/eyetv/portablelib/ChannelList;)Ljava/util/ArrayList;
    .locals 11

    const/4 v8, 0x0

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v7, v0

    :goto_0
    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v0

    if-ge v7, v0, :cond_0

    invoke-virtual {p1, v7}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(I)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v10

    sget-boolean v0, Lcom/elgato/eyetv/a;->c:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/d/d;->a()J

    move-result-wide v0

    invoke-virtual {p0, v10}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/a;)Ljava/util/Vector;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/d;->a(JLjava/util/Vector;)Lcom/elgato/eyetv/portablelib/swig/d;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/elgato/eyetv/d/d;->a(JLjava/util/Vector;Lcom/elgato/eyetv/portablelib/swig/d;)Lcom/elgato/eyetv/portablelib/swig/d;

    move-result-object v0

    invoke-static {v3}, Lcom/elgato/eyetv/d/d;->b(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lcom/elgato/eyetv/d/d;->b(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    new-instance v0, Lcom/elgato/eyetv/ui/controls/o;

    invoke-virtual {v10}, Lcom/elgato/eyetv/portablelib/a;->f()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v10}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10}, Lcom/elgato/eyetv/portablelib/a;->j()I

    move-result v6

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/o;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v10}, Lcom/elgato/eyetv/ui/controls/m;->a(Ljava/lang/Object;)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_0

    :cond_0
    return-object v9

    :cond_1
    move-object v5, v8

    move-object v4, v8

    goto :goto_1
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/ChannelList;)Ljava/util/ArrayList;
    .locals 8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(I)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v2

    new-instance v3, Lcom/elgato/eyetv/ui/controls/q;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/a;->f()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/a;->j()I

    move-result v6

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/elgato/eyetv/ui/controls/q;-><init>(JILjava/lang/String;)V

    invoke-virtual {v3, v2}, Lcom/elgato/eyetv/ui/controls/m;->a(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static a(Lcom/elgato/eyetv/a/a;)Z
    .locals 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->C()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->C()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->J()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->K()I

    move-result v2

    if-ne v1, v2, :cond_1

    :cond_0
    move v0, v1

    :cond_1
    return v0
.end method
