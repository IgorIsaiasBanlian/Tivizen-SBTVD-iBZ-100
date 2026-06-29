.class Lcom/elgato/eyetv/ui/at;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/elgato/eyetv/ui/as;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/as;I)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/at;->b:Lcom/elgato/eyetv/ui/as;

    iput p2, p0, Lcom/elgato/eyetv/ui/at;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/at;->b:Lcom/elgato/eyetv/ui/as;

    iget v1, p0, Lcom/elgato/eyetv/ui/at;->a:I

    invoke-static {v0, v1}, Lcom/elgato/eyetv/ui/as;->a(Lcom/elgato/eyetv/ui/as;I)I

    const/4 v0, 0x0

    return v0
.end method
