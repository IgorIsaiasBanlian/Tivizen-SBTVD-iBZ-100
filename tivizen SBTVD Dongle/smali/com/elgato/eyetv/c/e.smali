.class public Lcom/elgato/eyetv/c/e;
.super Lcom/elgato/eyetv/c/d;


# instance fields
.field private c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/c/d;-><init>(Ljava/lang/String;I)V

    iput-boolean p3, p0, Lcom/elgato/eyetv/c/e;->c:Z

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Z)V
    .locals 1

    iput-boolean p2, p0, Lcom/elgato/eyetv/c/e;->c:Z

    iget v0, p0, Lcom/elgato/eyetv/c/e;->b:I

    invoke-static {v0, p1}, Lcom/elgato/eyetv/c/a;->a(ILandroid/content/Context;)V

    return-void
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/c/e;->c:Z

    return v0
.end method

.method public a(Lorg/json/JSONObject;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    :goto_0
    return v0

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/elgato/eyetv/c/e;->a:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/elgato/eyetv/c/e;->c:Z

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public b(Lorg/json/JSONObject;)Z
    .locals 2

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/c/e;->a:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/elgato/eyetv/c/e;->c:Z

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/elgato/eyetv/c/e;->c:Z

    const/4 v0, 0x1

    goto :goto_0
.end method
