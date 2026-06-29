.class public Lcom/elgato/eyetv/ui/ef;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field S:Ljava/util/ArrayList;

.field protected T:Lcom/elgato/eyetv/a/a;

.field protected U:Landroid/widget/EditText;

.field protected V:Landroid/view/View;

.field private W:Lcom/elgato/eyetv/a/f;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_wifi_security:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private A()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->U:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    iget-object v1, v1, Lcom/elgato/eyetv/a/f;->b:Ljava/lang/String;

    sget-object v2, Landroid/widget/TextView$BufferType;->EDITABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/f;->b()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ef;->d(Z)V

    return-void
.end method

.method private d(Z)V
    .locals 3

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ef;->V:Landroid/view/View;

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/g;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ef;->U:Landroid/widget/EditText;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :goto_1
    return-void

    :cond_0
    const/16 v0, 0x8

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/support/v4/app/g;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ef;->U:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_1
.end method

.method private z()V
    .locals 11

    const/4 v4, 0x0

    new-instance v5, Lcom/elgato/eyetv/a/f;

    const-string v0, ""

    invoke-direct {v5, v4, v0}, Lcom/elgato/eyetv/a/f;-><init>(ILjava/lang/String;)V

    new-instance v7, Lcom/elgato/eyetv/a/f;

    const/4 v0, 0x1

    const-string v1, ""

    invoke-direct {v7, v0, v1}, Lcom/elgato/eyetv/a/f;-><init>(ILjava/lang/String;)V

    new-instance v8, Lcom/elgato/eyetv/a/f;

    const/4 v0, 0x2

    const-string v1, ""

    invoke-direct {v8, v0, v1}, Lcom/elgato/eyetv/a/f;-><init>(ILjava/lang/String;)V

    sget v6, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ef;->S:Ljava/util/ArrayList;

    iget-object v9, p0, Lcom/elgato/eyetv/ui/ef;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    iget v1, v5, Lcom/elgato/eyetv/a/f;->a:I

    int-to-long v1, v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v5, v3}, Lcom/elgato/eyetv/a/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget v5, v5, Lcom/elgato/eyetv/a/f;->a:I

    iget-object v10, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    iget v10, v10, Lcom/elgato/eyetv/a/f;->a:I

    if-ne v5, v10, :cond_0

    move v5, v6

    :goto_0
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, p0, Lcom/elgato/eyetv/ui/ef;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    iget v1, v7, Lcom/elgato/eyetv/a/f;->a:I

    int-to-long v1, v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/elgato/eyetv/a/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget v5, v7, Lcom/elgato/eyetv/a/f;->a:I

    iget-object v7, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    iget v7, v7, Lcom/elgato/eyetv/a/f;->a:I

    if-ne v5, v7, :cond_1

    move v5, v6

    :goto_1
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v7, p0, Lcom/elgato/eyetv/ui/ef;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    iget v1, v8, Lcom/elgato/eyetv/a/f;->a:I

    int-to-long v1, v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v8, v3}, Lcom/elgato/eyetv/a/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget v5, v8, Lcom/elgato/eyetv/a/f;->a:I

    iget-object v8, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    iget v8, v8, Lcom/elgato/eyetv/a/f;->a:I

    if-ne v5, v8, :cond_2

    move v5, v6

    :goto_2
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ef;->S:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void

    :cond_0
    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v4

    goto :goto_1

    :cond_2
    move v5, v4

    goto :goto_2
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->S:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/ac;

    if-eq v0, p1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(I)V

    goto :goto_0

    :cond_0
    sget v2, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    iput v0, v1, Lcom/elgato/eyetv/a/f;->a:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/f;->b()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ef;->d(Z)V

    return-void
.end method

.method protected b(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ef;->U:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/elgato/eyetv/a/f;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->T:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/e;->a(Lcom/elgato/eyetv/a/f;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->E()V

    return-void
.end method

.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ef;->z()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ef;->A()V

    return-void
.end method

.method public m()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->m()V

    return-void
.end method

.method public w()V
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->D()V

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ef;->T:Lcom/elgato/eyetv/a/a;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ef;->T:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/e;->d()Lcom/elgato/eyetv/a/f;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ef;->W:Lcom/elgato/eyetv/a/f;

    sget v0, Lcom/elgato/eyetv/o;->caption_wifi_security:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ef;->e(I)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ef;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ef;->N:Lcom/elgato/eyetv/ui/dw;

    sget v0, Lcom/elgato/eyetv/m;->pin_edit:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ef;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ef;->U:Landroid/widget/EditText;

    sget v0, Lcom/elgato/eyetv/m;->password_ui:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ef;->d(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ef;->V:Landroid/view/View;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ef;->z()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ef;->A()V

    return-void
.end method
