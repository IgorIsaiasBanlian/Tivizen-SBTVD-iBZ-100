.class public Lcom/elgato/eyetv/ui/PlayViewActivityPager;
.super Lcom/elgato/eyetv/ui/p;

# interfaces
.implements Lcom/elgato/eyetv/portablelib/e;
.implements Lcom/elgato/eyetv/ui/bn;
.implements Lcom/elgato/eyetv/ui/e;


# instance fields
.field protected m:Lcom/elgato/eyetv/a/a;

.field protected n:Z

.field protected o:Landroid/view/View;

.field protected p:Lcom/elgato/eyetv/ui/bv;

.field protected q:Lcom/elgato/eyetv/ui/bm;

.field protected r:Lcom/elgato/eyetv/ui/b;

.field protected s:Lcom/elgato/eyetv/ui/bk;

.field private t:Lcom/elgato/eyetv/portablelib/ChannelList;

.field private u:Landroid/os/Handler;

.field private v:Landroid/os/Handler;

.field private w:Landroid/os/Handler;

.field private x:Lcom/elgato/eyetv/ui/bs;

.field private y:Lcom/elgato/eyetv/ui/PlayViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/p;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->n:Z

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u:Landroid/os/Handler;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v:Landroid/os/Handler;

    new-instance v0, Lcom/elgato/eyetv/ui/bf;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/ui/bf;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public a(IJ)V
    .locals 5

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->ay:I

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    const/16 v2, 0x4001

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->af:I

    if-ne v0, p1, :cond_0

    const-wide/16 v0, 0x1

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    const/16 v2, 0x4002

    long-to-int v3, p2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_0
.end method

.method public a(Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    if-ne p1, v0, :cond_0

    if-eqz p3, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/a/a;->b(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    const/16 v2, 0x4001

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/elgato/eyetv/e;->j()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->c(Lcom/elgato/eyetv/portablelib/a;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->finish()V

    goto :goto_0
.end method

.method public a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/bv;->a(Z)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/elgato/eyetv/ui/bk;->a(Lcom/elgato/eyetv/portablelib/a;Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->x()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/bv;->a(Lcom/elgato/eyetv/portablelib/a;)V

    return-void
.end method

.method protected a(Lcom/elgato/eyetv/portablelib/a;I)V
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p()V

    invoke-static {p1}, Lcom/elgato/eyetv/e;->b(Lcom/elgato/eyetv/portablelib/a;)V

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->a(Lcom/elgato/eyetv/portablelib/a;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/ui/bd;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bd;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;)V

    int-to-long v2, p2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected a(Lcom/elgato/eyetv/portablelib/swig/g;)V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;Lcom/elgato/eyetv/portablelib/swig/g;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->show()V

    return-void
.end method

.method public b(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->G()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/bk;->a(Lcom/elgato/eyetv/portablelib/a;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/bk;->f(Z)V

    const/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->a(Lcom/elgato/eyetv/portablelib/a;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x:Lcom/elgato/eyetv/ui/bs;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->q()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/bs;->a(Lcom/elgato/eyetv/portablelib/a;Lcom/elgato/eyetv/portablelib/a;)V

    return-void
.end method

.method protected c(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->C()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/bk;->e(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->dismiss()V

    invoke-static {p1}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/a;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/a;->i()Lcom/elgato/eyetv/portablelib/swig/k;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/swig/k;Z)I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/a;->i()Lcom/elgato/eyetv/portablelib/swig/k;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/swig/k;)I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->k()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/portablelib/swig/m;->b:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    const/16 v2, 0x4001

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->n()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->q()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->B()V

    goto :goto_0
.end method

.method protected e()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method public e(Z)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    const-class v0, Lcom/elgato/eyetv/ui/EyeTVMain;

    invoke-static {p0, v0}, Lcom/elgato/eyetv/d/a;->b(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0
.end method

.method public g(Z)Lcom/elgato/eyetv/portablelib/a;
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v1

    if-gtz v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/a;->g()I

    move-result v0

    add-int v2, v0, v1

    if-eqz p1, :cond_1

    const/4 v0, -0x1

    :goto_1
    add-int/2addr v0, v2

    rem-int/2addr v0, v1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(I)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    goto :goto_1
.end method

.method protected g()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/elgato/eyetv/i;->slideup_fast:I

    sget v1, Lcom/elgato/eyetv/i;->none:I

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->overridePendingTransition(II)V

    :cond_0
    return-void
.end method

.method protected h()V
    .locals 0

    return-void
.end method

.method public i()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/e;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->j()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    const/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->a(Lcom/elgato/eyetv/portablelib/a;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/bk;->e(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->x()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void
.end method

.method j()Z
    .locals 2

    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public k()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->c(Z)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->d()V

    return-void
.end method

.method protected l()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-static {p0}, Lcom/elgato/eyetv/d/k;->c(Landroid/app/Activity;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->j()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(Landroid/graphics/Rect;Z)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->E()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->n:Z

    return-void
.end method

.method protected m()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->F()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->h()Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->n:Z

    return-void
.end method

.method protected n()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->i()I

    return-void
.end method

.method protected o()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->j()I

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    const-string v0, "PlayViewActivityPager"

    const-string v1, "configuration about to change to -> %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/content/res/Configuration;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x:Lcom/elgato/eyetv/ui/bs;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bs;->c()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->e()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->j()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->b(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->d()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    const/4 v3, 0x1

    const-string v0, "PlayViewActivityPager"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-static {}, Lcom/elgato/eyetv/e;->i()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t:Lcom/elgato/eyetv/portablelib/ChannelList;

    sget v0, Lcom/elgato/eyetv/n;->frag_playview_pager:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->setContentView(I)V

    sget v0, Lcom/elgato/eyetv/m;->frag_playview_pager:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o:Landroid/view/View;

    new-instance v0, Lcom/elgato/eyetv/ui/bv;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o:Landroid/view/View;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-direct {v0, p0, v1, v2}, Lcom/elgato/eyetv/ui/bv;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    new-instance v0, Lcom/elgato/eyetv/ui/bm;

    invoke-direct {v0, p0, p0}, Lcom/elgato/eyetv/ui/bm;-><init>(Landroid/app/Activity;Lcom/elgato/eyetv/ui/bn;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->q:Lcom/elgato/eyetv/ui/bm;

    new-instance v0, Lcom/elgato/eyetv/ui/ai;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->G()Z

    move-result v1

    invoke-direct {v0, p0, p0, v1}, Lcom/elgato/eyetv/ui/ai;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/e;Z)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    new-instance v0, Lcom/elgato/eyetv/ui/bs;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->d()Landroid/support/v4/app/k;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-direct {v0, p0, v1, v2}, Lcom/elgato/eyetv/ui/bs;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/support/v4/app/k;Lcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x:Lcom/elgato/eyetv/ui/bs;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x:Lcom/elgato/eyetv/ui/bs;

    invoke-virtual {v0, v3}, Lcom/elgato/eyetv/ui/bs;->a(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/bk;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    sget v0, Lcom/elgato/eyetv/m;->pager:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/PlayViewPager;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->y:Lcom/elgato/eyetv/ui/PlayViewPager;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->y:Lcom/elgato/eyetv/ui/PlayViewPager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->q:Lcom/elgato/eyetv/ui/bm;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x:Lcom/elgato/eyetv/ui/bs;

    invoke-virtual {v0, v1, p0, v2}, Lcom/elgato/eyetv/ui/PlayViewPager;->a(Lcom/elgato/eyetv/ui/bm;Lcom/elgato/eyetv/ui/PlayViewActivityPager;Lcom/elgato/eyetv/ui/bs;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->y:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-virtual {v0, v3}, Lcom/elgato/eyetv/ui/PlayViewPager;->setCurrentItem(I)V

    invoke-virtual {p0, v3, v3}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->a(ZZ)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "PlayViewActivityPager"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 3

    const/4 v2, 0x0

    const-string v0, "PlayViewActivityPager"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "PlayViewActivityPager"

    const-string v1, "about to finish this activity"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->G()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->y()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/e;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->e()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->dismiss()V

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o:Landroid/view/View;

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;ZLandroid/view/View;)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    const-string v0, "PlayViewActivityPager"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onResume()V

    return-void
.end method

.method protected onStart()V
    .locals 2

    const-string v0, "PlayViewActivityPager"

    const-string v1, "onStart"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    const-string v0, "PlayViewActivityPager"

    const-string v1, "onStop"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onStop()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->q:Lcom/elgato/eyetv/ui/bm;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/bm;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method protected p()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public q()Lcom/elgato/eyetv/portablelib/a;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->g(Z)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    return-object v0
.end method

.method public r()Lcom/elgato/eyetv/portablelib/a;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->g(Z)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    return-object v0
.end method

.method protected s()Ljava/util/ArrayList;
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t:Lcom/elgato/eyetv/portablelib/ChannelList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-static {v0}, Lcom/elgato/eyetv/d/b;->a(Lcom/elgato/eyetv/portablelib/ChannelList;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/elgato/eyetv/ui/controls/af;

    sget v2, Lcom/elgato/eyetv/o;->no_channels:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/elgato/eyetv/ui/controls/af;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public t()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->c()Z

    move-result v0

    return v0
.end method

.method public u()V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o:Landroid/view/View;

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;ZLandroid/view/View;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->a()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->z()V

    return-void
.end method

.method public v()V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->o:Landroid/view/View;

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;ZLandroid/view/View;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->e()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bv;->b()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->A()V

    return-void
.end method

.method public w()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public x()V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v()V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/ui/be;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/be;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;)V

    const-wide/16 v2, 0x1b58

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method public y()V
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v()V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    goto :goto_0
.end method

.method public z()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->k()V

    return-void
.end method
