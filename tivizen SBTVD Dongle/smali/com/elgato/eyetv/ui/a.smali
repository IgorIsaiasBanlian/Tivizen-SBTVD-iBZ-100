.class public Lcom/elgato/eyetv/ui/a;
.super Landroid/app/Dialog;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected a:Landroid/view/View;

.field protected b:Landroid/widget/TextView;

.field protected c:Landroid/widget/TextView;

.field protected d:Landroid/widget/EditText;

.field protected e:Landroid/widget/EditText;

.field protected f:Landroid/widget/Button;

.field protected g:Landroid/widget/Button;

.field protected h:Ljava/lang/String;

.field protected i:Ljava/lang/String;

.field protected j:Landroid/content/DialogInterface$OnClickListener;

.field protected k:Lcom/elgato/eyetv/ui/dy;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/p;->AlertTheme2:I

    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method private d()Ljava/util/List;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget v2, Lcom/elgato/eyetv/o;->wifi_security_none:I

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->wifi_security_none:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/a;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget v2, Lcom/elgato/eyetv/o;->wifi_security_wep:I

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->wifi_security_wep:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/a;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget v2, Lcom/elgato/eyetv/o;->wifi_security_wpa2:I

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->wifi_security_wpa2:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/a;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->d:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected a(I)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public a(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/a;->j:Landroid/content/DialogInterface$OnClickListener;

    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->k:Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dy;->g()V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/a;->h:Ljava/lang/String;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/a;->i:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->e:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->btn_cancel:I

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/a;->cancel()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->btn_switch:I

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->j:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/a;->dismiss()V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->security:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->k:Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dy;->e()V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    sget v0, Lcom/elgato/eyetv/n;->dialog_add_network:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->setContentView(I)V

    sget v0, Lcom/elgato/eyetv/m;->caption:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->b:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->row_name:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->a:Landroid/view/View;

    sget v0, Lcom/elgato/eyetv/m;->ssid:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->d:Landroid/widget/EditText;

    sget v0, Lcom/elgato/eyetv/m;->security:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->password:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->e:Landroid/widget/EditText;

    sget v0, Lcom/elgato/eyetv/m;->btn_cancel:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->f:Landroid/widget/Button;

    sget v0, Lcom/elgato/eyetv/m;->btn_switch:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->g:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->f:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->g:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/a;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/ui/dy;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/a;->k:Lcom/elgato/eyetv/ui/dy;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->k:Lcom/elgato/eyetv/ui/dy;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/a;->d()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Lcom/elgato/eyetv/ui/dy;->a(Ljava/util/List;Lcom/elgato/eyetv/ui/dx;)V

    return-void
.end method

.method public onStart()V
    .locals 4

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->h:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->a:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/o;->wifi_security_wpa2:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->b:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/o;->dialog_add_network:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    :goto_0
    return-void

    :cond_0
    sget v0, Lcom/elgato/eyetv/o;->dialog_add_network_switch:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/a;->a(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/a;->h:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/a;->b:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->a:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/a;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_0
.end method
