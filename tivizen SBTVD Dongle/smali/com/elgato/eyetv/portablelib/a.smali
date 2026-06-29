.class public Lcom/elgato/eyetv/portablelib/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/s;


# instance fields
.field a:Lcom/elgato/eyetv/portablelib/swig/k;

.field b:I

.field c:Z


# direct methods
.method constructor <init>(J)V
    .locals 2

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/elgato/eyetv/portablelib/a;->b:I

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/a;->c:Z

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/k;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, v1}, Lcom/elgato/eyetv/portablelib/swig/k;-><init>(JZ)V

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    return-void
.end method

.method constructor <init>(Lcom/elgato/eyetv/portablelib/swig/k;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/elgato/eyetv/portablelib/a;->b:I

    iput-boolean v0, p0, Lcom/elgato/eyetv/portablelib/a;->c:Z

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/elgato/eyetv/portablelib/a;
    .locals 2

    new-instance v0, Lcom/elgato/eyetv/portablelib/a;

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/swig/k;->a(Ljava/lang/String;)Lcom/elgato/eyetv/portablelib/swig/k;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/portablelib/a;-><init>(Lcom/elgato/eyetv/portablelib/swig/k;)V

    return-object v0
.end method


# virtual methods
.method public a()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "saved_in_cpp"

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/k;->a(I)V

    return-void
.end method

.method public a(II)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/k;->a(II)Z

    return-void
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/elgato/eyetv/portablelib/a;->c:Z

    if-ne v1, v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-boolean v1, p0, Lcom/elgato/eyetv/portablelib/a;->c:Z

    invoke-static {}, Lcom/elgato/eyetv/a;->d()Lcom/elgato/eyetv/portablelib/swig/f;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/a;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/a;->e()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3, p2}, Lcom/elgato/eyetv/portablelib/swig/f;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "-"

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "."

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    const-string v2, "_"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "channellogos_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "drawable"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/portablelib/a;->b:I

    goto :goto_0
.end method

.method public a(Landroid/graphics/Bitmap;)Z
    .locals 9

    const/4 v0, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/k;->j()I

    move-result v1

    if-eqz v1, :cond_0

    shr-int/lit8 v4, v1, 0x10

    const v5, 0xffff

    and-int/2addr v1, v5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-ne v5, v4, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-ne v4, v1, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v1, p1}, Lcom/elgato/eyetv/portablelib/swig/k;->a(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v6, "screenshot"

    const-string v7, "screenshot updateDrawableFromBitmap time=%d"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    sub-long v2, v4, v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v8, v0

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v1

    goto :goto_0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->b()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->d()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public e()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->e()I

    move-result v0

    return v0
.end method

.method public f()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->f()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->g()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    return v0
.end method

.method public g()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->g()I

    move-result v0

    return v0
.end method

.method public h()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->h()Z

    move-result v0

    return v0
.end method

.method public i()Lcom/elgato/eyetv/portablelib/swig/k;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    return-object v0
.end method

.method public j()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/portablelib/a;->b:I

    return v0
.end method

.method public k()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/a;->a:Lcom/elgato/eyetv/portablelib/swig/k;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/k;->i()Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "Channel \'%s\'"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
