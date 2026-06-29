.class public Lcom/elgato/eyetv/portablelib/PLGenericDevice;
.super Lcom/elgato/eyetv/portablelib/swig/e;

# interfaces
.implements Lcom/elgato/eyetv/portablelib/PLGenericDeviceCallbackInterface;


# instance fields
.field protected a:Lcom/elgato/eyetv/portablelib/d;

.field protected b:Ljava/lang/Object;

.field protected c:Lcom/elgato/eyetv/portablelib/c;

.field protected d:Ljava/lang/Object;

.field protected e:Lcom/elgato/eyetv/portablelib/e;

.field protected f:Ljava/lang/Object;

.field private h:Lcom/elgato/eyetv/portablelib/swig/i;


# direct methods
.method protected constructor <init>(J)V
    .locals 4

    const/4 v3, 0x1

    invoke-direct {p0, p1, p2, v3}, Lcom/elgato/eyetv/portablelib/swig/e;-><init>(JZ)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->b:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->f:Ljava/lang/Object;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->createPlayerInt()I

    move-result v1

    int-to-long v1, v1

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/portablelib/swig/i;-><init>(JZ)V

    iput-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->h:Lcom/elgato/eyetv/portablelib/swig/i;

    return-void
.end method

.method private static native _getChannelsOfFavorite(JLjava/lang/String;)Lcom/elgato/eyetv/portablelib/ChannelList;
.end method

.method private static native _requestFavoriteList(J)[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;
.end method


# virtual methods
.method public OnAutoscanError(I)V
    .locals 5

    const-string v0, "PLGenericDevice"

    const-string v1, "Autoscan error %d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    invoke-interface {v0, p1}, Lcom/elgato/eyetv/portablelib/c;->a(I)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public OnAutoscanFinished([J)V
    .locals 5

    const-string v0, "PLGenericDevice"

    const-string v1, "Autoscan finished"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    array-length v0, p1

    new-array v1, v0, [Lcom/elgato/eyetv/portablelib/a;

    const/4 v0, 0x0

    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_0

    new-instance v2, Lcom/elgato/eyetv/portablelib/a;

    aget-wide v3, p1, v0

    invoke-direct {v2, v3, v4}, Lcom/elgato/eyetv/portablelib/a;-><init>(J)V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    invoke-interface {v0, v1}, Lcom/elgato/eyetv/portablelib/c;->a([Lcom/elgato/eyetv/portablelib/a;)V

    :cond_1
    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public OnAutoscanProgress(II)V
    .locals 5

    const-string v0, "PLGenericDevice"

    const-string v1, "Autoscan progress %d/%d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    invoke-interface {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/c;->a(II)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public OnAutoscanStarted()V
    .locals 2

    const-string v0, "PLGenericDevice"

    const-string v1, "Autoscan started"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    invoke-interface {v0}, Lcom/elgato/eyetv/portablelib/c;->a()V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public OnChannelProgress(II)V
    .locals 5

    const-string v0, "PLGenericDevice"

    const-string v1, "Channel progress %d/%d"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->a:Lcom/elgato/eyetv/portablelib/d;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->a:Lcom/elgato/eyetv/portablelib/d;

    invoke-interface {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/d;->a(II)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public OnPropertyChanged(IJ)V
    .locals 6

    const/4 v3, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v0, 0x4

    new-array v0, v0, [C

    shr-int/lit8 v1, p1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    aput-char v1, v0, v4

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    aput-char v1, v0, v5

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    aput-char v1, v0, v3

    const/4 v1, 0x3

    shr-int/lit8 v2, p1, 0x0

    and-int/lit16 v2, v2, 0xff

    int-to-char v2, v2

    aput-char v2, v0, v1

    invoke-static {v0}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v0

    const-string v1, "PLGenericDevice"

    const-string v2, "OnPropertyChanged -> %s (%d)"

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->e:Lcom/elgato/eyetv/portablelib/e;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->e:Lcom/elgato/eyetv/portablelib/e;

    invoke-interface {v0, p1, p2, p3}, Lcom/elgato/eyetv/portablelib/e;->a(IJ)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public ShouldAbortAutoscan()Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    invoke-interface {v0}, Lcom/elgato/eyetv/portablelib/c;->b()Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method protected finalize()V
    .locals 2

    const-string v0, "PLGenericDevice"

    const-string v1, "Garbage collector destroyed GenericDevice"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getBatteryLevelStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v5, 0x1

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->ah:I

    invoke-virtual {p0, v0, v5}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyScalarValue(IZ)I

    move-result v0

    sget v1, Lcom/elgato/eyetv/portablelib/swig/m;->ag:I

    invoke-virtual {p0, v1, v5}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyScalarValue(IZ)I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    const-string v2, "%d%%%s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v4

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    aput-object v0, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public getFavoritesList()[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;
    .locals 2

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getCPtr(Lcom/elgato/eyetv/portablelib/swig/e;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->_requestFavoriteList(J)[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    move-result-object v0

    return-object v0
.end method

.method public getFirmwareVersion()Ljava/lang/String;
    .locals 7

    const/4 v6, 0x1

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->F:I

    invoke-virtual {p0, v0, v6}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyScalarValue(IZ)I

    move-result v0

    shr-int/lit8 v1, v0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, v0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 v0, v0, 0xff

    const-string v3, "%d.%d.%d"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v6

    const/4 v1, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v1

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPlayer()Lcom/elgato/eyetv/portablelib/swig/i;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->h:Lcom/elgato/eyetv/portablelib/swig/i;

    return-object v0
.end method

.method public getPropertyScalarValue(IZ)I
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyValue(IZ)Lcom/elgato/eyetv/portablelib/swig/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/j;->b()I

    move-result v0

    return v0
.end method

.method public getPropertyStringValue(IZ)Ljava/lang/String;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyValue(IZ)Lcom/elgato/eyetv/portablelib/swig/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/j;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSerialNumber()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->I:I

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyStringValue(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTunerTypes()Ljava/lang/String;
    .locals 4

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->K:I

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyScalarValue(IZ)I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->m:I

    and-int/2addr v2, v0

    if-lez v2, :cond_0

    const-string v2, "DVB-T"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->n:I

    and-int/2addr v2, v0

    if-lez v2, :cond_1

    const-string v2, "DVB-S"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->o:I

    and-int/2addr v2, v0

    if-lez v2, :cond_2

    const-string v2, "DVB-C"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->r:I

    and-int/2addr v2, v0

    if-lez v2, :cond_3

    const-string v2, "ATSC"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->s:I

    and-int/2addr v2, v0

    if-lez v2, :cond_4

    const-string v2, "ISDB-T"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->t:I

    and-int/2addr v2, v0

    if-lez v2, :cond_5

    const-string v2, "JSON"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->u:I

    and-int/2addr v2, v0

    if-lez v2, :cond_6

    const-string v2, "CMMB"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->v:I

    and-int/2addr v0, v2

    if-lez v0, :cond_7

    const-string v0, "VCN"

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    const/4 v0, 0x0

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v1, v0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v1, :cond_8

    :goto_1
    move-object v1, v0

    goto :goto_0

    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_9
    if-nez v1, :cond_a

    const-string v1, ""

    :cond_a
    return-object v1
.end method

.method public release()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->h:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->k()I

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->h:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->i()I

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->h:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->g()I

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->h:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->f()I

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->disconnect()Z

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->terminate()Z

    invoke-virtual {p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->removeJavaDelegate()V

    return-void
.end method

.method public setAutoscanListener(Lcom/elgato/eyetv/portablelib/c;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->c:Lcom/elgato/eyetv/portablelib/c;

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setChannelListener(Lcom/elgato/eyetv/portablelib/d;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->a:Lcom/elgato/eyetv/portablelib/d;

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setPropertyChangedListener(Lcom/elgato/eyetv/portablelib/e;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->e:Lcom/elgato/eyetv/portablelib/e;

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public updateChannelListOfFavorite(Lcom/elgato/eyetv/portablelib/FavoriteListEntry;)V
    .locals 3

    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getCPtr(Lcom/elgato/eyetv/portablelib/swig/e;)J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->_getChannelsOfFavorite(JLjava/lang/String;)Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->a(Lcom/elgato/eyetv/portablelib/ChannelList;)V

    :cond_0
    return-void
.end method
