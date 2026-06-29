.class public Lcom/elgato/eyetv/d/d;
.super Ljava/lang/Object;


# static fields
.field static final a:Ljava/text/SimpleDateFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/elgato/eyetv/d/d;->a:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public static a()J
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static a(JLjava/util/Vector;)Lcom/elgato/eyetv/portablelib/swig/d;
    .locals 5

    const/4 v2, 0x0

    if-eqz p2, :cond_1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {p2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/swig/d;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/d;->d()D

    move-result-wide v3

    double-to-long v3, v3

    cmp-long v3, p0, v3

    if-ltz v3, :cond_0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/d;->e()D

    move-result-wide v3

    double-to-long v3, v3

    cmp-long v3, p0, v3

    if-gtz v3, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    goto :goto_1
.end method

.method public static a(JLjava/util/Vector;Lcom/elgato/eyetv/portablelib/swig/d;)Lcom/elgato/eyetv/portablelib/swig/d;
    .locals 7

    const/4 v2, 0x0

    if-eqz p3, :cond_1

    if-eqz p2, :cond_1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {p2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/portablelib/swig/d;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/d;->d()D

    move-result-wide v3

    invoke-virtual {p3}, Lcom/elgato/eyetv/portablelib/swig/d;->e()D

    move-result-wide v5

    cmpl-double v3, v3, v5

    if-ltz v3, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move-object v0, v2

    goto :goto_1
.end method

.method public static a(D)Ljava/lang/String;
    .locals 6

    double-to-long v0, p0

    sget-object v2, Lcom/elgato/eyetv/d/d;->a:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/d;->e()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/d;->a(D)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/swig/d;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/d;->d()D

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/elgato/eyetv/d/d;->a(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public static b(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-static {p0, v1}, Lcom/elgato/eyetv/d/d;->a(Lcom/elgato/eyetv/portablelib/swig/d;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/swig/d;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, " "

    goto :goto_0
.end method
