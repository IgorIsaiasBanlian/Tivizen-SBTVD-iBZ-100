.class public abstract Lcom/elgato/eyetv/ui/ae;
.super Lcom/elgato/eyetv/ui/p;

# interfaces
.implements Lcom/elgato/eyetv/ui/af;


# instance fields
.field private m:I

.field private n:I

.field private o:Ljava/lang/Class;


# direct methods
.method protected constructor <init>(II)V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/p;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/ui/ae;->m:I

    iput p2, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ae;->o:Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>(IILjava/lang/Class;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/p;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/ui/ae;->m:I

    iput p2, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    iput-object p3, p0, Lcom/elgato/eyetv/ui/ae;->o:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/ui/t;->a(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/t;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1, p1}, Lcom/elgato/eyetv/ui/ad;->a(ILcom/elgato/eyetv/ui/t;)V

    return-void
.end method

.method public b(Lcom/elgato/eyetv/ui/t;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1, p1}, Lcom/elgato/eyetv/ui/ad;->c(ILcom/elgato/eyetv/ui/t;)V

    return-void
.end method

.method public d(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/t;->h(Z)V

    :cond_0
    return-void
.end method

.method public e(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/t;->e(Z)V

    :cond_0
    return-void
.end method

.method public f(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/t;->i(Z)V

    :cond_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ae;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/t;->C()V

    :goto_0
    return-void

    :cond_0
    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onBackPressed()V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->onCreate(Landroid/os/Bundle;)V

    iget v0, p0, Lcom/elgato/eyetv/ui/ae;->m:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ae;->setContentView(I)V

    iget v0, p0, Lcom/elgato/eyetv/ui/ae;->n:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ae;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Haven\'t found place for the fragment"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ae;->o:Ljava/lang/Class;

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ae;->o:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/t;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ae;->a(Lcom/elgato/eyetv/ui/t;)V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1

    :cond_1
    :goto_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "FragContainer"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v1, "FragContainer"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method
