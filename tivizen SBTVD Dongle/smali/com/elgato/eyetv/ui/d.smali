.class Lcom/elgato/eyetv/ui/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/b;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/b;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/d;->a:Lcom/elgato/eyetv/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/d;->a:Lcom/elgato/eyetv/ui/b;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/b;->c:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    const/4 v0, 0x0

    return v0
.end method
