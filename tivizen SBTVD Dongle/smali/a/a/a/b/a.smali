.class public abstract La/a/a/b/a;
.super Ljava/util/TimerTask;


# instance fields
.field private final a:La/a/a/am;


# direct methods
.method protected constructor <init>(La/a/a/am;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    iput-object p1, p0, La/a/a/b/a;->a:La/a/a/am;

    return-void
.end method


# virtual methods
.method public a()La/a/a/am;
    .locals 1

    iget-object v0, p0, La/a/a/b/a;->a:La/a/a/am;

    return-object v0
.end method

.method public a(La/a/a/i;La/a/a/d;La/a/a/t;)La/a/a/i;
    .locals 5

    :try_start_0
    invoke-virtual {p1, p2, p3}, La/a/a/i;->a(La/a/a/d;La/a/a/t;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    :catch_0
    move-exception v0

    invoke-virtual {p1}, La/a/a/i;->e()I

    move-result v0

    invoke-virtual {p1}, La/a/a/i;->f()Z

    move-result v1

    invoke-virtual {p1}, La/a/a/i;->c()I

    move-result v2

    invoke-virtual {p1}, La/a/a/i;->d()I

    move-result v3

    or-int/lit16 v4, v0, 0x200

    invoke-virtual {p1, v4}, La/a/a/i;->b(I)V

    invoke-virtual {p1, v3}, La/a/a/i;->a(I)V

    iget-object v3, p0, La/a/a/b/a;->a:La/a/a/am;

    invoke-virtual {v3, p1}, La/a/a/am;->a(La/a/a/i;)V

    new-instance p1, La/a/a/i;

    invoke-direct {p1, v0, v1, v2}, La/a/a/i;-><init>(IZI)V

    invoke-virtual {p1, p2, p3}, La/a/a/i;->a(La/a/a/d;La/a/a/t;)V

    goto :goto_0
.end method

.method public a(La/a/a/i;La/a/a/k;)La/a/a/i;
    .locals 5

    :try_start_0
    invoke-virtual {p1, p2}, La/a/a/i;->a(La/a/a/k;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    :catch_0
    move-exception v0

    invoke-virtual {p1}, La/a/a/i;->e()I

    move-result v0

    invoke-virtual {p1}, La/a/a/i;->f()Z

    move-result v1

    invoke-virtual {p1}, La/a/a/i;->c()I

    move-result v2

    invoke-virtual {p1}, La/a/a/i;->d()I

    move-result v3

    or-int/lit16 v4, v0, 0x200

    invoke-virtual {p1, v4}, La/a/a/i;->b(I)V

    invoke-virtual {p1, v3}, La/a/a/i;->a(I)V

    iget-object v3, p0, La/a/a/b/a;->a:La/a/a/am;

    invoke-virtual {v3, p1}, La/a/a/am;->a(La/a/a/i;)V

    new-instance p1, La/a/a/i;

    invoke-direct {p1, v0, v1, v2}, La/a/a/i;-><init>(IZI)V

    invoke-virtual {p1, p2}, La/a/a/i;->a(La/a/a/k;)V

    goto :goto_0
.end method

.method public a(La/a/a/i;La/a/a/t;)La/a/a/i;
    .locals 5

    :try_start_0
    invoke-virtual {p1, p2}, La/a/a/i;->a(La/a/a/t;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    :catch_0
    move-exception v0

    invoke-virtual {p1}, La/a/a/i;->e()I

    move-result v0

    invoke-virtual {p1}, La/a/a/i;->f()Z

    move-result v1

    invoke-virtual {p1}, La/a/a/i;->c()I

    move-result v2

    invoke-virtual {p1}, La/a/a/i;->d()I

    move-result v3

    or-int/lit16 v4, v0, 0x200

    invoke-virtual {p1, v4}, La/a/a/i;->b(I)V

    invoke-virtual {p1, v3}, La/a/a/i;->a(I)V

    iget-object v3, p0, La/a/a/b/a;->a:La/a/a/am;

    invoke-virtual {v3, p1}, La/a/a/am;->a(La/a/a/i;)V

    new-instance p1, La/a/a/i;

    invoke-direct {p1, v0, v1, v2}, La/a/a/i;-><init>(IZI)V

    invoke-virtual {p1, p2}, La/a/a/i;->a(La/a/a/t;)V

    goto :goto_0
.end method

.method public a(La/a/a/i;La/a/a/t;J)La/a/a/i;
    .locals 5

    :try_start_0
    invoke-virtual {p1, p2, p3, p4}, La/a/a/i;->a(La/a/a/t;J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object p1

    :catch_0
    move-exception v0

    invoke-virtual {p1}, La/a/a/i;->e()I

    move-result v0

    invoke-virtual {p1}, La/a/a/i;->f()Z

    move-result v1

    invoke-virtual {p1}, La/a/a/i;->c()I

    move-result v2

    invoke-virtual {p1}, La/a/a/i;->d()I

    move-result v3

    or-int/lit16 v4, v0, 0x200

    invoke-virtual {p1, v4}, La/a/a/i;->b(I)V

    invoke-virtual {p1, v3}, La/a/a/i;->a(I)V

    iget-object v3, p0, La/a/a/b/a;->a:La/a/a/am;

    invoke-virtual {v3, p1}, La/a/a/am;->a(La/a/a/i;)V

    new-instance p1, La/a/a/i;

    invoke-direct {p1, v0, v1, v2}, La/a/a/i;-><init>(IZI)V

    invoke-virtual {p1, p2, p3, p4}, La/a/a/i;->a(La/a/a/t;J)V

    goto :goto_0
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, La/a/a/b/a;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
