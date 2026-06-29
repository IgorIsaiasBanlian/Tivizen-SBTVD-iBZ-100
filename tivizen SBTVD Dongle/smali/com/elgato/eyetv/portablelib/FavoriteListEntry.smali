.class public Lcom/elgato/eyetv/portablelib/FavoriteListEntry;
.super Ljava/lang/Object;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field private c:Lcom/elgato/eyetv/portablelib/ChannelList;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method a(Lcom/elgato/eyetv/portablelib/ChannelList;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->b:Ljava/lang/String;

    return-object v0
.end method

.method public c()Lcom/elgato/eyetv/portablelib/ChannelList;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "FavoriteListEntry \'%s\'"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->a()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
