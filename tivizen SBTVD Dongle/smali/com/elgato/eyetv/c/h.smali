.class public Lcom/elgato/eyetv/c/h;
.super Lcom/elgato/eyetv/c/d;


# instance fields
.field private c:I


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/c/d;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/elgato/eyetv/c/h;->c:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/c/h;->c:I

    return v0
.end method

.method public a(Landroid/content/Context;I)V
    .locals 1

    iput p2, p0, Lcom/elgato/eyetv/c/h;->c:I

    iget v0, p0, Lcom/elgato/eyetv/c/h;->b:I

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
    iget-object v1, p0, Lcom/elgato/eyetv/c/h;->a:Ljava/lang/String;

    iget v2, p0, Lcom/elgato/eyetv/c/h;->c:I

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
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
    iget-object v0, p0, Lcom/elgato/eyetv/c/h;->a:Ljava/lang/String;

    iget v1, p0, Lcom/elgato/eyetv/c/h;->c:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/c/h;->c:I

    const/4 v0, 0x1

    goto :goto_0
.end method
