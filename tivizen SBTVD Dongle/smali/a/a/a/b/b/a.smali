.class public La/a/a/b/b/a;
.super La/a/a/b/b/c;


# static fields
.field static a:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/b/b/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/b/b/a;->a:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(La/a/a/am;)V
    .locals 1

    invoke-static {}, La/a/a/b/b/a;->g()I

    move-result v0

    invoke-direct {p0, p1, v0}, La/a/a/b/b/c;-><init>(La/a/a/am;I)V

    sget-object v0, La/a/a/a/g;->d:La/a/a/a/g;

    invoke-virtual {p0, v0}, La/a/a/b/b/a;->b(La/a/a/a/g;)V

    sget-object v0, La/a/a/a/g;->d:La/a/a/a/g;

    invoke-virtual {p0, v0}, La/a/a/b/b/a;->a(La/a/a/a/g;)V

    return-void
.end method


# virtual methods
.method protected a(La/a/a/bj;La/a/a/i;)La/a/a/i;
    .locals 4

    sget-object v0, La/a/a/a/d;->g:La/a/a/a/d;

    const/4 v1, 0x1

    invoke-virtual {p0}, La/a/a/b/b/a;->h()I

    move-result v2

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v3

    invoke-virtual {v3}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v3

    invoke-virtual {p1, v0, v1, v2, v3}, La/a/a/bj;->a(La/a/a/a/d;ZILa/a/a/aj;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const/4 v2, 0x0

    invoke-virtual {p0, p2, v2, v0}, La/a/a/b/b/a;->a(La/a/a/i;La/a/a/d;La/a/a/t;)La/a/a/i;

    move-result-object p2

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method protected a(La/a/a/i;)La/a/a/i;
    .locals 4

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    sget-object v1, La/a/a/a/d;->g:La/a/a/a/d;

    const/4 v2, 0x1

    invoke-virtual {p0}, La/a/a/b/b/a;->h()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, La/a/a/aj;->a(La/a/a/a/d;ZI)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v0}, La/a/a/b/b/a;->a(La/a/a/i;La/a/a/d;La/a/a/t;)La/a/a/i;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method protected a(Ljava/lang/Throwable;)V
    .locals 1

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->z()V

    return-void
.end method

.method public a(Ljava/util/Timer;)V
    .locals 6

    const-wide/16 v2, 0x3e8

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->r()Z

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p1

    move-object v1, p0

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_0
    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Announcer("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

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

.method public c()Ljava/lang/String;
    .locals 1

    const-string v0, "announcing"

    return-object v0
.end method

.method public cancel()Z
    .locals 1

    invoke-virtual {p0}, La/a/a/b/b/a;->i()V

    invoke-super {p0}, La/a/a/b/b/c;->cancel()Z

    move-result v0

    return v0
.end method

.method protected d()Z
    .locals 1

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->r()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected e()La/a/a/i;
    .locals 2

    new-instance v0, La/a/a/i;

    const v1, 0x8400

    invoke-direct {v0, v1}, La/a/a/i;-><init>(I)V

    return-object v0
.end method

.method protected f()V
    .locals 1

    invoke-virtual {p0}, La/a/a/b/b/a;->j()La/a/a/a/g;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/a/g;->a()La/a/a/a/g;

    move-result-object v0

    invoke-virtual {p0, v0}, La/a/a/b/b/a;->b(La/a/a/a/g;)V

    invoke-virtual {p0}, La/a/a/b/b/a;->j()La/a/a/a/g;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/a/g;->d()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/b/a;->cancel()Z

    invoke-virtual {p0}, La/a/a/b/b/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->g()V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, La/a/a/b/b/c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " state: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/b/b/a;->j()La/a/a/a/g;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
