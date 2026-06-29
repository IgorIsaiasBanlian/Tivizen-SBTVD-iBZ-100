.class public Lcom/elgato/eyetv/ui/cx;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field protected S:Lcom/elgato/eyetv/a/a;

.field private T:Landroid/widget/ProgressBar;

.field private U:Landroid/widget/TextView;

.field private V:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_sattelite:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cx;->V:Landroid/os/Handler;

    return-void
.end method

.method private B()V
    .locals 9

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->N:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->xxx_device_not_selected:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->K()I

    move-result v0

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->N:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->xxx_no_favorites:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(I)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->K()I

    move-result v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;I)V

    const-class v0, Lcom/elgato/eyetv/ui/am;

    const-class v1, Lcom/elgato/eyetv/ui/LiveTvFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/cx;->b(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_2
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move v7, v5

    :goto_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->K()I

    move-result v0

    if-ge v7, v0, :cond_4

    const-string v4, ""

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/a/a;->e(I)Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->a()Ljava/lang/String;

    move-result-object v4

    :cond_3
    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v1, Lcom/elgato/eyetv/n;->listitem_satellite:I

    int-to-long v2, v7

    sget v6, Lcom/elgato/eyetv/l;->chevron:I

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;II)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v8}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    goto :goto_0
.end method

.method private I()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->H()I

    move-result v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->I()I

    move-result v1

    if-lez v1, :cond_0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/cx;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/cx;->I()V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/cx;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/cx;->c(I)V

    return-void
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/cx;)Landroid/widget/ProgressBar;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method private c(I)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->U:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static synthetic c(Lcom/elgato/eyetv/ui/cx;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/cx;->B()V

    return-void
.end method


# virtual methods
.method public A()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->V:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;I)V

    const-class v0, Lcom/elgato/eyetv/ui/am;

    const-class v1, Lcom/elgato/eyetv/ui/LiveTvFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/cx;->a(Ljava/lang/Class;Ljava/lang/Class;)V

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

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/cx;->b(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-class v1, Lcom/elgato/eyetv/ui/EyeTVMain;

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/a;->b(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0
.end method

.method public h(Z)V
    .locals 0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->w()V

    goto :goto_0
.end method

.method public l()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->A()V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->l()V

    return-void
.end method

.method public w()V
    .locals 5

    const/4 v1, 0x0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->w()V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cx;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->channel_progress:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cx;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    sget v0, Lcom/elgato/eyetv/m;->progress_bar_title:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cx;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cx;->U:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->U:Landroid/widget/TextView;

    sget v2, Lcom/elgato/eyetv/o;->progress_bar_title:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/cx;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cx;->a(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->T:Landroid/widget/ProgressBar;

    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->d()Landroid/support/v4/app/g;

    move-result-object v2

    new-instance v3, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v3, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v4, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v2, v3, v4, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cx;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->J()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->N:Lcom/elgato/eyetv/ui/dw;

    const-string v2, ""

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/cx;->I()V

    invoke-direct {p0, v1}, Lcom/elgato/eyetv/ui/cx;->c(I)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->z()V

    :goto_1
    return-void

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/cx;->c(I)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/cx;->B()V

    goto :goto_1
.end method

.method public z()V
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cx;->A()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cx;->V:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/ui/cy;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cy;-><init>(Lcom/elgato/eyetv/ui/cx;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
