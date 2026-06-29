.class public Lcom/elgato/eyetv/ui/controls/j;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/view/WindowManager;

.field private b:Landroid/view/WindowManager$LayoutParams;

.field private c:Lcom/elgato/eyetv/ui/controls/l;

.field private d:I

.field private e:Lcom/elgato/eyetv/ui/controls/k;

.field private f:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/controls/k;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->a:Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    iput v2, p0, Lcom/elgato/eyetv/ui/controls/j;->d:I

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->e:Lcom/elgato/eyetv/ui/controls/k;

    iput v2, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->a:Landroid/view/WindowManager;

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x398

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x3f19999a    # 0.6f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    iput-object p2, p0, Lcom/elgato/eyetv/ui/controls/j;->e:Lcom/elgato/eyetv/ui/controls/k;

    return-void
.end method

.method private a(I)I
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    add-int v1, v0, p1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/l;->c()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    if-gt v1, v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->e:Lcom/elgato/eyetv/ui/controls/k;

    invoke-interface {v0, p1}, Lcom/elgato/eyetv/ui/controls/k;->b(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/l;->c()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    :goto_0
    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/controls/l;->c()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    if-lt v1, v2, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->e:Lcom/elgato/eyetv/ui/controls/k;

    invoke-interface {v0, p1}, Lcom/elgato/eyetv/ui/controls/k;->c(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/l;->c()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    :cond_0
    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/controls/j;->b(I)V

    return v0

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method private b(I)V
    .locals 4

    const/4 v0, 0x0

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    add-int/2addr v1, p1

    iput v1, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    if-gtz v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v2, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    div-int v1, v2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-lez v1, :cond_0

    if-gez p1, :cond_3

    :goto_1
    if-ge v0, v1, :cond_2

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->e:Lcom/elgato/eyetv/ui/controls/k;

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Lcom/elgato/eyetv/ui/controls/k;->d(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    iget v0, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    goto :goto_0

    :cond_3
    if-lez p1, :cond_0

    :goto_2
    if-ge v0, v1, :cond_4

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->e:Lcom/elgato/eyetv/ui/controls/k;

    const/4 v3, -0x1

    invoke-interface {v2, v3}, Lcom/elgato/eyetv/ui/controls/k;->d(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    iget v0, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    goto :goto_0
.end method


# virtual methods
.method public a()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->a:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    iput v2, p0, Lcom/elgato/eyetv/ui/controls/j;->d:I

    iput v2, p0, Lcom/elgato/eyetv/ui/controls/j;->f:I

    return-void
.end method

.method public a(Landroid/view/MotionEvent;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->a()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->a()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->c()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->a:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/j;->d:I

    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/l;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    return-void
.end method

.method public b(Landroid/view/MotionEvent;)V
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/j;->d:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/controls/j;->a(I)I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/j;->a:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/j;->c:Lcom/elgato/eyetv/ui/controls/l;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/l;->b()Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/j;->b:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/j;->d:I

    return-void
.end method
