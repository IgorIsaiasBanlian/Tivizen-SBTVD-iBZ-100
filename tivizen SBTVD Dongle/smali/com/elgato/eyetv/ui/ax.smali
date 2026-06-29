.class public Lcom/elgato/eyetv/ui/ax;
.super Lcom/elgato/eyetv/ui/t;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_nodevice:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method


# virtual methods
.method public h(Z)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/a;->h()Z

    move-result v0

    if-eqz v0, :cond_1

    const-class v0, Lcom/elgato/eyetv/ui/cx;

    const-class v1, Lcom/elgato/eyetv/ui/SatelliteFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/ax;->b(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_1
    const-class v0, Lcom/elgato/eyetv/ui/am;

    const-class v1, Lcom/elgato/eyetv/ui/LiveTvFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/ax;->b(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0
.end method

.method public w()V
    .locals 2

    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ax;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ax;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->device_logo:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ax;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    sget v1, Lcom/elgato/eyetv/l;->device_logo_nl:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    sget v0, Lcom/elgato/eyetv/m;->device_welcome:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ax;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    sget v1, Lcom/elgato/eyetv/l;->device_welcome_2x:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method
