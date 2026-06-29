.class public Lcom/elgato/eyetv/c/f;
.super Lcom/elgato/eyetv/c/d;


# instance fields
.field private c:Lcom/elgato/eyetv/portablelib/ChannelList;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/c/d;-><init>(Ljava/lang/String;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-void
.end method


# virtual methods
.method public a()Lcom/elgato/eyetv/portablelib/ChannelList;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-object v0
.end method

.method public a(Landroid/content/Context;Lcom/elgato/eyetv/portablelib/ChannelList;)V
    .locals 1

    iput-object p2, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    iget v0, p0, Lcom/elgato/eyetv/c/f;->b:I

    invoke-static {v0, p1}, Lcom/elgato/eyetv/c/a;->a(ILandroid/content/Context;)V

    return-void
.end method

.method public a(Lorg/json/JSONObject;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    :goto_0
    return v0

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/ChannelList;->b()Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "saved-channels"

    iget-object v2, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/ChannelList;->b()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v2}, Lcom/elgato/eyetv/c/b;->a(Ljava/util/Collection;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public b(Lorg/json/JSONObject;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/elgato/eyetv/c/f;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-direct {v2}, Lcom/elgato/eyetv/portablelib/ChannelList;-><init>()V

    iput-object v2, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2

    const-string v3, "saved_in_cpp"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-static {v2}, Lcom/elgato/eyetv/portablelib/a;->a(Ljava/lang/String;)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v2

    if-eqz v2, :cond_2

    iget-object v3, p0, Lcom/elgato/eyetv/c/f;->c:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v3, v2}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(Lcom/elgato/eyetv/portablelib/a;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    goto :goto_0
.end method
