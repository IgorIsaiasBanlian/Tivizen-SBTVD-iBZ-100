.class Lcom/elgato/eyetv/ui/bb;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SlidingDrawer$OnDrawerCloseListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/ba;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/ba;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bb;->a:Lcom/elgato/eyetv/ui/ba;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDrawerClosed()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bb;->a:Lcom/elgato/eyetv/ui/ba;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/ba;->a(Lcom/elgato/eyetv/ui/ba;)V

    return-void
.end method
