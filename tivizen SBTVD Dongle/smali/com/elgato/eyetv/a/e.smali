.class public Lcom/elgato/eyetv/a/e;
.super Ljava/lang/Object;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/a/a;

.field private b:Z

.field private c:Z

.field private d:I

.field private e:Lcom/elgato/eyetv/a/f;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/a/a;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/elgato/eyetv/a/e;->a:Lcom/elgato/eyetv/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lcom/elgato/eyetv/a/e;->b:Z

    iput-boolean v0, p0, Lcom/elgato/eyetv/a/e;->c:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/a/e;->d:I

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/a/e;->d:I

    return-void
.end method

.method public a(Lcom/elgato/eyetv/a/f;)V
    .locals 1

    invoke-virtual {p1}, Lcom/elgato/eyetv/a/f;->a()Lcom/elgato/eyetv/a/f;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/a/e;->e:Lcom/elgato/eyetv/a/f;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/elgato/eyetv/a/e;->b:Z

    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/a/e;->b:Z

    return v0
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/elgato/eyetv/a/e;->c:Z

    return-void
.end method

.method public b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/a/e;->c:Z

    return v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/a/e;->d:I

    return v0
.end method

.method public d()Lcom/elgato/eyetv/a/f;
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/a/e;->e:Lcom/elgato/eyetv/a/f;

    if-nez v0, :cond_0

    new-instance v0, Lcom/elgato/eyetv/a/f;

    const/4 v1, 0x2

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/a/f;-><init>(ILjava/lang/String;)V

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/e;->e:Lcom/elgato/eyetv/a/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/f;->a()Lcom/elgato/eyetv/a/f;

    move-result-object v0

    goto :goto_0
.end method
