.class public Lcom/elgato/eyetv/ui/cj;
.super Ljava/lang/Object;


# instance fields
.field protected final c:Landroid/content/Context;

.field protected final d:Landroid/view/View;

.field protected final e:Landroid/widget/PopupWindow;

.field protected final f:Landroid/view/WindowManager;

.field protected final g:Landroid/view/LayoutInflater;

.field protected h:I

.field protected i:Z

.field protected j:I

.field protected k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;I)V
    .locals 2

    const/4 v1, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/cj;->i:Z

    const/16 v0, 0x50

    iput v0, p0, Lcom/elgato/eyetv/ui/cj;->j:I

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/cj;->k:Z

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cj;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    new-instance v0, Landroid/widget/PopupWindow;

    invoke-direct {v0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p3}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    :cond_0
    iput p4, p0, Lcom/elgato/eyetv/ui/cj;->j:I

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cj;->f:Landroid/view/WindowManager;

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cj;->g:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public a(II)V
    .locals 7

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    iget-boolean v1, p0, Lcom/elgato/eyetv/ui/cj;->i:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cj;->f()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int v2, v0, p1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    invoke-virtual {v0, v1, v2, p2}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    const/16 v0, 0x30

    iget v1, p0, Lcom/elgato/eyetv/ui/cj;->j:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x2

    new-array v5, v0, [I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cj;->f()I

    move-result v4

    const/4 v6, 0x1

    aget v5, v5, v6

    add-int/2addr v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/cj;->d:Landroid/view/View;

    const/16 v4, 0x31

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    sub-int v1, v5, v1

    add-int/2addr v1, p1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p2

    invoke-virtual {v2, v3, v4, v1, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    goto :goto_0
.end method

.method public b(I)V
    .locals 2

    iput p1, p0, Lcom/elgato/eyetv/ui/cj;->h:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->g:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cj;->b(Landroid/view/View;)V

    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 5

    const/4 v4, -0x2

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cj;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setWidth(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v4}, Landroid/widget/PopupWindow;->setHeight(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public d()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public e()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/elgato/eyetv/ui/cj;->a(II)V

    return-void
.end method

.method protected f()I
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Landroid/view/View;->measure(II)V

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    return v0
.end method

.method public g()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cj;->e:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method
