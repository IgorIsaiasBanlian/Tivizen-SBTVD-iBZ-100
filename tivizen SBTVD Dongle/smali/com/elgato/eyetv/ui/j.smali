.class Lcom/elgato/eyetv/ui/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/i;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/i;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/j;->a:Lcom/elgato/eyetv/ui/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/j;->a:Lcom/elgato/eyetv/ui/i;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/i;->a(Lcom/elgato/eyetv/ui/i;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/j;->a:Lcom/elgato/eyetv/ui/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/i;->d(Z)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/j;->a:Lcom/elgato/eyetv/ui/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/i;->B()V

    goto :goto_0
.end method
