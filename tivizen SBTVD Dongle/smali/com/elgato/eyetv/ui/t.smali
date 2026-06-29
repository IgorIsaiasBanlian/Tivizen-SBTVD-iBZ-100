.class public abstract Lcom/elgato/eyetv/ui/t;
.super Landroid/support/v4/app/Fragment;


# instance fields
.field private N:I

.field protected O:Lcom/elgato/eyetv/d/c;

.field protected P:Landroid/widget/Button;

.field protected Q:Landroid/widget/Button;

.field protected R:Landroid/widget/TextView;

.field private S:Landroid/view/View;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/ui/t;->N:I

    return-void
.end method


# virtual methods
.method public C()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->F()V

    return-void
.end method

.method protected D()V
    .locals 2

    const/4 v1, 0x1

    sget v0, Lcom/elgato/eyetv/o;->button_cancel:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->f(I)V

    sget v0, Lcom/elgato/eyetv/l;->topbar_button:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->g(I)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/t;->f(Z)V

    sget v0, Lcom/elgato/eyetv/o;->button_save:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->h(I)V

    sget v0, Lcom/elgato/eyetv/l;->topbar_blue_button:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->i(I)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/t;->g(Z)V

    return-void
.end method

.method public E()V
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->G()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/ad;->a()V

    return-void
.end method

.method public F()V
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->G()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/ad;->c()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->G()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/ad;->a()V

    :goto_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->y()V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/g;->finish()V

    goto :goto_0
.end method

.method protected G()Lcom/elgato/eyetv/ui/ad;
    .locals 1

    invoke-static {p0}, Lcom/elgato/eyetv/ui/ad;->a(Lcom/elgato/eyetv/ui/t;)Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    return-object v0
.end method

.method protected H()Z
    .locals 1

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    iget v0, p0, Lcom/elgato/eyetv/ui/t;->N:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/t;->S:Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->S:Landroid/view/View;

    return-object v0
.end method

.method public a(IZI)Landroid/view/animation/Animation;
    .locals 2

    const/4 v0, 0x1

    invoke-static {}, Lcom/elgato/eyetv/e;->n()Z

    move-result v1

    if-ne v0, v1, :cond_0

    if-nez p2, :cond_0

    sget v0, Lcom/elgato/eyetv/i;->none:I

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/elgato/eyetv/e;->b(Z)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/Fragment;->a(IZI)Landroid/view/animation/Animation;

    move-result-object v0

    goto :goto_0
.end method

.method public a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method protected a(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->F()V

    return-void
.end method

.method protected a(Landroid/view/View;I)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method protected a(Landroid/view/View;Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    if-ne v0, p2, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void

    :cond_1
    const/16 v0, 0x8

    goto :goto_0
.end method

.method protected a(Landroid/widget/TextView;I)V
    .locals 1

    invoke-virtual {p0, p2}, Lcom/elgato/eyetv/ui/t;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/elgato/eyetv/ui/t;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method protected a(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method a(Ljava/lang/Class;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/g;->finish()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;Landroid/os/Bundle;)V

    return-void
.end method

.method protected a(Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/elgato/eyetv/ui/t;->a(Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)V

    return-void
.end method

.method protected a(Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    instance-of v1, v0, Lcom/elgato/eyetv/ui/af;

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/t;->b(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/t;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p3}, Lcom/elgato/eyetv/ui/t;->a(Landroid/os/Bundle;)V

    check-cast v0, Lcom/elgato/eyetv/ui/af;

    invoke-interface {v0, v1}, Lcom/elgato/eyetv/ui/af;->b(Lcom/elgato/eyetv/ui/t;)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    invoke-static {v0, p2, p3}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;Landroid/os/Bundle;)V

    goto :goto_0
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->R:Landroid/widget/TextView;

    invoke-virtual {p0, v0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method protected b(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/t;
    .locals 2

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/t;
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const-string v1, "BasicFragment"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_1
    const/4 v0, 0x0

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v1, "BasicFragment"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1
.end method

.method protected b(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected b(Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    instance-of v1, v0, Lcom/elgato/eyetv/ui/af;

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/t;->b(Ljava/lang/Class;)Lcom/elgato/eyetv/ui/t;

    move-result-object v1

    if-eqz v1, :cond_0

    check-cast v0, Lcom/elgato/eyetv/ui/af;

    invoke-interface {v0, v1}, Lcom/elgato/eyetv/ui/af;->a(Lcom/elgato/eyetv/ui/t;)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0, p2}, Lcom/elgato/eyetv/ui/t;->a(Ljava/lang/Class;)V

    goto :goto_0
.end method

.method public b(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->P:Landroid/widget/Button;

    invoke-virtual {p0, v0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method public d(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->S:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->S:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->i()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0
.end method

.method public d(Landroid/os/Bundle;)V
    .locals 4

    const/4 v3, 0x0

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->d(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->x()V

    const-string v0, "BasicFragment"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": onActivityCreated"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/elgato/eyetv/d/c;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/g;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/d/c;-><init>(Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/t;->O:Lcom/elgato/eyetv/d/c;

    sget v0, Lcom/elgato/eyetv/m;->btn_left:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/t;->P:Landroid/widget/Button;

    sget v0, Lcom/elgato/eyetv/m;->btn_right:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/t;->Q:Landroid/widget/Button;

    sget v0, Lcom/elgato/eyetv/m;->caption:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/t;->R:Landroid/widget/TextView;

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/t;->f(Z)V

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/t;->g(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->Q:Landroid/widget/Button;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->Q:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/u;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/u;-><init>(Lcom/elgato/eyetv/ui/t;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->P:Landroid/widget/Button;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->P:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/v;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/v;-><init>(Lcom/elgato/eyetv/ui/t;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->w()V

    invoke-static {v3}, Lcom/elgato/eyetv/e;->b(Z)V

    return-void
.end method

.method public e(I)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->R:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/t;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method public e(Z)V
    .locals 0

    return-void
.end method

.method public f(I)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/t;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/t;->b(Ljava/lang/String;)V

    return-void
.end method

.method public f(Z)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->P:Landroid/widget/Button;

    invoke-virtual {p0, v0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/view/View;Z)V

    return-void
.end method

.method public g(I)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->P:Landroid/widget/Button;

    invoke-virtual {p0, v0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/view/View;I)V

    return-void
.end method

.method public g(Z)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->Q:Landroid/widget/Button;

    invoke-virtual {p0, v0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/view/View;Z)V

    return-void
.end method

.method public h(I)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->Q:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/t;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method public h(Z)V
    .locals 0

    return-void
.end method

.method public i(I)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/t;->Q:Landroid/widget/Button;

    invoke-virtual {p0, v0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/view/View;I)V

    return-void
.end method

.method public i(Z)V
    .locals 0

    return-void
.end method

.method public w()V
    .locals 0

    return-void
.end method

.method protected x()V
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->H()Z

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->slideleftshow:I

    sget v2, Lcom/elgato/eyetv/i;->slidelefthide:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    :cond_0
    return-void
.end method

.method protected y()V
    .locals 3

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->H()Z

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->sliderightshow:I

    sget v2, Lcom/elgato/eyetv/i;->sliderighthide:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    :cond_0
    return-void
.end method
