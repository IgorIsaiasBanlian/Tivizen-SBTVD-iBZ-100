.class public Lcom/elgato/eyetv/ui/dh;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/au;


# instance fields
.field protected final N:Lcom/elgato/eyetv/portablelib/ChannelList;

.field protected S:Lcom/elgato/eyetv/ui/dw;

.field protected T:Z

.field private U:Lcom/elgato/eyetv/ui/controls/e;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_stdlist:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/dh;->T:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dh;->U:Lcom/elgato/eyetv/ui/controls/e;

    invoke-static {}, Lcom/elgato/eyetv/e;->i()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/dh;)Lcom/elgato/eyetv/ui/controls/e;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->U:Lcom/elgato/eyetv/ui/controls/e;

    return-object v0
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/controls/e;)Lcom/elgato/eyetv/ui/controls/e;
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dh;->U:Lcom/elgato/eyetv/ui/controls/e;

    return-object p1
.end method

.method private z()V
    .locals 9

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->no_channels:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dh;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lcom/elgato/eyetv/ui/dk;

    invoke-direct {v2, p0, v4}, Lcom/elgato/eyetv/ui/dk;-><init>(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/di;)V

    new-instance v3, Lcom/elgato/eyetv/ui/dj;

    invoke-direct {v3, p0, v4}, Lcom/elgato/eyetv/ui/dj;-><init>(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/di;)V

    const/4 v0, 0x0

    :goto_1
    iget-object v4, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v4}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v4

    if-ge v0, v4, :cond_2

    iget-object v4, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v4, v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(I)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v4

    new-instance v5, Lcom/elgato/eyetv/ui/controls/e;

    invoke-virtual {v4}, Lcom/elgato/eyetv/portablelib/a;->f()I

    move-result v6

    int-to-long v6, v6

    invoke-virtual {v4}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lcom/elgato/eyetv/ui/controls/e;-><init>(JLjava/lang/String;)V

    invoke-virtual {v5, v4}, Lcom/elgato/eyetv/ui/controls/e;->a(Ljava/lang/Object;)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v4, p0, Lcom/elgato/eyetv/ui/dh;->T:Z

    if-eqz v4, :cond_1

    invoke-virtual {v5, v2}, Lcom/elgato/eyetv/ui/controls/e;->b(Lcom/elgato/eyetv/ui/controls/n;)V

    invoke-virtual {v5, v3}, Lcom/elgato/eyetv/ui/controls/e;->c(Lcom/elgato/eyetv/ui/controls/n;)V

    sget-object v4, Lcom/elgato/eyetv/ui/controls/f;->a:Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v4}, Lcom/elgato/eyetv/ui/controls/f;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/elgato/eyetv/ui/controls/e;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    new-instance v2, Lcom/elgato/eyetv/ui/as;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dh;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/controls/m;

    invoke-direct {v2, v3, v0, p0}, Lcom/elgato/eyetv/ui/as;-><init>(Landroid/content/Context;[Lcom/elgato/eyetv/ui/controls/m;Lcom/elgato/eyetv/ui/au;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/dw;->a(Lcom/elgato/eyetv/ui/al;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->b()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/elgato/eyetv/ui/as;->a(Landroid/widget/ListView;)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->no_channels:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dh;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method public a(I)Lcom/elgato/eyetv/ui/controls/m;
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(I)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    new-instance v1, Lcom/elgato/eyetv/ui/controls/e;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/a;->f()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lcom/elgato/eyetv/ui/controls/e;-><init>(JLjava/lang/String;)V

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/dh;->T:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/ui/controls/f;->a:Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/f;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/controls/e;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    :cond_0
    return-object v1
.end method

.method public a()V
    .locals 0

    return-void
.end method

.method public a(II)V
    .locals 5

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->b()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/a;->g()I

    move-result v3

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/a;->g()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/elgato/eyetv/portablelib/a;->a(I)V

    invoke-virtual {v1, v3}, Lcom/elgato/eyetv/portablelib/a;->a(I)V

    invoke-static {v2, p1, p2}, Ljava/util/Collections;->swap(Ljava/util/List;II)V

    return-void
.end method

.method public b()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dh;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/support/v4/app/g;->setRequestedOrientation(I)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dh;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/g;->setRequestedOrientation(I)V

    goto :goto_0
.end method

.method public o()V
    .locals 3

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->o()V

    sget-object v0, Lcom/elgato/eyetv/c/a;->f:Lcom/elgato/eyetv/c/f;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dh;->d()Landroid/support/v4/app/g;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/c/f;->a(Landroid/content/Context;Lcom/elgato/eyetv/portablelib/ChannelList;)V

    return-void
.end method

.method public w()V
    .locals 5

    sget v0, Lcom/elgato/eyetv/o;->caption_sort_channels:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dh;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dh;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dh;->f(Z)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dh;->c()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "IsSupportedRemove"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/dh;->T:Z

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dh;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/dh;->z()V

    return-void
.end method
