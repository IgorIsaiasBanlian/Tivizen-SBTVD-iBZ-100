.class public Lcom/elgato/eyetv/ui/am;
.super Lcom/elgato/eyetv/ui/co;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/a/a;

.field protected S:Lcom/elgato/eyetv/ui/dw;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_livetv:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/co;-><init>(I)V

    return-void
.end method

.method private A()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/e;->i()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-static {v1, v0}, Lcom/elgato/eyetv/d/b;->a(Lcom/elgato/eyetv/a/a;Lcom/elgato/eyetv/portablelib/ChannelList;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/am;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/am;->S:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->no_channels:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/am;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private z()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->K()I

    move-result v0

    if-gtz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/elgato/eyetv/e;->i()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->L()Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/am;->d()Landroid/support/v4/app/g;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;I)V

    goto :goto_0
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 2

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/a;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/elgato/eyetv/e;->b(Lcom/elgato/eyetv/portablelib/a;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/a;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/am;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-class v1, Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;)V

    :cond_0
    return-void
.end method

.method public e(Z)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    const-class v0, Lcom/elgato/eyetv/ui/ax;

    const-class v1, Lcom/elgato/eyetv/ui/NoDeviceFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/am;->b(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/am;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-class v1, Lcom/elgato/eyetv/ui/EyeTVMain;

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/a;->b(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0
.end method

.method public h(Z)V
    .locals 2

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->C()Z

    move-result v0

    if-eqz v0, :cond_2

    const-class v0, Lcom/elgato/eyetv/ui/cx;

    const-class v1, Lcom/elgato/eyetv/ui/SatelliteFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/am;->b(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/am;->w()V

    goto :goto_0
.end method

.method public w()V
    .locals 5

    const/4 v0, 0x1

    invoke-super {p0}, Lcom/elgato/eyetv/ui/co;->w()V

    new-instance v1, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/am;->d()Landroid/support/v4/app/g;

    move-result-object v2

    new-instance v3, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v3, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v4, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v1, v2, v3, v4, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v1, p0, Lcom/elgato/eyetv/ui/am;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v1

    iput-object v1, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->K()I

    move-result v1

    if-le v1, v0, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/am;->b(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/am;->f(Z)V

    :goto_0
    invoke-direct {p0}, Lcom/elgato/eyetv/ui/am;->z()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/am;->A()V

    :goto_1
    return-void

    :cond_0
    iget-object v1, p0, Lcom/elgato/eyetv/ui/am;->N:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/am;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v1

    if-nez v1, :cond_1

    :goto_2
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/am;->f(Z)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/am;->S:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->xxx_device_not_selected:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(I)V

    goto :goto_1
.end method
