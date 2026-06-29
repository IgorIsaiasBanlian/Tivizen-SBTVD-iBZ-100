.class public La/a/a/aa;
.super La/a/a/t;


# instance fields
.field private final c:[B


# direct methods
.method public constructor <init>(Ljava/lang/String;La/a/a/a/d;ZI[B)V
    .locals 6

    sget-object v2, La/a/a/a/e;->q:La/a/a/a/e;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, La/a/a/t;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V

    if-eqz p5, :cond_0

    array-length v0, p5

    if-lez v0, :cond_0

    :goto_0
    iput-object p5, p0, La/a/a/aa;->c:[B

    return-void

    :cond_0
    sget-object p5, La/a/a/aa;->b:[B

    goto :goto_0
.end method


# virtual methods
.method public a(Z)La/a/g;
    .locals 7

    const/4 v2, 0x0

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/aa;->h()Ljava/util/Map;

    move-result-object v1

    iget-object v6, p0, La/a/a/aa;->c:[B

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    return-object v0
.end method

.method a(La/a/a/j;)V
    .locals 3

    iget-object v0, p0, La/a/a/aa;->c:[B

    const/4 v1, 0x0

    iget-object v2, p0, La/a/a/aa;->c:[B

    array-length v2, v2

    invoke-virtual {p1, v0, v1, v2}, La/a/a/j;->a([BII)V

    return-void
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .locals 6

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/lang/StringBuilder;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " text: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v0, p0, La/a/a/aa;->c:[B

    array-length v0, v0

    const/16 v2, 0x14

    if-le v0, v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, La/a/a/aa;->c:[B

    const/4 v4, 0x0

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "..."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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
    new-instance v0, Ljava/lang/String;

    iget-object v2, p0, La/a/a/aa;->c:[B

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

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

.method a(La/a/a/t;)Z
    .locals 4

    const/4 v0, 0x0

    instance-of v1, p1, La/a/a/aa;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    check-cast p1, La/a/a/aa;

    iget-object v1, p0, La/a/a/aa;->c:[B

    if-nez v1, :cond_2

    iget-object v1, p1, La/a/a/aa;->c:[B

    if-nez v1, :cond_0

    :cond_2
    iget-object v1, p1, La/a/a/aa;->c:[B

    array-length v1, v1

    iget-object v2, p0, La/a/a/aa;->c:[B

    array-length v2, v2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, La/a/a/aa;->c:[B

    array-length v1, v1

    :goto_1
    add-int/lit8 v2, v1, -0x1

    if-lez v1, :cond_3

    iget-object v1, p1, La/a/a/aa;->c:[B

    aget-byte v1, v1, v2

    iget-object v3, p0, La/a/a/aa;->c:[B

    aget-byte v3, v3, v2

    if-ne v1, v3, :cond_0

    move v1, v2

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public b(La/a/a/am;)La/a/f;
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/aa;->a(Z)La/a/g;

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

.method s()[B
    .locals 1

    iget-object v0, p0, La/a/a/aa;->c:[B

    return-object v0
.end method
