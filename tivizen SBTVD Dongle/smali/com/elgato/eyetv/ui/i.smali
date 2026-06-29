.class public Lcom/elgato/eyetv/ui/i;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/portablelib/c;
.implements Lcom/elgato/eyetv/ui/e;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/b;

.field private S:Lcom/elgato/eyetv/a/a;

.field private T:Landroid/widget/ProgressBar;

.field private U:Landroid/widget/Button;

.field private V:Landroid/widget/Button;

.field private W:Lcom/elgato/eyetv/ui/dy;

.field private X:Landroid/widget/TextView;

.field private Y:Z

.field private Z:Z

.field private aa:Z

.field private ab:Lcom/elgato/eyetv/ui/m;

.field private ac:Lcom/elgato/eyetv/b;

.field private ad:I

.field private ae:Ljava/util/Vector;

.field private af:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    sget v0, Lcom/elgato/eyetv/n;->frag_autoscan:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/i;->Z:Z

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/i;->aa:Z

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->ae:Ljava/util/Vector;

    new-instance v0, Lcom/elgato/eyetv/b;

    invoke-direct {v0}, Lcom/elgato/eyetv/b;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b;->a()I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/i;->ad:I

    iput v1, p0, Lcom/elgato/eyetv/ui/i;->af:I

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    return-void
.end method

.method private I()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    if-ne v3, v0, :cond_0

    iput-boolean v2, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    iput-boolean v2, p0, Lcom/elgato/eyetv/ui/i;->Z:Z

    iput-boolean v2, p0, Lcom/elgato/eyetv/ui/i;->aa:Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    sget v1, Lcom/elgato/eyetv/o;->button_scan:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v0, v2, v3}, Lcom/elgato/eyetv/ui/p;->a(ZZ)V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/i;[Lcom/elgato/eyetv/portablelib/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/i;->b([Lcom/elgato/eyetv/portablelib/a;)V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/i;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->aa:Z

    return v0
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/i;)Lcom/elgato/eyetv/ui/dy;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->W:Lcom/elgato/eyetv/ui/dy;

    return-object v0
.end method

.method private b([Lcom/elgato/eyetv/portablelib/a;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getMax()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    if-nez v0, :cond_1

    new-instance v2, Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-direct {v2}, Lcom/elgato/eyetv/portablelib/ChannelList;-><init>()V

    move v0, v1

    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_0

    aget-object v3, p1, v0

    invoke-virtual {v2, v3}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(Lcom/elgato/eyetv/portablelib/a;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    invoke-static {}, Lcom/elgato/eyetv/d/h;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/ChannelList;)V

    sget-object v0, Lcom/elgato/eyetv/c/a;->f:Lcom/elgato/eyetv/c/f;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lcom/elgato/eyetv/c/f;->a(Landroid/content/Context;Lcom/elgato/eyetv/portablelib/ChannelList;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->X:Landroid/widget/TextView;

    sget v3, Lcom/elgato/eyetv/o;->text_tivizen_found_n_channels:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    sget v5, Lcom/elgato/eyetv/o;->app_label:I

    invoke-virtual {p0, v5}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    sget v2, Lcom/elgato/eyetv/o;->button_scan:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/i;->aa:Z

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v0, v1, v6}, Lcom/elgato/eyetv/ui/p;->a(ZZ)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->X:Landroid/widget/TextView;

    sget v2, Lcom/elgato/eyetv/o;->autotune_explanation_before:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    sget v4, Lcom/elgato/eyetv/o;->app_label:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method


# virtual methods
.method public A()Ljava/util/ArrayList;
    .locals 9

    const/4 v6, 0x0

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    move v7, v6

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b;->c()I

    move-result v0

    if-ge v7, v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/b;->a(I)Lcom/elgato/eyetv/c;

    move-result-object v5

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v1, Lcom/elgato/eyetv/n;->listitem_country:I

    int-to-long v2, v7

    invoke-virtual {v5}, Lcom/elgato/eyetv/c;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5}, Lcom/elgato/eyetv/c;->c()I

    move-result v5

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;II)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_0

    :cond_0
    return-object v8
.end method

.method protected B()V
    .locals 4

    const/4 v3, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->E()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->g()Lcom/elgato/eyetv/portablelib/swig/g;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/g;->c()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->N:Lcom/elgato/eyetv/ui/b;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;Lcom/elgato/eyetv/portablelib/swig/g;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/b;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->N:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->show()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v0, v3, v3}, Lcom/elgato/eyetv/ui/p;->a(ZZ)V

    iput-boolean v3, p0, Lcom/elgato/eyetv/ui/i;->aa:Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/c;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->X:Landroid/widget/TextView;

    sget v2, Lcom/elgato/eyetv/o;->text_scanning:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    sget v2, Lcom/elgato/eyetv/o;->button_cancel:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    iget v2, p0, Lcom/elgato/eyetv/ui/i;->ad:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/b;->a(I)Lcom/elgato/eyetv/c;

    move-result-object v2

    new-instance v3, Lcom/elgato/eyetv/portablelib/swig/h;

    invoke-direct {v3}, Lcom/elgato/eyetv/portablelib/swig/h;-><init>()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->E()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ae:Ljava/util/Vector;

    iget v1, p0, Lcom/elgato/eyetv/ui/i;->af:I

    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/n;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/n;->b:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/i;->a(Lcom/elgato/eyetv/portablelib/swig/h;)V

    :goto_1
    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v2}, Lcom/elgato/eyetv/c;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0, v3}, Lcom/elgato/eyetv/a/a;->a(Ljava/lang/String;ILcom/elgato/eyetv/portablelib/swig/h;)Z

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1
.end method

.method public a()V
    .locals 0

    return-void
.end method

.method public a(I)V
    .locals 4

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ab:Lcom/elgato/eyetv/ui/m;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->ab:Lcom/elgato/eyetv/ui/m;

    const/16 v2, 0x103

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/elgato/eyetv/ui/m;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/m;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method public a(II)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    mul-int/lit16 v1, p1, 0x2710

    div-int/2addr v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public a(Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->N:Lcom/elgato/eyetv/ui/b;

    if-ne p1, v0, :cond_0

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/a/a;->b(Ljava/lang/String;)Z

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->B()V

    :cond_0
    return-void
.end method

.method protected a(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(Z)V

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/t;->a(Landroid/view/View;)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/portablelib/swig/h;)V
    .locals 6

    const/4 v4, 0x2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ae:Ljava/util/Vector;

    iget v1, p0, Lcom/elgato/eyetv/ui/i;->af:I

    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/n;

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v1, v0, Lcom/elgato/eyetv/ui/n;->c:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_2

    iget-object v1, v0, Lcom/elgato/eyetv/ui/n;->c:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/elgato/eyetv/ui/o;

    iget-object v3, v1, Lcom/elgato/eyetv/ui/o;->a:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/elgato/eyetv/portablelib/swig/h;->a(I)V

    iget-object v3, v1, Lcom/elgato/eyetv/ui/o;->b:Ljava/lang/String;

    const-string v5, "H"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    :goto_1
    invoke-virtual {p1, v3}, Lcom/elgato/eyetv/portablelib/swig/h;->a(I)V

    iget-object v3, v1, Lcom/elgato/eyetv/ui/o;->c:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/elgato/eyetv/portablelib/swig/h;->a(I)V

    iget-object v1, v1, Lcom/elgato/eyetv/ui/o;->b:Ljava/lang/String;

    const-string v3, "23"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    :goto_2
    invoke-virtual {p1, v1}, Lcom/elgato/eyetv/portablelib/swig/h;->a(I)V

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    :cond_0
    move v3, v4

    goto :goto_1

    :cond_1
    move v1, v4

    goto :goto_2

    :cond_2
    return-void
.end method

.method public a([Lcom/elgato/eyetv/portablelib/a;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/c;)V

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/a/a;->a([Lcom/elgato/eyetv/portablelib/a;)V

    :cond_0
    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Z:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ab:Lcom/elgato/eyetv/ui/m;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->ab:Lcom/elgato/eyetv/ui/m;

    const/16 v2, 0x104

    invoke-virtual {v1, v2, p1}, Lcom/elgato/eyetv/ui/m;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/m;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    return-void
.end method

.method public b()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    return v0
.end method

.method c(I)V
    .locals 4

    const/4 v3, 0x0

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/elgato/eyetv/ui/i;->ad:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/b;->a(I)Lcom/elgato/eyetv/c;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c;->c()I

    move-result v2

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/Button;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void

    :cond_0
    iput p1, p0, Lcom/elgato/eyetv/ui/i;->af:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ae:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/n;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/n;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public d(Landroid/os/Bundle;)V
    .locals 3

    new-instance v0, Lcom/elgato/eyetv/ui/ai;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/i;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v2}, Lcom/elgato/eyetv/a/a;->G()Z

    move-result v2

    invoke-direct {v0, v1, p0, v2}, Lcom/elgato/eyetv/ui/ai;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/e;Z)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->N:Lcom/elgato/eyetv/ui/b;

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/t;->d(Landroid/os/Bundle;)V

    return-void
.end method

.method public d(Z)V
    .locals 2

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->aa:Z

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :cond_1
    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/i;->Z:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/i;->Y:Z

    goto :goto_0
.end method

.method public e(Z)V
    .locals 1

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(Z)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->F()V

    goto :goto_0
.end method

.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/i;->I()V

    return-void
.end method

.method public l()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->N:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->dismiss()V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->l()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/t;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->W:Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dy;->g()V

    return-void
.end method

.method public w()V
    .locals 7

    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    sget v0, Lcom/elgato/eyetv/o;->caption_autoscan:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->e(I)V

    invoke-virtual {p0, v5}, Lcom/elgato/eyetv/ui/i;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->button_scan:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    sget v1, Lcom/elgato/eyetv/o;->button_scan:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->U:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/j;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/j;-><init>(Lcom/elgato/eyetv/ui/i;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    sget v0, Lcom/elgato/eyetv/m;->button_country:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/k;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/k;-><init>(Lcom/elgato/eyetv/ui/i;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/i;->V:Landroid/widget/Button;

    const/16 v3, 0x30

    invoke-direct {v0, v1, v2, v6, v3}, Lcom/elgato/eyetv/ui/dy;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;I)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->W:Lcom/elgato/eyetv/ui/dy;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/i;->W:Lcom/elgato/eyetv/ui/dy;

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->A()Ljava/util/ArrayList;

    move-result-object v0

    :goto_0
    new-instance v2, Lcom/elgato/eyetv/ui/l;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/l;-><init>(Lcom/elgato/eyetv/ui/i;)V

    invoke-virtual {v1, v0, v2}, Lcom/elgato/eyetv/ui/dy;->a(Ljava/util/List;Lcom/elgato/eyetv/ui/dx;)V

    const/4 v0, -0x1

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ac:Lcom/elgato/eyetv/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b;->a()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->c(I)V

    :goto_1
    sget v0, Lcom/elgato/eyetv/m;->progress:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    const/16 v1, 0x2710

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->T:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    sget v0, Lcom/elgato/eyetv/m;->scan_results:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/i;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->X:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->X:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/o;->autotune_explanation_before:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    sget v3, Lcom/elgato/eyetv/o;->app_label:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/i;->b(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/elgato/eyetv/ui/m;

    invoke-direct {v0, p0, v6}, Lcom/elgato/eyetv/ui/m;-><init>(Lcom/elgato/eyetv/ui/i;Lcom/elgato/eyetv/ui/j;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/i;->ab:Lcom/elgato/eyetv/ui/m;

    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->z()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/i;->c(I)V

    goto :goto_1
.end method

.method protected x()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->grow_from_middle:I

    sget v2, Lcom/elgato/eyetv/i;->shrink_to_middle:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->grow_from_middle_horizontal:I

    sget v2, Lcom/elgato/eyetv/i;->shrink_to_middle_horizontal:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    goto :goto_0
.end method

.method protected y()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->x()V

    return-void
.end method

.method public z()Ljava/util/ArrayList;
    .locals 12

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/i;->e()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lcom/elgato/eyetv/q;->frequencies:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/res/XmlResourceParser;->next()I

    invoke-interface {v10}, Landroid/content/res/XmlResourceParser;->getEventType()I

    move-result v0

    move v11, v1

    move-object v1, v2

    move v2, v11

    :goto_0
    const/4 v3, 0x1

    if-eq v0, v3, :cond_2

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    invoke-interface {v10}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Frequencies_dvbs"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v8, Lcom/elgato/eyetv/ui/n;

    invoke-direct {v8, p0}, Lcom/elgato/eyetv/ui/n;-><init>(Lcom/elgato/eyetv/ui/i;)V

    const/4 v0, 0x0

    const-string v1, "Country"

    invoke-interface {v10, v0, v1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/elgato/eyetv/ui/n;->a:Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "OrbitalPosition"

    invoke-interface {v10, v0, v1}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/elgato/eyetv/ui/n;->b:Ljava/lang/String;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/i;->ae:Ljava/util/Vector;

    invoke-virtual {v0, v8}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v1, Lcom/elgato/eyetv/n;->listitem_country:I

    add-int/lit8 v7, v2, 0x1

    int-to-long v2, v2

    iget-object v4, v8, Lcom/elgato/eyetv/ui/n;->a:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;II)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v1, v7

    move-object v2, v8

    :goto_1
    invoke-interface {v10}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move v11, v1

    move-object v1, v2

    move v2, v11

    goto :goto_0

    :cond_0
    invoke-interface {v10}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Frequency_dvbs"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/elgato/eyetv/ui/o;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/ui/o;-><init>(Lcom/elgato/eyetv/ui/i;)V

    const/4 v3, 0x0

    const-string v4, "Frequency"

    invoke-interface {v10, v3, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/elgato/eyetv/ui/o;->a:Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "Polarisation"

    invoke-interface {v10, v3, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/elgato/eyetv/ui/o;->b:Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "SymbolRate"

    invoke-interface {v10, v3, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/elgato/eyetv/ui/o;->c:Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "Modulation"

    invoke-interface {v10, v3, v4}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/elgato/eyetv/ui/o;->d:Ljava/lang/String;

    iget-object v3, v1, Lcom/elgato/eyetv/ui/n;->c:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    move v11, v2

    move-object v2, v1

    move v1, v11

    goto :goto_1

    :catch_0
    move-exception v0

    :cond_2
    return-object v9
.end method
