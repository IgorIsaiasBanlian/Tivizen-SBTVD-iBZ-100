.class public La/a/a/b/a/c;
.super La/a/a/b/a/a;


# instance fields
.field private final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(La/a/a/am;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, La/a/a/b/a/a;-><init>(La/a/a/am;)V

    iput-object p2, p0, La/a/a/b/a/c;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected a(La/a/a/i;)La/a/a/i;
    .locals 4

    iget-object v0, p0, La/a/a/b/a/c;->b:Ljava/lang/String;

    sget-object v1, La/a/a/a/e;->m:La/a/a/a/e;

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, La/a/a/b/a/c;->a(La/a/a/i;La/a/a/k;)La/a/a/i;

    move-result-object v0

    return-object v0
.end method

.method protected b(La/a/a/i;)La/a/a/i;
    .locals 9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p0}, La/a/a/b/a/c;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, La/a/g;

    new-instance v0, La/a/a/y;

    invoke-virtual {v5}, La/a/g;->b()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    const/4 v3, 0x0

    const/16 v4, 0xe10

    invoke-virtual {v5}, La/a/g;->d()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    invoke-virtual {p0, p1, v0, v6, v7}, La/a/a/b/a/c;->a(La/a/a/i;La/a/a/t;J)La/a/a/i;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public b()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ServiceResolver("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/b/a/c;->a()La/a/a/am;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/a/c;->a()La/a/a/am;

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
    .locals 1

    const-string v0, "querying service"

    return-object v0
.end method
