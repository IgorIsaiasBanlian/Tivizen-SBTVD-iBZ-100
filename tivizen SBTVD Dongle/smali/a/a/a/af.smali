.class public final La/a/a/af;
.super Ljava/lang/Object;

# interfaces
.implements La/a/a/ae;


# instance fields
.field private final a:La/a/a/am;

.field private final b:Ljava/util/Timer;

.field private final c:Ljava/util/Timer;


# direct methods
.method public constructor <init>(La/a/a/am;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La/a/a/af;->a:La/a/a/am;

    new-instance v0, La/a/a/ag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JmDNS("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, La/a/a/af;->a:La/a/a/am;

    invoke-virtual {v2}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ").Timer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, La/a/a/ag;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, La/a/a/af;->b:Ljava/util/Timer;

    new-instance v0, La/a/a/ag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "JmDNS("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, La/a/a/af;->a:La/a/a/am;

    invoke-virtual {v2}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ").State.Timer"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, La/a/a/ag;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, La/a/a/af;->c:Ljava/util/Timer;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, La/a/a/af;->b:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    return-void
.end method

.method public a(La/a/a/bj;)V
    .locals 2

    new-instance v0, La/a/a/b/a/b;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1, p1}, La/a/a/b/a/b;-><init>(La/a/a/am;La/a/a/bj;)V

    iget-object v1, p0, La/a/a/af;->b:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/a/b;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public a(La/a/a/d;I)V
    .locals 2

    new-instance v0, La/a/a/b/c;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1, p1, p2}, La/a/a/b/c;-><init>(La/a/a/am;La/a/a/d;I)V

    iget-object v1, p0, La/a/a/af;->b:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/c;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    new-instance v0, La/a/a/b/a/c;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1, p1}, La/a/a/b/a/c;-><init>(La/a/a/am;Ljava/lang/String;)V

    iget-object v1, p0, La/a/a/af;->b:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/a/c;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, La/a/a/af;->c:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    return-void
.end method

.method public c()V
    .locals 1

    iget-object v0, p0, La/a/a/af;->b:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, La/a/a/af;->c:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    return-void
.end method

.method public e()V
    .locals 2

    new-instance v0, La/a/a/b/b/d;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1}, La/a/a/b/b/d;-><init>(La/a/a/am;)V

    iget-object v1, p0, La/a/a/af;->c:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/b/d;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public f()V
    .locals 2

    new-instance v0, La/a/a/b/b/a;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1}, La/a/a/b/b/a;-><init>(La/a/a/am;)V

    iget-object v1, p0, La/a/a/af;->c:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/b/a;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public g()V
    .locals 2

    new-instance v0, La/a/a/b/b/e;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1}, La/a/a/b/b/e;-><init>(La/a/a/am;)V

    iget-object v1, p0, La/a/a/af;->c:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/b/e;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public h()V
    .locals 2

    new-instance v0, La/a/a/b/b/b;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1}, La/a/a/b/b/b;-><init>(La/a/a/am;)V

    iget-object v1, p0, La/a/a/af;->c:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/b/b;->a(Ljava/util/Timer;)V

    return-void
.end method

.method public i()V
    .locals 2

    new-instance v0, La/a/a/b/b;

    iget-object v1, p0, La/a/a/af;->a:La/a/a/am;

    invoke-direct {v0, v1}, La/a/a/b/b;-><init>(La/a/a/am;)V

    iget-object v1, p0, La/a/a/af;->b:Ljava/util/Timer;

    invoke-virtual {v0, v1}, La/a/a/b/b;->a(Ljava/util/Timer;)V

    return-void
.end method
