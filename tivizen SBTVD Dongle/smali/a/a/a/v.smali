.class public La/a/a/v;
.super La/a/a/t;


# instance fields
.field c:Ljava/lang/String;

.field d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;Ljava/lang/String;)V
    .locals 6

    sget-object v2, La/a/a/a/e;->n:La/a/a/a/e;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, La/a/a/t;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V

    iput-object p5, p0, La/a/a/v;->d:Ljava/lang/String;

    iput-object p6, p0, La/a/a/v;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Z)La/a/g;
    .locals 7

    const/4 v2, 0x0

    new-instance v6, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {v6, v0}, Ljava/util/HashMap;-><init>(I)V

    const-string v0, "cpu"

    iget-object v1, p0, La/a/a/v;->d:Ljava/lang/String;

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "os"

    iget-object v1, p0, La/a/a/v;->c:Ljava/lang/String;

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/v;->h()Ljava/util/Map;

    move-result-object v1

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZLjava/util/Map;)V

    return-object v0
.end method

.method a(La/a/a/j;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, La/a/a/v;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v0, v1, v2}, La/a/a/j;->a(Ljava/lang/String;II)V

    return-void
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .locals 2

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/lang/StringBuilder;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " cpu: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/v;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' os: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/v;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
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

.method a(La/a/a/t;)Z
    .locals 3

    const/4 v0, 0x0

    instance-of v1, p1, La/a/a/v;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    check-cast p1, La/a/a/v;

    iget-object v1, p0, La/a/a/v;->d:Ljava/lang/String;

    if-nez v1, :cond_2

    iget-object v1, p1, La/a/a/v;->d:Ljava/lang/String;

    if-nez v1, :cond_0

    :cond_2
    iget-object v1, p0, La/a/a/v;->c:Ljava/lang/String;

    if-nez v1, :cond_3

    iget-object v1, p1, La/a/a/v;->c:Ljava/lang/String;

    if-nez v1, :cond_0

    :cond_3
    iget-object v1, p0, La/a/a/v;->d:Ljava/lang/String;

    iget-object v2, p1, La/a/a/v;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, La/a/a/v;->c:Ljava/lang/String;

    iget-object v2, p1, La/a/a/v;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public b(La/a/a/am;)La/a/f;
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/v;->a(Z)La/a/g;

    move-result-object v1

    move-object v0, v1

    check-cast v0, La/a/a/bj;

    invoke-virtual {v0, p1}, La/a/a/bj;->a(La/a/a/am;)V

    new-instance v0, La/a/a/bi;

    invoke-virtual {v1}, La/a/g;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, La/a/g;->c()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p1, v2, v3, v1}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    return-object v0
.end method

.method public o()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
