.class Lcom/elgato/eyetv/ui/controls/u;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/controls/s;

.field private b:Z

.field private c:Lcom/elgato/eyetv/ui/controls/n;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/controls/s;Z)V
    .locals 1

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/u;->a:Lcom/elgato/eyetv/ui/controls/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/u;->b:Z

    iput-boolean p2, p0, Lcom/elgato/eyetv/ui/controls/u;->b:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/n;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/u;->c:Lcom/elgato/eyetv/ui/controls/n;

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    iget-boolean v1, p0, Lcom/elgato/eyetv/ui/controls/u;->b:Z

    if-ne v0, v1, :cond_0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v0, v1, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/u;->c:Lcom/elgato/eyetv/ui/controls/n;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/u;->c:Lcom/elgato/eyetv/ui/controls/n;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/u;->a:Lcom/elgato/eyetv/ui/controls/s;

    invoke-interface {v1, v2, p1}, Lcom/elgato/eyetv/ui/controls/n;->a(Lcom/elgato/eyetv/ui/controls/m;Landroid/view/View;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method
