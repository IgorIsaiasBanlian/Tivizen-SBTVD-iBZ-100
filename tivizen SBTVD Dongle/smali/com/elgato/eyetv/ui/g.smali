.class Lcom/elgato/eyetv/ui/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/b;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/b;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/g;->a:Lcom/elgato/eyetv/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/b;Lcom/elgato/eyetv/ui/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/g;-><init>(Lcom/elgato/eyetv/ui/b;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/g;->a:Lcom/elgato/eyetv/ui/b;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/b;->a(Lcom/elgato/eyetv/ui/b;)Lcom/elgato/eyetv/ui/e;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/g;->a:Lcom/elgato/eyetv/ui/b;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/g;->a:Lcom/elgato/eyetv/ui/b;

    iget-object v2, v2, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v0, v1, v2, v3}, Lcom/elgato/eyetv/ui/e;->a(Landroid/app/Dialog;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/g;->a:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->dismiss()V

    return-void
.end method
