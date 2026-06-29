.class public Lcom/elgato/eyetv/c/i;
.super Lcom/elgato/eyetv/c/d;


# instance fields
.field private c:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IJ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/c/d;-><init>(Ljava/lang/String;I)V

    iput-wide p3, p0, Lcom/elgato/eyetv/c/i;->c:J

    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/c/i;->c:J

    return-wide v0
.end method

.method public a(Landroid/content/Context;J)V
    .locals 1

    iput-wide p2, p0, Lcom/elgato/eyetv/c/i;->c:J

    iget v0, p0, Lcom/elgato/eyetv/c/i;->b:I

    invoke-static {v0, p1}, Lcom/elgato/eyetv/c/a;->a(ILandroid/content/Context;)V

    return-void
.end method

.method public a(Lorg/json/JSONObject;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    :goto_0
    return v0

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/elgato/eyetv/c/i;->a:Ljava/lang/String;

    iget-wide v2, p0, Lcom/elgato/eyetv/c/i;->c:J

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public b(Lorg/json/JSONObject;)Z
    .locals 3

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/c/i;->a:Ljava/lang/String;

    iget-wide v1, p0, Lcom/elgato/eyetv/c/i;->c:J

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/elgato/eyetv/c/i;->c:J

    const/4 v0, 0x1

    goto :goto_0
.end method
