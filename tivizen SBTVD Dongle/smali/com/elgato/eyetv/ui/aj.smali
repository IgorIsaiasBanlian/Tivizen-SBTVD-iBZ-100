.class public Lcom/elgato/eyetv/ui/aj;
.super Lcom/elgato/eyetv/ui/t;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_guide:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method


# virtual methods
.method public w()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/o;->caption_guide:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aj;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->button_done:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aj;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aj;->f(Z)V

    return-void
.end method

.method protected x()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aj;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->slideup_fast:I

    sget v2, Lcom/elgato/eyetv/i;->none:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aj;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->fadein:I

    sget v2, Lcom/elgato/eyetv/i;->none:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    goto :goto_0
.end method

.method protected y()V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aj;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->none:I

    sget v2, Lcom/elgato/eyetv/i;->fadeout:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    return-void
.end method
