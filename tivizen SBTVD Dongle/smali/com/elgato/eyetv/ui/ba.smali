.class public Lcom/elgato/eyetv/ui/ba;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

.field protected S:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_toggle_with_text:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private A()V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ba;->S:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ba;->N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->getState()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/elgato/eyetv/o;->background_audio_notify_on:I

    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/elgato/eyetv/ui/ba;->a(Landroid/widget/TextView;I)V

    return-void

    :cond_0
    sget v0, Lcom/elgato/eyetv/o;->background_audio_notify_off:I

    goto :goto_0
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/ba;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ba;->A()V

    return-void
.end method

.method private z()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ba;->N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    sget-object v1, Lcom/elgato/eyetv/c/a;->c:Lcom/elgato/eyetv/c/e;

    invoke-virtual {v1}, Lcom/elgato/eyetv/c/e;->a()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setState(Z)V

    return-void
.end method


# virtual methods
.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ba;->z()V

    return-void
.end method

.method public m()V
    .locals 3

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->m()V

    sget-object v0, Lcom/elgato/eyetv/c/a;->c:Lcom/elgato/eyetv/c/e;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ba;->d()Landroid/support/v4/app/g;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ba;->N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->getState()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/c/e;->a(Landroid/content/Context;Z)V

    return-void
.end method

.method public w()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/o;->settings_app_play_background:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ba;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ba;->a(Ljava/lang/String;)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ba;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ba;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->text_main:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ba;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ba;->S:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->ipadToggle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ba;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/IpadToggle;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ba;->N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ba;->N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    new-instance v1, Lcom/elgato/eyetv/ui/bb;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bb;-><init>(Lcom/elgato/eyetv/ui/ba;)V

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ba;->N:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    new-instance v1, Lcom/elgato/eyetv/ui/bc;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bc;-><init>(Lcom/elgato/eyetv/ui/ba;)V

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ba;->z()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ba;->A()V

    return-void
.end method
