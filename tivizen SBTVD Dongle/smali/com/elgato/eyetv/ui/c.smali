.class Lcom/elgato/eyetv/ui/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/b;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/b;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/c;->a:Lcom/elgato/eyetv/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/c;->a:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_0
    return-void
.end method
