.class public Lcom/elgato/eyetv/ui/an;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field protected S:Lcom/elgato/eyetv/ui/controls/a;

.field private final T:Ljava/util/ArrayList;

.field private U:Lcom/elgato/eyetv/ui/controls/x;


# direct methods
.method public constructor <init>()V
    .locals 5

    sget v0, Lcom/elgato/eyetv/n;->frag_stdlist:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/an;->T:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/an;->U:Lcom/elgato/eyetv/ui/controls/x;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/a;

    sget v1, Lcom/elgato/eyetv/o;->button_done:I

    sget v2, Lcom/elgato/eyetv/o;->button_edit:I

    sget v3, Lcom/elgato/eyetv/l;->button_blue:I

    sget v4, Lcom/elgato/eyetv/l;->button_black:I

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/a;-><init>(IIII)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/an;->S:Lcom/elgato/eyetv/ui/controls/a;

    return-void
.end method

.method private A()V
    .locals 12

    const/4 v2, 0x0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/an;->z()Ljava/util/List;

    move-result-object v1

    const/4 v0, 0x0

    new-instance v8, Lcom/elgato/eyetv/ui/ar;

    invoke-direct {v8, p0, v2}, Lcom/elgato/eyetv/ui/ar;-><init>(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/ao;)V

    new-instance v9, Lcom/elgato/eyetv/ui/aq;

    invoke-direct {v9, p0, v2}, Lcom/elgato/eyetv/ui/aq;-><init>(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/ao;)V

    new-instance v10, Lcom/elgato/eyetv/ui/ap;

    invoke-direct {v10, p0, v2}, Lcom/elgato/eyetv/ui/ap;-><init>(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/ao;)V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/an;->T:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    move v7, v0

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/elgato/eyetv/d;

    if-nez v7, :cond_0

    new-instance v0, Lcom/elgato/eyetv/ui/controls/x;

    int-to-long v1, v7

    iget-object v3, v6, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    iget-object v4, v6, Lcom/elgato/eyetv/d;->c:Ljava/lang/String;

    sget v5, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/x;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    :goto_1
    invoke-virtual {v0, v6}, Lcom/elgato/eyetv/ui/controls/x;->a(Ljava/lang/Object;)V

    invoke-virtual {v0, v9}, Lcom/elgato/eyetv/ui/controls/x;->a(Lcom/elgato/eyetv/ui/controls/n;)V

    invoke-virtual {v0, v8}, Lcom/elgato/eyetv/ui/controls/x;->b(Lcom/elgato/eyetv/ui/controls/n;)V

    invoke-virtual {v0, v10}, Lcom/elgato/eyetv/ui/controls/x;->c(Lcom/elgato/eyetv/ui/controls/n;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/an;->T:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/ui/controls/x;

    int-to-long v1, v7

    iget-object v3, v6, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    iget-object v4, v6, Lcom/elgato/eyetv/d;->c:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/x;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/an;->T:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/an;)Lcom/elgato/eyetv/ui/controls/x;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->U:Lcom/elgato/eyetv/ui/controls/x;

    return-object v0
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/controls/x;)Lcom/elgato/eyetv/ui/controls/x;
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/an;->U:Lcom/elgato/eyetv/ui/controls/x;

    return-object p1
.end method

.method private z()Ljava/util/List;
    .locals 8

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v6, v0

    :goto_0
    const/16 v0, 0x14

    if-ge v6, v0, :cond_0

    new-instance v0, Lcom/elgato/eyetv/d;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "name "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "city "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "07.03.2012"

    const-string v4, "13.03.2012"

    invoke-static {}, Lcom/elgato/eyetv/e;->i()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/d;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/elgato/eyetv/portablelib/ChannelList;)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_0

    :cond_0
    return-object v7
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->T:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/x;

    if-eq v0, p1, :cond_0

    sget v2, Lcom/elgato/eyetv/l;->dummy:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/x;->a(I)V

    goto :goto_0

    :cond_0
    sget v2, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/x;->a(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected b(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->S:Lcom/elgato/eyetv/ui/controls/a;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/controls/a;->a(Landroid/view/View;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->a()[Lcom/elgato/eyetv/ui/controls/m;

    move-result-object v3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->S:Lcom/elgato/eyetv/ui/controls/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/a;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/ui/controls/y;->a:Lcom/elgato/eyetv/ui/controls/y;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/y;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    move-object v1, v0

    :goto_0
    array-length v4, v3

    const/4 v0, 0x0

    move v2, v0

    :goto_1
    if-ge v2, v4, :cond_1

    aget-object v0, v3, v2

    check-cast v0, Lcom/elgato/eyetv/ui/controls/x;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/x;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/elgato/eyetv/ui/controls/y;->b:Lcom/elgato/eyetv/ui/controls/y;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/y;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/an;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    return-void
.end method

.method public w()V
    .locals 4

    const/4 v1, 0x1

    sget v0, Lcom/elgato/eyetv/o;->settings_channels_location:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/an;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/an;->f(I)V

    sget v0, Lcom/elgato/eyetv/o;->button_edit:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/an;->h(I)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/an;->f(Z)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/an;->g(Z)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/an;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/an;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/an;->A()V

    return-void
.end method
