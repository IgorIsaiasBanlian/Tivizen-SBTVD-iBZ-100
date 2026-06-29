.class public Lcom/elgato/eyetv/c/g;
.super Lcom/elgato/eyetv/c/d;


# instance fields
.field private c:Lcom/elgato/eyetv/a/a;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/c/d;-><init>(Ljava/lang/String;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/c/g;->c:Lcom/elgato/eyetv/a/a;

    return-void
.end method


# virtual methods
.method public a()Lcom/elgato/eyetv/a/a;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/c/g;->c:Lcom/elgato/eyetv/a/a;

    return-object v0
.end method

.method public a(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V
    .locals 1

    iput-object p2, p0, Lcom/elgato/eyetv/c/g;->c:Lcom/elgato/eyetv/a/a;

    iget v0, p0, Lcom/elgato/eyetv/c/g;->b:I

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
    iget-object v1, p0, Lcom/elgato/eyetv/c/g;->c:Lcom/elgato/eyetv/a/a;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/elgato/eyetv/c/g;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/elgato/eyetv/c/g;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v2}, Lcom/elgato/eyetv/a/a;->a()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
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
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/elgato/eyetv/c/g;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v0, Lcom/elgato/eyetv/a/a;

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/a/a;-><init>(Lorg/json/JSONObject;)V

    iput-object v0, p0, Lcom/elgato/eyetv/c/g;->c:Lcom/elgato/eyetv/a/a;

    const/4 v0, 0x1

    goto :goto_0
.end method
