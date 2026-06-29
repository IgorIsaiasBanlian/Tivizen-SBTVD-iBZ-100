.class public Lcom/elgato/eyetv/ui/bl;
.super Lcom/elgato/eyetv/ui/bj;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/bj;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    sget v0, Lcom/elgato/eyetv/n;->frag_playview_outer:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public d(Landroid/os/Bundle;)V
    .locals 3

    const/4 v1, 0x1

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/bj;->d(Landroid/os/Bundle;)V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bl;->N:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget v0, p0, Lcom/elgato/eyetv/ui/bl;->O:I

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v2, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->g(Z)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/bl;->a(Lcom/elgato/eyetv/portablelib/a;Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
