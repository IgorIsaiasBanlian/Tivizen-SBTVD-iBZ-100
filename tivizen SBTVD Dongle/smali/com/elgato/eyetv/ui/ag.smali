.class public abstract Lcom/elgato/eyetv/ui/ag;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/ah;


# instance fields
.field private N:Landroid/view/View;

.field private S:Landroid/view/View;

.field private T:Landroid/graphics/drawable/LayerDrawable;

.field private U:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    iput p2, p0, Lcom/elgato/eyetv/ui/ag;->U:I

    return-void
.end method

.method private L()I
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v0, v1, v1}, Landroid/view/View;->measure(II)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    return v0
.end method

.method private M()I
    .locals 3

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ag;->S:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ag;->S:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    iget v1, v1, Landroid/graphics/Rect;->right:I

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ag;->L()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    sub-int/2addr v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    shl-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method private b(II)V
    .locals 2

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->S:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p2

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private c(I)V
    .locals 6

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->T:Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x1

    move v2, p1

    move v4, v3

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-void
.end method

.method private d(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/ci;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/ag;->b(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/ci;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/ci;->a(Lcom/elgato/eyetv/ui/ah;)V

    return-object v0
.end method


# virtual methods
.method public A()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public B()V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->G()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ag;->U:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->b(I)V

    return-void
.end method

.method public I()V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ag;->M()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ag;->c(I)V

    return-void
.end method

.method protected abstract J()V
.end method

.method protected abstract K()V
.end method

.method public a(II)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->A()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/ui/ag;->b(II)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ag;->M()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ag;->c(I)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->K()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public a(ILandroid/view/View;)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/ag;->d(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/ag;->S:Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ag;->T:Landroid/graphics/drawable/LayerDrawable;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->T:Landroid/graphics/drawable/LayerDrawable;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void
.end method

.method public a(Ljava/lang/Class;Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->G()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ag;->U:I

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/ag;->d(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/ci;

    move-result-object v2

    invoke-virtual {v0, v1, v2, p2}, Lcom/elgato/eyetv/ui/ad;->a(ILcom/elgato/eyetv/ui/t;Z)V

    return-void
.end method

.method public a(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->A()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iget-object v3, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_1

    iget v3, v2, Landroid/graphics/Rect;->left:I

    if-lt v0, v3, :cond_0

    iget v3, v2, Landroid/graphics/Rect;->right:I

    if-gt v0, v3, :cond_0

    iget v0, v2, Landroid/graphics/Rect;->top:I

    if-lt v1, v0, :cond_0

    iget v0, v2, Landroid/graphics/Rect;->bottom:I

    if-lt v1, v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->z()V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c(Ljava/lang/Class;)V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->G()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ag;->U:I

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/ag;->d(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/ci;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/ad;->b(ILcom/elgato/eyetv/ui/t;)V

    return-void
.end method

.method public z()V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->A()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ag;->J()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ag;->N:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
