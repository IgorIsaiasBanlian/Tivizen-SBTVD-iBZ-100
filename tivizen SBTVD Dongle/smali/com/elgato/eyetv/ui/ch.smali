.class public Lcom/elgato/eyetv/ui/ch;
.super Lcom/elgato/eyetv/ui/cj;


# instance fields
.field protected final a:Landroid/graphics/drawable/LayerDrawable;

.field protected final b:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;ILandroid/widget/PopupWindow$OnDismissListener;I)V
    .locals 2

    invoke-direct {p0, p1, p2, p4, p5}, Lcom/elgato/eyetv/ui/cj;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;I)V

    sget v0, Lcom/elgato/eyetv/n;->popup_bubble:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ch;->b(I)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->d()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ch;->a:Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {p0, p3}, Lcom/elgato/eyetv/ui/ch;->a(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    iput p5, p0, Lcom/elgato/eyetv/ui/ch;->j:I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->d()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private c(I)V
    .locals 7

    const/16 v2, 0xff

    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->a:Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    const/16 v0, 0x30

    iget v5, p0, Lcom/elgato/eyetv/ui/ch;->j:I

    if-eq v0, v5, :cond_0

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/ch;->k:Z

    if-nez v0, :cond_3

    :cond_0
    move v0, v3

    :goto_0
    invoke-virtual {v4, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->a:Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {v0, v6}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v4, 0x50

    iget v5, p0, Lcom/elgato/eyetv/ui/ch;->j:I

    if-eq v4, v5, :cond_1

    iget-boolean v4, p0, Lcom/elgato/eyetv/ui/ch;->k:Z

    if-nez v4, :cond_2

    :cond_1
    move v2, v3

    :cond_2
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->a:Landroid/graphics/drawable/LayerDrawable;

    move v2, p1

    move v4, v3

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->a:Landroid/graphics/drawable/LayerDrawable;

    move v1, v6

    move v2, p1

    move v4, v3

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-void

    :cond_3
    move v0, v2

    goto :goto_0
.end method

.method private h()I
    .locals 6

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ch;->d:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->f()I

    move-result v2

    iget v3, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v4

    iget v5, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v5

    sub-int v0, v4, v0

    div-int/lit8 v4, v2, 0x2

    sub-int v4, v3, v4

    div-int/lit8 v5, v2, 0x2

    sub-int/2addr v0, v5

    if-gez v4, :cond_0

    div-int/lit8 v0, v2, 0x2

    sub-int/2addr v0, v3

    neg-int v0, v0

    mul-int/lit8 v0, v0, 0x2

    :goto_0
    return v0

    :cond_0
    if-gez v0, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v1, v2, 0x2

    sub-int/2addr v0, v1

    sub-int v0, v3, v0

    mul-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method protected a(I)Landroid/view/View;
    .locals 3

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ch;->g:Landroid/view/LayoutInflater;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->d()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->b(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public a(II)V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ch;->h()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ch;->c(I)V

    invoke-super {p0, p1, p2}, Lcom/elgato/eyetv/ui/cj;->a(II)V

    return-void
.end method

.method protected a(Landroid/view/View;)V
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method protected a()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    instance-of v0, v0, Landroid/view/ViewGroup;

    return v0
.end method

.method protected b()V
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_0
    return-void
.end method

.method protected c()I
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ch;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ch;->b:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method
