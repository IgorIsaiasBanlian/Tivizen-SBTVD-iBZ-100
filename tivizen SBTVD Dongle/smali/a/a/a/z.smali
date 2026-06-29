.class public La/a/a/z;
.super La/a/a/t;


# static fields
.field private static c:Ljava/util/logging/Logger;


# instance fields
.field private final d:I

.field private final e:I

.field private final f:I

.field private final g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/z;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/z;->c:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;La/a/a/a/d;ZIIIILjava/lang/String;)V
    .locals 6

    sget-object v2, La/a/a/a/e;->H:La/a/a/a/e;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, La/a/a/t;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V

    iput p5, p0, La/a/a/z;->d:I

    iput p6, p0, La/a/a/z;->e:I

    iput p7, p0, La/a/a/z;->f:I

    iput-object p8, p0, La/a/a/z;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Z)La/a/g;
    .locals 7

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/z;->h()Ljava/util/Map;

    move-result-object v1

    iget v2, p0, La/a/a/z;->f:I

    iget v3, p0, La/a/a/z;->e:I

    iget v4, p0, La/a/a/z;->d:I

    iget-object v6, p0, La/a/a/z;->g:Ljava/lang/String;

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZLjava/lang/String;)V

    return-object v0
.end method

.method a(La/a/a/j;)V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, La/a/a/z;->d:I

    invoke-virtual {p1, v0}, La/a/a/j;->b(I)V

    iget v0, p0, La/a/a/z;->e:I

    invoke-virtual {p1, v0}, La/a/a/j;->b(I)V

    iget v0, p0, La/a/a/z;->f:I

    invoke-virtual {p1, v0}, La/a/a/j;->b(I)V

    sget-boolean v0, La/a/a/d;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/z;->g:Ljava/lang/String;

    invoke-virtual {p1, v0}, La/a/a/j;->a(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, La/a/a/z;->g:Ljava/lang/String;

    iget-object v1, p0, La/a/a/z;->g:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v0, v2, v1}, La/a/a/j;->a(Ljava/lang/String;II)V

    invoke-virtual {p1, v2}, La/a/a/j;->a(I)V

    goto :goto_0
.end method

.method protected a(Ljava/io/DataOutputStream;)V
    .locals 2

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/io/DataOutputStream;)V

    iget v0, p0, La/a/a/z;->d:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget v0, p0, La/a/a/z;->e:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    iget v0, p0, La/a/a/z;->f:I

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->writeShort(I)V

    :try_start_0
    iget-object v0, p0, La/a/a/z;->g:Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .locals 2

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/lang/StringBuilder;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " server: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, La/a/a/z;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, La/a/a/z;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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
    .locals 6

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/z;->d()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/bj;

    if-eqz v0, :cond_2

    iget v1, p0, La/a/a/z;->f:I

    invoke-virtual {v0}, La/a/a/bj;->i()I

    move-result v2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, La/a/a/z;->g:Ljava/lang/String;

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v2

    invoke-virtual {v2}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    sget-object v1, La/a/a/z;->c:Ljava/util/logging/Logger;

    const-string v2, "handleResponse() Denial detected"

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {v0}, La/a/a/bj;->A()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, La/a/a/be;->a()La/a/a/bb;

    move-result-object v2

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v3

    invoke-virtual {v3}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v4

    sget-object v5, La/a/a/bf;->b:La/a/a/bf;

    invoke-interface {v2, v3, v4, v5}, La/a/a/bb;->a(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/bf;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, La/a/a/bj;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/a/z;->c:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleResponse() New unique name chose:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v0}, La/a/a/bj;->x()Z

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method a(La/a/a/am;J)Z
    .locals 11

    const/4 v3, 0x1

    const/4 v10, 0x0

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/z;->d()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, La/a/a/bj;

    if-eqz v9, :cond_5

    invoke-virtual {v9}, La/a/a/bj;->B()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v9}, La/a/a/bj;->C()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_0
    iget v0, p0, La/a/a/z;->f:I

    invoke-virtual {v9}, La/a/a/bj;->i()I

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, La/a/a/z;->g:Ljava/lang/String;

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    :cond_1
    sget-object v0, La/a/a/z;->c:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleQuery() Conflicting probe detected from: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/z;->q()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    new-instance v0, La/a/a/z;

    invoke-virtual {v9}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    const/16 v4, 0xe10

    invoke-virtual {v9}, La/a/a/bj;->j()I

    move-result v5

    invoke-virtual {v9}, La/a/a/bj;->k()I

    move-result v6

    invoke-virtual {v9}, La/a/a/bj;->i()I

    move-result v7

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v8

    invoke-virtual {v8}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, La/a/a/z;-><init>(Ljava/lang/String;La/a/a/a/d;ZIIIILjava/lang/String;)V

    :try_start_0
    invoke-virtual {p1}, La/a/a/am;->x()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/z;->q()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, La/a/a/z;->c:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Got conflicting probe from ourselves\nincoming: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, La/a/a/z;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "local   : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, La/a/a/z;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    invoke-virtual {p0, v0}, La/a/a/z;->e(La/a/a/c;)I

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, La/a/a/z;->c:Ljava/util/logging/Logger;

    const-string v1, "handleQuery() Ignoring a identical service query"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    move v3, v10

    :goto_1
    return v3

    :catch_0
    move-exception v1

    sget-object v2, La/a/a/z;->c:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v5, "IOException"

    invoke-virtual {v2, v4, v5, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v9}, La/a/a/bj;->A()Z

    move-result v1

    if-eqz v1, :cond_4

    if-lez v0, :cond_4

    invoke-virtual {v9}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, La/a/a/be;->a()La/a/a/bb;

    move-result-object v1

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v2

    invoke-virtual {v2}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v9}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v4

    sget-object v5, La/a/a/bf;->b:La/a/a/bf;

    invoke-interface {v1, v2, v4, v5}, La/a/a/bb;->a(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/bf;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, La/a/a/bj;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v9}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, La/a/a/z;->c:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleQuery() Lost tie break: new unique name chosen:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v9}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {v9}, La/a/a/bj;->x()Z

    goto :goto_1

    :cond_4
    move v3, v10

    goto :goto_1

    :cond_5
    move v3, v10

    goto :goto_1
.end method

.method a(La/a/a/t;)Z
    .locals 3

    const/4 v0, 0x0

    instance-of v1, p1, La/a/a/z;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    check-cast p1, La/a/a/z;

    iget v1, p0, La/a/a/z;->d:I

    iget v2, p1, La/a/a/z;->d:I

    if-ne v1, v2, :cond_0

    iget v1, p0, La/a/a/z;->e:I

    iget v2, p1, La/a/a/z;->e:I

    if-ne v1, v2, :cond_0

    iget v1, p0, La/a/a/z;->f:I

    iget v2, p1, La/a/a/z;->f:I

    if-ne v1, v2, :cond_0

    iget-object v1, p0, La/a/a/z;->g:Ljava/lang/String;

    iget-object v2, p1, La/a/a/z;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public b(La/a/a/am;)La/a/f;
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/z;->a(Z)La/a/g;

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

.method s()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/z;->g:Ljava/lang/String;

    return-object v0
.end method

.method public t()I
    .locals 1

    iget v0, p0, La/a/a/z;->d:I

    return v0
.end method

.method public u()I
    .locals 1

    iget v0, p0, La/a/a/z;->e:I

    return v0
.end method

.method public v()I
    .locals 1

    iget v0, p0, La/a/a/z;->f:I

    return v0
.end method
