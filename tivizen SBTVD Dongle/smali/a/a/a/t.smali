.class public abstract La/a/a/t;
.super La/a/a/c;


# static fields
.field public static final b:[B

.field private static c:Ljava/util/logging/Logger;


# instance fields
.field private d:I

.field private e:J

.field private f:Ljava/net/InetAddress;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    const-class v0, La/a/a/t;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/t;->c:Ljava/util/logging/Logger;

    const/4 v0, 0x1

    new-array v0, v0, [B

    aput-byte v1, v0, v1

    sput-object v0, La/a/a/t;->b:[B

    return-void
.end method

.method constructor <init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI)V
    .locals 2

    invoke-direct {p0, p1, p2, p3, p4}, La/a/a/c;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    iput p5, p0, La/a/a/t;->d:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, La/a/a/t;->e:J

    return-void
.end method


# virtual methods
.method a(I)J
    .locals 6

    iget-wide v0, p0, La/a/a/t;->e:J

    iget v2, p0, La/a/a/t;->d:I

    mul-int/2addr v2, p1

    int-to-long v2, v2

    const-wide/16 v4, 0xa

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public abstract a(Z)La/a/g;
.end method

.method abstract a(La/a/a/j;)V
.end method

.method protected a(Ljava/lang/StringBuilder;)V
    .locals 3

    invoke-super {p0, p1}, La/a/a/c;->a(Ljava/lang/StringBuilder;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " ttl: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, La/a/a/t;->b(J)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, La/a/a/t;->d:I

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

.method public a(Ljava/net/InetAddress;)V
    .locals 0

    iput-object p1, p0, La/a/a/t;->f:Ljava/net/InetAddress;

    return-void
.end method

.method public a(J)Z
    .locals 2

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, La/a/a/t;->a(I)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method abstract a(La/a/a/am;)Z
.end method

.method abstract a(La/a/a/am;J)Z
.end method

.method a(La/a/a/d;)Z
    .locals 6

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1}, La/a/a/d;->i()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, v0}, La/a/a/t;->c(La/a/a/t;)Z
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v2, La/a/a/t;->c:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "suppressedBy() message "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    move v0, v1

    goto :goto_0
.end method

.method abstract a(La/a/a/t;)Z
.end method

.method b(J)I
    .locals 6

    const-wide/16 v0, 0x0

    const/16 v2, 0x64

    invoke-virtual {p0, v2}, La/a/a/t;->a(I)J

    move-result-wide v2

    sub-long/2addr v2, p1

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public abstract b(La/a/a/am;)La/a/f;
.end method

.method b(La/a/a/t;)Z
    .locals 2

    invoke-virtual {p0}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c(J)Z
    .locals 2

    const/16 v0, 0x32

    invoke-virtual {p0, v0}, La/a/a/t;->a(I)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method c(La/a/a/t;)Z
    .locals 2

    invoke-virtual {p0, p1}, La/a/a/t;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p1, La/a/a/t;->d:I

    iget v1, p0, La/a/a/t;->d:I

    div-int/lit8 v1, v1, 0x2

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method d(J)V
    .locals 1

    iput-wide p1, p0, La/a/a/t;->e:J

    const/4 v0, 0x1

    iput v0, p0, La/a/a/t;->d:I

    return-void
.end method

.method d(La/a/a/t;)V
    .locals 2

    iget-wide v0, p1, La/a/a/t;->e:J

    iput-wide v0, p0, La/a/a/t;->e:J

    iget v0, p1, La/a/a/t;->d:I

    iput v0, p0, La/a/a/t;->d:I

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, La/a/a/t;

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, La/a/a/c;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p1, La/a/a/t;

    invoke-virtual {p0, p1}, La/a/a/t;->a(La/a/a/t;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public abstract o()Z
.end method

.method public p()La/a/g;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/t;->a(Z)La/a/g;

    move-result-object v0

    return-object v0
.end method

.method public q()Ljava/net/InetAddress;
    .locals 1

    iget-object v0, p0, La/a/a/t;->f:Ljava/net/InetAddress;

    return-object v0
.end method

.method public r()I
    .locals 1

    iget v0, p0, La/a/a/t;->d:I

    return v0
.end method
