.class public Lcom/elgato/eyetv/ui/as;
.super Lcom/elgato/eyetv/ui/al;

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/elgato/eyetv/ui/controls/k;


# instance fields
.field private final c:Lcom/elgato/eyetv/ui/controls/j;

.field private final d:Lcom/elgato/eyetv/ui/au;

.field private e:I

.field private f:Landroid/widget/ListView;

.field private g:Lcom/elgato/eyetv/ui/controls/l;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Lcom/elgato/eyetv/ui/controls/m;Lcom/elgato/eyetv/ui/au;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/ui/al;-><init>(Landroid/content/Context;[Lcom/elgato/eyetv/ui/controls/m;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    iput-object v1, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    iput-object v1, p0, Lcom/elgato/eyetv/ui/as;->g:Lcom/elgato/eyetv/ui/controls/l;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/j;

    invoke-direct {v0, p1, p0}, Lcom/elgato/eyetv/ui/controls/j;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/controls/k;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/as;->c:Lcom/elgato/eyetv/ui/controls/j;

    iput-object p3, p0, Lcom/elgato/eyetv/ui/as;->d:Lcom/elgato/eyetv/ui/au;

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/as;I)I
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/ui/as;->e:I

    return p1
.end method

.method private a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    invoke-super {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/al;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->band:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/at;

    invoke-direct {v2, p0, p1}, Lcom/elgato/eyetv/ui/at;-><init>(Lcom/elgato/eyetv/ui/as;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method private a(II)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->a:[Lcom/elgato/eyetv/ui/controls/m;

    aget-object v0, v0, p1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->a:[Lcom/elgato/eyetv/ui/controls/m;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/as;->a:[Lcom/elgato/eyetv/ui/controls/m;

    aget-object v2, v2, p2

    aput-object v2, v1, p1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->a:[Lcom/elgato/eyetv/ui/controls/m;

    aput-object v0, v1, p2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->d:Lcom/elgato/eyetv/ui/au;

    invoke-interface {v0, p1, p2}, Lcom/elgato/eyetv/ui/au;->a(II)V

    return-void
.end method

.method private b()Landroid/graphics/Rect;
    .locals 3

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget-object v2, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->top:I

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    return-object v0
.end method

.method private b(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->b:Landroid/view/LayoutInflater;

    sget v1, Lcom/elgato/eyetv/n;->listitem_empty:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->g:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->a()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->g:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->a()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumWidth(I)V

    return-object v0
.end method

.method private c()Landroid/graphics/Rect;
    .locals 4

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    iget v2, p0, Lcom/elgato/eyetv/ui/as;->e:I

    iget-object v3, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    return-object v0
.end method

.method private e(I)Z
    .locals 2

    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    if-ne v0, p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method public a(Landroid/widget/ListView;)V
    .locals 1

    iput-object p1, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public b(I)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    const/16 v1, 0x1e

    invoke-virtual {v0, p1, v1}, Landroid/widget/ListView;->smoothScrollBy(II)V

    return-void
.end method

.method public c(I)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->f:Landroid/widget/ListView;

    const/16 v1, 0x1e

    invoke-virtual {v0, p1, v1}, Landroid/widget/ListView;->smoothScrollBy(II)V

    return-void
.end method

.method public d(I)V
    .locals 2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    iget v1, p0, Lcom/elgato/eyetv/ui/as;->e:I

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/as;->a(II)V

    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    :goto_1
    invoke-super {p0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/as;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    iget v1, p0, Lcom/elgato/eyetv/ui/as;->e:I

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/as;->a(II)V

    iget v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/elgato/eyetv/ui/as;->e:I

    goto :goto_1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/as;->e(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/as;->b(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/as;->a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    goto :goto_0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    iget v1, p0, Lcom/elgato/eyetv/ui/as;->e:I

    if-ne v1, v2, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :goto_1
    const/4 v0, 0x1

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->d:Lcom/elgato/eyetv/ui/au;

    invoke-interface {v0}, Lcom/elgato/eyetv/ui/au;->a()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->d:Lcom/elgato/eyetv/ui/au;

    iget v1, p0, Lcom/elgato/eyetv/ui/as;->e:I

    invoke-interface {v0, v1}, Lcom/elgato/eyetv/ui/au;->a(I)Lcom/elgato/eyetv/ui/controls/m;

    move-result-object v0

    new-instance v1, Lcom/elgato/eyetv/ui/controls/l;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/as;->b:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v2, v3, v3}, Lcom/elgato/eyetv/ui/controls/m;->a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/as;->c()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/as;->b()Landroid/graphics/Rect;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3}, Lcom/elgato/eyetv/ui/controls/l;-><init>(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    iput-object v1, p0, Lcom/elgato/eyetv/ui/as;->g:Lcom/elgato/eyetv/ui/controls/l;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->c:Lcom/elgato/eyetv/ui/controls/j;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->g:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/j;->a(Lcom/elgato/eyetv/ui/controls/l;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->c:Lcom/elgato/eyetv/ui/controls/j;

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/ui/controls/j;->a(Landroid/view/MotionEvent;)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    goto :goto_1

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/as;->c:Lcom/elgato/eyetv/ui/controls/j;

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/ui/controls/j;->b(Landroid/view/MotionEvent;)V

    goto :goto_1

    :pswitch_2
    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->d:Lcom/elgato/eyetv/ui/au;

    invoke-interface {v1}, Lcom/elgato/eyetv/ui/au;->b()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/as;->c:Lcom/elgato/eyetv/ui/controls/j;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/j;->a()V

    iput v2, p0, Lcom/elgato/eyetv/ui/as;->e:I

    iput-object v3, p0, Lcom/elgato/eyetv/ui/as;->g:Lcom/elgato/eyetv/ui/controls/l;

    invoke-super {p0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
