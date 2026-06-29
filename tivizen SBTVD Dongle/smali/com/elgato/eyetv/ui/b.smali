.class public Lcom/elgato/eyetv/ui/b;
.super Landroid/app/Dialog;


# instance fields
.field protected a:Landroid/widget/TextView;

.field protected b:Landroid/widget/EditText;

.field c:Landroid/view/View$OnClickListener;

.field private d:Lcom/elgato/eyetv/ui/e;

.field private e:Landroid/widget/TextView;

.field private f:Landroid/widget/Button;

.field private g:Landroid/widget/Button;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private p:Z

.field private q:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/e;Z)V
    .locals 2

    const/4 v1, -0x1

    sget v0, Lcom/elgato/eyetv/p;->AlertTheme:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput v1, p0, Lcom/elgato/eyetv/ui/b;->l:I

    iput v1, p0, Lcom/elgato/eyetv/ui/b;->m:I

    iput v1, p0, Lcom/elgato/eyetv/ui/b;->n:I

    iput v1, p0, Lcom/elgato/eyetv/ui/b;->o:I

    iput-object p2, p0, Lcom/elgato/eyetv/ui/b;->d:Lcom/elgato/eyetv/ui/e;

    iput-boolean p3, p0, Lcom/elgato/eyetv/ui/b;->q:Z

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/b;)Lcom/elgato/eyetv/ui/e;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->d:Lcom/elgato/eyetv/ui/e;

    return-object v0
.end method

.method private a()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->d:Lcom/elgato/eyetv/ui/e;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, p0, v1, v2}, Lcom/elgato/eyetv/ui/e;->a(Landroid/app/Dialog;Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/b;->dismiss()V

    return-void
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/b;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/b;->a()V

    return-void
.end method


# virtual methods
.method protected a(I)V
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/ui/b;->l:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/b;->h:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/b;->p:Z

    return-void
.end method

.method public b(I)V
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/ui/b;->m:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/b;->i:Ljava/lang/String;

    return-void
.end method

.method public c(I)V
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/ui/b;->n:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/b;->k:Ljava/lang/String;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/b;->j:Ljava/lang/String;

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/b;->a()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, -0x1

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, v5}, Lcom/elgato/eyetv/ui/b;->requestWindowFeature(I)Z

    sget v0, Lcom/elgato/eyetv/n;->alert_dialog_ex:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->setContentView(I)V

    sget v0, Lcom/elgato/eyetv/m;->layout:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v2, p0, Lcom/elgato/eyetv/ui/b;->o:I

    if-le v2, v3, :cond_0

    iget v2, p0, Lcom/elgato/eyetv/ui/b;->o:I

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_0
    iget v2, p0, Lcom/elgato/eyetv/ui/b;->n:I

    if-le v2, v3, :cond_1

    iget v2, p0, Lcom/elgato/eyetv/ui/b;->n:I

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget v0, Lcom/elgato/eyetv/m;->caption:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/b;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->h:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    sget v0, Lcom/elgato/eyetv/m;->description:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/b;->e:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->e:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->i:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->i:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/elgato/eyetv/ui/g;

    invoke-direct {v0, p0, v6}, Lcom/elgato/eyetv/ui/g;-><init>(Lcom/elgato/eyetv/ui/b;Lcom/elgato/eyetv/ui/c;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/b;->c:Landroid/view/View$OnClickListener;

    sget v0, Lcom/elgato/eyetv/m;->btn_ok:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/b;->g:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->g:Landroid/widget/Button;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->c:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->g:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->k:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->k:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    sget v0, Lcom/elgato/eyetv/m;->btn_cancel:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/b;->f:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->f:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/f;

    invoke-direct {v1, p0, v6}, Lcom/elgato/eyetv/ui/f;-><init>(Lcom/elgato/eyetv/ui/b;Lcom/elgato/eyetv/ui/c;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->f:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->j:Ljava/lang/String;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->j:Ljava/lang/String;

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    sget v0, Lcom/elgato/eyetv/m;->text_pin:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    new-instance v1, Lcom/elgato/eyetv/ui/c;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/c;-><init>(Lcom/elgato/eyetv/ui/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget v0, p0, Lcom/elgato/eyetv/ui/b;->l:I

    if-eq v0, v3, :cond_3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    iget v1, p0, Lcom/elgato/eyetv/ui/b;->l:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    :cond_3
    iget v0, p0, Lcom/elgato/eyetv/ui/b;->m:I

    if-eq v0, v3, :cond_4

    new-array v0, v5, [Landroid/text/InputFilter;

    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    iget v2, p0, Lcom/elgato/eyetv/ui/b;->m:I

    invoke-direct {v1, v2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v1, v0, v4

    iget-object v1, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    :cond_4
    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/b;->p:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    new-instance v1, Lcom/elgato/eyetv/ui/d;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/d;-><init>(Lcom/elgato/eyetv/ui/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    :cond_5
    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/b;->q:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :cond_6
    return-void

    :cond_7
    const-string v0, ""

    goto/16 :goto_0

    :cond_8
    const-string v0, ""

    goto :goto_1

    :cond_9
    const-string v0, ""

    goto :goto_2
.end method

.method public show()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/b;->b:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    invoke-super {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method
