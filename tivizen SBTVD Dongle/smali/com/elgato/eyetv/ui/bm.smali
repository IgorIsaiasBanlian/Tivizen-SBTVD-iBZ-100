.class public Lcom/elgato/eyetv/ui/bm;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;


# instance fields
.field protected a:Lcom/elgato/eyetv/ui/bn;

.field protected b:Landroid/view/GestureDetector;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/elgato/eyetv/ui/bn;)V
    .locals 1

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    iput-object p2, p0, Lcom/elgato/eyetv/ui/bm;->a:Lcom/elgato/eyetv/ui/bn;

    new-instance v0, Landroid/view/GestureDetector;

    invoke-direct {v0, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bm;->b:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bm;->b:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bm;->a:Lcom/elgato/eyetv/ui/bn;

    invoke-interface {v0}, Lcom/elgato/eyetv/ui/bn;->z()V

    const/4 v0, 0x1

    return v0
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bm;->a:Lcom/elgato/eyetv/ui/bn;

    invoke-interface {v0}, Lcom/elgato/eyetv/ui/bn;->y()V

    const/4 v0, 0x1

    return v0
.end method
