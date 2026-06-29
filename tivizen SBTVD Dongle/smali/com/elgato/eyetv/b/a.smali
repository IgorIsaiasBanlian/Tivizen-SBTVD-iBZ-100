.class public Lcom/elgato/eyetv/b/a;
.super Ljava/lang/Object;

# interfaces
.implements La/a/i;


# static fields
.field private static c:Lcom/elgato/eyetv/b/f;


# instance fields
.field private a:Landroid/content/Context;

.field private b:La/a/a;

.field private d:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/elgato/eyetv/b/f;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/b/a;->d:Z

    iput-object p1, p0, Lcom/elgato/eyetv/b/a;->a:Landroid/content/Context;

    sput-object p2, Lcom/elgato/eyetv/b/a;->c:Lcom/elgato/eyetv/b/f;

    return-void
.end method

.method private d()Z
    .locals 7

    const-wide/16 v2, 0x0

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/elgato/eyetv/b/a;->c:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/f;->d()Landroid/net/DhcpInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, v0, Landroid/net/DhcpInfo;->ipAddress:I

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/net/DhcpInfo;->serverAddress:I

    if-eqz v1, :cond_0

    iget v1, v0, Landroid/net/DhcpInfo;->ipAddress:I

    int-to-long v4, v1

    iget v0, v0, Landroid/net/DhcpInfo;->netmask:I

    int-to-long v0, v0

    :goto_0
    cmp-long v6, v4, v2

    if-eqz v6, :cond_1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1

    const-wide/32 v2, 0x10a8c0

    and-long/2addr v2, v0

    and-long/2addr v0, v4

    cmp-long v0, v2, v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->a:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    int-to-long v4, v0

    const-wide/32 v0, 0xffffff

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    move-wide v0, v2

    move-wide v4, v2

    goto :goto_0
.end method


# virtual methods
.method a(La/a/g;)Lcom/elgato/eyetv/a/a;
    .locals 7

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/b/a;->b(La/a/g;)I

    move-result v1

    if-eqz v1, :cond_0

    new-instance v0, Lcom/elgato/eyetv/a/a;

    invoke-virtual {p1}, La/a/g;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, La/a/g;->f()[Ljava/net/InetAddress;

    move-result-object v3

    invoke-static {v3}, Lcom/elgato/eyetv/d/i;->a([Ljava/net/InetAddress;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, La/a/g;->i()I

    move-result v4

    const-string v5, ""

    const-string v6, ""

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public a(La/a/f;)V
    .locals 0

    return-void
.end method

.method public a()Z
    .locals 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    if-nez v2, :cond_1

    sget-object v2, Lcom/elgato/eyetv/b/a;->c:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v2}, Lcom/elgato/eyetv/b/f;->b()Z

    move-result v2

    if-eqz v2, :cond_1

    :try_start_0
    sget-object v2, Lcom/elgato/eyetv/b/a;->c:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v2}, Lcom/elgato/eyetv/b/f;->c()Ljava/net/InetAddress;

    move-result-object v2

    invoke-static {v2}, La/a/a;->a(Ljava/net/InetAddress;)La/a/a;

    move-result-object v2

    iput-object v2, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    if-eqz v2, :cond_1

    invoke-direct {p0}, Lcom/elgato/eyetv/b/a;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lcom/elgato/eyetv/b/a;->d:Z

    :goto_1
    move v0, v1

    :cond_1
    return v0

    :catch_0
    move-exception v2

    invoke-direct {p0}, Lcom/elgato/eyetv/b/a;->d()Z

    move-result v2

    if-eqz v2, :cond_0

    iput-boolean v1, p0, Lcom/elgato/eyetv/b/a;->d:Z

    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    const-string v2, "_tcp.local."

    invoke-virtual {v0, v2, p0}, La/a/a;->a(Ljava/lang/String;La/a/i;)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    const-string v2, "_tivizen._tcp.local."

    invoke-virtual {v0, v2, p0}, La/a/a;->a(Ljava/lang/String;La/a/i;)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    const-string v2, "_http._tcp.local."

    invoke-virtual {v0, v2, p0}, La/a/a;->a(Ljava/lang/String;La/a/i;)V

    goto :goto_1
.end method

.method protected b(La/a/g;)I
    .locals 4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, La/a/g;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ""

    invoke-virtual {p1}, La/a/g;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, La/a/g;->m()Ljava/util/Enumeration;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_0
    if-nez v0, :cond_6

    const-string v0, ""

    move-object v2, v0

    :goto_0
    if-nez v1, :cond_5

    const-string v0, ""

    :goto_1
    invoke-virtual {p1}, La/a/g;->q()Ljava/lang/String;

    move-result-object v1

    const-string v3, "tivizen"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    :goto_2
    return v0

    :cond_1
    const-string v1, "tomaversion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "netstreamversion"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const/4 v0, 0x3

    goto :goto_2

    :cond_3
    const-string v1, "EyeTV"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "path"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    goto :goto_2

    :cond_5
    move-object v0, v1

    goto :goto_1

    :cond_6
    move-object v2, v0

    goto :goto_0
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    const-string v1, "_tcp.local."

    invoke-virtual {v0, v1, p0}, La/a/a;->b(Ljava/lang/String;La/a/i;)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    const-string v1, "_tivizen._tcp.local."

    invoke-virtual {v0, v1, p0}, La/a/a;->b(Ljava/lang/String;La/a/i;)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    const-string v1, "_http._tcp.local."

    invoke-virtual {v0, v1, p0}, La/a/a;->b(Ljava/lang/String;La/a/i;)V

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    invoke-virtual {v0}, La/a/a;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/b/a;->b:La/a/a;

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/b/a;->d:Z

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public b(La/a/f;)V
    .locals 0

    return-void
.end method

.method public c(La/a/f;)V
    .locals 2

    invoke-virtual {p1}, La/a/f;->d()La/a/g;

    move-result-object v0

    invoke-virtual {p1}, La/a/f;->d()La/a/g;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/b/a;->c(La/a/g;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/b/a;->a(La/a/g;)Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    :cond_0
    return-void
.end method

.method public c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/b/a;->d:Z

    return v0
.end method

.method protected c(La/a/g;)Z
    .locals 4

    const/4 v3, 0x3

    const/4 v0, 0x1

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/b/a;->b(La/a/g;)I

    move-result v1

    invoke-static {}, Lcom/elgato/eyetv/a;->g()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    const-string v0, "BonjourManager"

    const-string v1, "app type not set for discovery"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0

    :pswitch_0
    if-eq v3, v1, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :pswitch_1
    const/4 v2, 0x2

    if-ne v2, v1, :cond_0

    goto :goto_0

    :pswitch_2
    if-ne v3, v1, :cond_0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
