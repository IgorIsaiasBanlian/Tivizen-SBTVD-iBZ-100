.class public Lcom/elgato/eyetv/portablelib/b;
.super Lcom/elgato/eyetv/portablelib/PLGenericDevice;


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getRealTransponderPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "T_%d"

    const/16 v2, 0xfa

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->a(Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;-><init>(J)V

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/b;->getCPtr(Lcom/elgato/eyetv/portablelib/swig/e;)J

    move-result-wide v0

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->a(JLjava/lang/Object;)V

    return-void
.end method

.method public static TransponderFilesPresent()Z
    .locals 4

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getTransponderPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/portablelib/b;->TransponderFilesPresentAtLocation(Ljava/lang/String;)Z

    move-result v0

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v1

    if-eqz v1, :cond_0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getAlternativeTransponderPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/portablelib/b;->TransponderFilesPresentAtLocation(Ljava/lang/String;)Z

    move-result v0

    :cond_0
    const/4 v1, 0x1

    if-ne v1, v0, :cond_1

    const-string v1, "PLFileDevice"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "found transponder files. Enable FileDevice. Location: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getRealTransponderPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method public static TransponderFilesPresentAtLocation(Ljava/lang/String;)Z
    .locals 6

    const/4 v1, 0x0

    const-string v0, "T_%d"

    const-string v2, "%d"

    const-string v3, "*"

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    move v0, v1

    :goto_0
    array-length v4, v3

    if-ge v0, v4, :cond_1

    new-instance v4, Ljava/util/Scanner;

    aget-object v5, v3, v0

    invoke-direct {v4, v5}, Ljava/util/Scanner;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    invoke-virtual {v4}, Ljava/util/Scanner;->hasNextInt()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/util/Scanner;->nextInt()I

    move-result v4

    const v5, 0xf4240

    if-le v4, v5, :cond_0

    const/4 v1, 0x1

    :goto_1
    return v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "PLFileDevice"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "transponder files not found in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method protected static getAlternativeTransponderPath()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/elgato/eyetv/d/l;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Transponder"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLFileDevice"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "transponder files expected to be in alternative location: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method protected static getRealTransponderPath()Ljava/lang/String;
    .locals 2

    const/4 v1, 0x1

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getTransponderPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/portablelib/b;->TransponderFilesPresentAtLocation(Ljava/lang/String;)Z

    move-result v0

    if-ne v1, v0, :cond_0

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getTransponderPath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getAlternativeTransponderPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/portablelib/b;->TransponderFilesPresentAtLocation(Ljava/lang/String;)Z

    move-result v0

    if-ne v1, v0, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getAlternativeTransponderPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->getTransponderPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method protected static getTransponderPath()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/elgato/eyetv/a;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Transponder"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLFileDevice"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "transponder files expected to be in: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getFirmwareVersion()Ljava/lang/String;
    .locals 1

    const-string v0, "1.0.1"

    return-object v0
.end method

.method public getSerialNumber()Ljava/lang/String;
    .locals 1

    const-string v0, "---"

    return-object v0
.end method
