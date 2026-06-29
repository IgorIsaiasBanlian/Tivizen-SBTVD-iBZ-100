.class public abstract Lcom/elgato/eyetv/ui/ea;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field N:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_text_edit:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private A()V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ea;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/g;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ea;->N:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method


# virtual methods
.method protected b(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ea;->N:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ea;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ea;->F()V

    return-void
.end method

.method protected abstract c(Ljava/lang/String;)V
.end method

.method public l()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->l()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ea;->A()V

    return-void
.end method

.method public w()V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ea;->D()V

    sget v0, Lcom/elgato/eyetv/m;->text:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ea;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ea;->N:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ea;->N:Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ea;->z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected abstract z()Ljava/lang/String;
.end method
