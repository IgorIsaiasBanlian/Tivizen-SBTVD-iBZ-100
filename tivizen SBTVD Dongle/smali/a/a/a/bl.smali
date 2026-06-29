.class final La/a/a/bl;
.super La/a/a/ad;


# instance fields
.field private final c:La/a/a/bj;


# direct methods
.method public constructor <init>(La/a/a/bj;)V
    .locals 0

    invoke-direct {p0}, La/a/a/ad;-><init>()V

    iput-object p1, p0, La/a/a/bl;->c:La/a/a/bj;

    return-void
.end method


# virtual methods
.method public a(La/a/a/am;)V
    .locals 0

    invoke-super {p0, p1}, La/a/a/ad;->a(La/a/a/am;)V

    return-void
.end method

.method protected c(La/a/a/b/a;)V
    .locals 2

    invoke-super {p0, p1}, La/a/a/ad;->c(La/a/a/b/a;)V

    iget-object v0, p0, La/a/a/bl;->a:La/a/a/b/a;

    if-nez v0, :cond_2

    iget-object v0, p0, La/a/a/bl;->c:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->F()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, La/a/a/bl;->lock()V

    :try_start_0
    iget-object v0, p0, La/a/a/bl;->a:La/a/a/b/a;

    if-nez v0, :cond_1

    iget-object v0, p0, La/a/a/bl;->c:La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->F()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, La/a/a/bl;->b:La/a/a/a/g;

    invoke-virtual {v0}, La/a/a/a/g;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/a/g;->d:La/a/a/a/g;

    invoke-virtual {p0, v0}, La/a/a/bl;->a(La/a/a/a/g;)V

    invoke-virtual {p0}, La/a/a/bl;->a()La/a/a/am;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/bl;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->f()V

    :cond_0
    iget-object v0, p0, La/a/a/bl;->c:La/a/a/bj;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, La/a/a/bj;->a(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    invoke-virtual {p0}, La/a/a/bl;->unlock()V

    :cond_2
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/bl;->unlock()V

    throw v0
.end method
