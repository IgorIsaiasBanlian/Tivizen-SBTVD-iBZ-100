.class public Lcom/elgato/eyetv/b/b;
.super Ljava/lang/Object;


# instance fields
.field protected final a:I

.field protected final b:I

.field protected c:Lcom/elgato/eyetv/b/d;

.field protected d:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x2710

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/elgato/eyetv/b/b;->a:I

    iput v0, p0, Lcom/elgato/eyetv/b/b;->b:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/b/b;->d:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/d;->interrupt()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    invoke-static {}, Lcom/elgato/eyetv/e;->e()V

    goto :goto_0
.end method

.method public a(Landroid/content/Context;)V
    .locals 1

    invoke-static {p1}, Lcom/elgato/eyetv/d/i;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/b/b;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/b;->c()V

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/elgato/eyetv/b/d;

    invoke-direct {v0, p0, p1}, Lcom/elgato/eyetv/b/d;-><init>(Lcom/elgato/eyetv/b/b;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    iget-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/d;->start()V

    goto :goto_0
.end method

.method public b()V
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/b;->c()V

    iget-object v0, p0, Lcom/elgato/eyetv/b/b;->d:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/b/c;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/b/c;-><init>(Lcom/elgato/eyetv/b/b;)V

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/b/b;->d:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public d()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/b;->c:Lcom/elgato/eyetv/b/d;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
