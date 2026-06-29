.class public Lcom/elgato/eyetv/portablelib/ChannelList;
.super Ljava/lang/Object;


# instance fields
.field protected a:Ljava/util/ArrayList;

.field b:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->b:Z

    const-string v0, "XXX"

    const-string v1, "New channel list"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public a(I)Lcom/elgato/eyetv/portablelib/a;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/a;

    return-object v0
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->b:Z

    if-ne v1, v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iput-boolean v1, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->b:Z

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addChannel(J)V
    .locals 3

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/k;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, v1}, Lcom/elgato/eyetv/portablelib/swig/k;-><init>(JZ)V

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    new-instance v2, Lcom/elgato/eyetv/portablelib/a;

    invoke-direct {v2, v0}, Lcom/elgato/eyetv/portablelib/a;-><init>(Lcom/elgato/eyetv/portablelib/swig/k;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public b()Ljava/util/ArrayList;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    return-object v0
.end method

.method public c()V
    .locals 2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/ChannelList;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/a;->k()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method
