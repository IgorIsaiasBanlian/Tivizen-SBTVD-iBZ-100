.class public Lcom/elgato/eyetv/ui/bj;
.super Landroid/support/v4/app/Fragment;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

.field protected O:I

.field protected P:Lcom/elgato/eyetv/a/a;

.field protected Q:Lcom/elgato/eyetv/ui/bt;

.field protected R:Lcom/elgato/eyetv/ui/bh;

.field protected S:Lcom/elgato/eyetv/ui/bo;

.field protected T:Landroid/view/View;

.field protected U:Landroid/view/View;

.field protected V:Landroid/view/View;

.field protected W:Landroid/graphics/Bitmap;

.field protected X:Landroid/graphics/drawable/BitmapDrawable;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bj;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iput p2, p0, Lcom/elgato/eyetv/ui/bj;->O:I

    iput-object p3, p0, Lcom/elgato/eyetv/ui/bj;->P:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bj;->w()V

    return-void
.end method


# virtual methods
.method public A()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->R:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bh;->b()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->Q:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->b()V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 4

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->W:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Lcom/elgato/eyetv/portablelib/a;->a(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v2, v0, :cond_0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bj;->U:Landroid/view/View;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bj;->X:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/elgato/eyetv/ui/bj;->U:Landroid/view/View;

    if-eqz v0, :cond_1

    :goto_1
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1
    const/4 v1, 0x4

    goto :goto_1

    :cond_2
    move v0, v1

    goto :goto_0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;Z)V
    .locals 1

    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/a;->h()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bj;->d(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->R:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/bh;->a(Lcom/elgato/eyetv/portablelib/a;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->Q:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->d()V

    const/4 v0, 0x1

    if-ne v0, p2, :cond_0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/bj;->a(Lcom/elgato/eyetv/portablelib/a;)V

    :cond_0
    return-void
.end method

.method public d(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->d(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bj;->i()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget v1, Lcom/elgato/eyetv/m;->bg_player:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bj;->T:Landroid/view/View;

    sget v1, Lcom/elgato/eyetv/m;->screenshot:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bj;->U:Landroid/view/View;

    sget v1, Lcom/elgato/eyetv/m;->progress:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bj;->V:Landroid/view/View;

    new-instance v1, Lcom/elgato/eyetv/ui/bt;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bj;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bj;->P:Lcom/elgato/eyetv/a/a;

    invoke-direct {v1, v2, v0, v3}, Lcom/elgato/eyetv/ui/bt;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bj;->Q:Lcom/elgato/eyetv/ui/bt;

    new-instance v1, Lcom/elgato/eyetv/ui/bh;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bj;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bj;->P:Lcom/elgato/eyetv/a/a;

    invoke-direct {v1, v2, v0, v3}, Lcom/elgato/eyetv/ui/bh;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bj;->R:Lcom/elgato/eyetv/ui/bh;

    new-instance v1, Lcom/elgato/eyetv/ui/bo;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bj;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bj;->P:Lcom/elgato/eyetv/a/a;

    invoke-direct {v1, v2, v0, v3}, Lcom/elgato/eyetv/ui/bo;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bj;->S:Lcom/elgato/eyetv/ui/bo;

    goto :goto_0
.end method

.method protected d(Z)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bj;->T:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    goto :goto_0
.end method

.method public e(Z)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bj;->V:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    goto :goto_0
.end method

.method public w()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-static {v0}, Lcom/elgato/eyetv/d/k;->c(Landroid/app/Activity;)Landroid/graphics/Rect;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bj;->W:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bj;->W:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bj;->W:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ne v1, v2, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bj;->W:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bj;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bj;->W:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bj;->X:Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_0
.end method

.method public x()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->R:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bh;->h()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->Q:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->e()V

    return-void
.end method

.method public y()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->Q:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->f()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->R:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bh;->i()V

    return-void
.end method

.method public z()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->R:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bh;->a()V

    sget-boolean v0, Lcom/elgato/eyetv/a;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bj;->Q:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->a()V

    :cond_0
    return-void
.end method
