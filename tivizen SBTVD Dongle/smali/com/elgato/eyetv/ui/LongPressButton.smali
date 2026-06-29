.class public Lcom/elgato/eyetv/ui/LongPressButton;
.super Landroid/widget/ImageButton;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field protected a:Lcom/elgato/eyetv/ui/ay;

.field protected b:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->b:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->b:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->b:Z

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    invoke-interface {v0, p0}, Lcom/elgato/eyetv/ui/ay;->a(Landroid/view/View;)V

    :cond_0
    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/LongPressButton;->b:Z

    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    :cond_0
    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    invoke-interface {v0, p0}, Lcom/elgato/eyetv/ui/ay;->b(Landroid/view/View;)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/LongPressButton;->b:Z

    :cond_2
    invoke-super {p0, p1}, Landroid/widget/ImageButton;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public setLongClickHandler(Lcom/elgato/eyetv/ui/ay;)V
    .locals 1

    iput-object p1, p0, Lcom/elgato/eyetv/ui/LongPressButton;->a:Lcom/elgato/eyetv/ui/ay;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/LongPressButton;->setLongClickable(Z)V

    invoke-virtual {p0, p0}, Lcom/elgato/eyetv/ui/LongPressButton;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
