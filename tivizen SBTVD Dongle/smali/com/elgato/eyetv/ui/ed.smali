.class public Lcom/elgato/eyetv/ui/ed;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Landroid/widget/SlidingDrawer$OnDrawerCloseListener;
.implements Landroid/widget/SlidingDrawer$OnDrawerOpenListener;


# instance fields
.field protected final N:Lcom/elgato/eyetv/a/a;

.field protected S:Lcom/elgato/eyetv/ui/controls/IpadToggle;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_toggle_with_text:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ed;->N:Lcom/elgato/eyetv/a/a;

    return-void
.end method


# virtual methods
.method public m()V
    .locals 2

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->m()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ed;->N:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ed;->S:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->getState()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/e;->a(Z)V

    return-void
.end method

.method public onDrawerClosed()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/m;->text_toggle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ed;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/o;->disable_usb_mode:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public onDrawerOpened()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/m;->text_toggle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ed;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/o;->enable_usb_mode:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method public w()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/o;->caption_usb_mode:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ed;->e(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ed;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->ipadToggle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ed;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/IpadToggle;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ed;->S:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ed;->S:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ed;->S:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ed;->S:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ed;->N:Lcom/elgato/eyetv/a/a;

    iget-object v1, v1, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/e;->a()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setState(Z)V

    return-void
.end method
