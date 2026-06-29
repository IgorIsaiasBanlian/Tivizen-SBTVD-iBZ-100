.class public abstract La/a/a/u;
.super La/a/a/t;


# static fields
.field private static d:Ljava/util/logging/Logger;


# instance fields
.field c:Ljava/net/InetAddress;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/u;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/u;->d:Ljava/util/logging/Logger;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZILjava/net/InetAddress;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, La/a/a/t;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V

    iput-object p6, p0, La/a/a/u;->c:Ljava/net/InetAddress;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI[B)V
    .locals 4

    invoke-direct/range {p0 .. p5}, La/a/a/t;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V

    :try_start_0
    invoke-static {p6}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, La/a/a/u;->c:Ljava/net/InetAddress;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/u;->d:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "Address() exception "

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method


# virtual methods
.method public a(Z)La/a/g;
    .locals 7

    const/4 v2, 0x0

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/u;->h()Ljava/util/Map;

    move-result-object v1

    const/4 v6, 0x0

    check-cast v6, [B

    move v3, v2

    move v4, v2

    move v5, p1

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    return-object v0
.end method

.method protected a(Ljava/io/DataOutputStream;)V
    .locals 3

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/io/DataOutputStream;)V

    invoke-virtual {p0}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v1

    const/4 v0, 0x0

    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_0

    aget-byte v2, v1, v0

    invoke-virtual {p1, v2}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .locals 2

    invoke-super {p0, p1}, La/a/a/t;->a(Ljava/lang/StringBuilder;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " address: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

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
    .locals 2

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-virtual {v0, p0}, La/a/a/aj;->a(La/a/a/u;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, La/a/a/u;->d:Ljava/util/logging/Logger;

    const-string v1, "handleResponse() Denial detected"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p1}, La/a/a/am;->o()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/aj;->f()Ljava/lang/String;

    invoke-virtual {p1}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/a;->clear()V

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

    invoke-virtual {v0}, La/a/a/bj;->x()Z

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, La/a/a/am;->j()Z

    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method a(La/a/a/am;J)Z
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {v1, p0}, La/a/a/aj;->a(La/a/a/u;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/u;->e()La/a/a/a/e;

    move-result-object v2

    invoke-virtual {p0}, La/a/a/u;->g()Z

    move-result v3

    const/16 v4, 0xe10

    invoke-virtual {v1, v2, v3, v4}, La/a/a/aj;->a(La/a/a/a/e;ZI)La/a/a/u;

    move-result-object v1

    invoke-virtual {p0, v1}, La/a/a/u;->e(La/a/a/c;)I

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, La/a/a/u;->d:Ljava/util/logging/Logger;

    const-string v2, "handleQuery() Ignoring an identical address query"

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return v0

    :cond_1
    sget-object v0, La/a/a/u;->d:Ljava/util/logging/Logger;

    const-string v2, "handleQuery() Conflicting query detected."

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p1}, La/a/a/am;->o()Z

    move-result v0

    if-eqz v0, :cond_2

    if-lez v1, :cond_2

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/aj;->f()Ljava/lang/String;

    invoke-virtual {p1}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/a;->clear()V

    invoke-virtual {p1}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    check-cast v0, La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->x()Z

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, La/a/a/am;->j()Z

    const/4 v0, 0x1

    goto :goto_0
.end method

.method a(La/a/a/t;)Z
    .locals 2

    const/4 v0, 0x0

    instance-of v1, p1, La/a/a/u;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    check-cast p1, La/a/a/u;

    invoke-virtual {p0}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v1

    if-nez v1, :cond_0

    :cond_2
    invoke-virtual {p0}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0
.end method

.method public b(La/a/a/am;)La/a/f;
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/u;->a(Z)La/a/g;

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

.method e(La/a/a/t;)Z
    .locals 2

    invoke-virtual {p0}, La/a/a/u;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/t;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public o()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method s()Ljava/net/InetAddress;
    .locals 1

    iget-object v0, p0, La/a/a/u;->c:Ljava/net/InetAddress;

    return-object v0
.end method
