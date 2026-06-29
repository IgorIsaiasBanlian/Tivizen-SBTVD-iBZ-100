.class public Lcom/elgato/eyetv/ui/bk;
.super Lcom/elgato/eyetv/ui/bj;


# instance fields
.field protected Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/bj;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V

    return-void
.end method


# virtual methods
.method public B()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b()V

    return-void
.end method

.method public C()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->c()V

    return-void
.end method

.method public D()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->d()Z

    move-result v0

    return v0
.end method

.method public E()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bk;->P:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setDevice(Lcom/elgato/eyetv/a/a;)V

    return-void
.end method

.method public F()V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bk;->C()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setDevice(Lcom/elgato/eyetv/a/a;)V

    return-void
.end method

.method public G()V
    .locals 5

    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bk;->D()Z

    move-result v0

    if-ne v4, v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bk;->C()V

    invoke-static {}, Lcom/elgato/eyetv/e;->j()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a(Lcom/elgato/eyetv/portablelib/a;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xc8

    add-long/2addr v0, v2

    :goto_0
    iget-object v2, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f()Z

    move-result v2

    if-ne v4, v2, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bk;->H()V

    :cond_0
    return-void

    :cond_1
    const/4 v2, 0x5

    invoke-static {v2}, Lcom/elgato/eyetv/d/p;->a(I)Z

    goto :goto_0
.end method

.method public H()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e()V

    return-void
.end method

.method public a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    sget v0, Lcom/elgato/eyetv/n;->frag_playview_inner:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public d(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/bj;->d(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bk;->i()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget v1, Lcom/elgato/eyetv/m;->opengl_renderer:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setFragment(Lcom/elgato/eyetv/ui/bk;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/bk;->a(Lcom/elgato/eyetv/portablelib/a;Z)V

    goto :goto_0
.end method

.method public f(Z)V
    .locals 3

    const/4 v2, 0x4

    const/4 v0, 0x1

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->U:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->Y:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setVisibility(I)V

    goto :goto_0
.end method

.method public k()V
    .locals 1

    invoke-super {p0}, Lcom/elgato/eyetv/ui/bj;->k()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bk;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->i()V

    return-void
.end method
