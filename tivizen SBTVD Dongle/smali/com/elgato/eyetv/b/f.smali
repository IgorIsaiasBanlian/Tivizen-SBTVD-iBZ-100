.class public Lcom/elgato/eyetv/b/f;
.super Ljava/lang/Object;


# instance fields
.field protected a:Landroid/net/wifi/WifiManager;

.field protected b:Landroid/net/wifi/WifiManager$WifiLock;

.field protected c:Landroid/net/wifi/WifiManager$MulticastLock;

.field protected d:Ljava/net/InetAddress;

.field protected e:Landroid/net/DhcpInfo;

.field protected f:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->d:Ljava/net/InetAddress;

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->e:Landroid/net/DhcpInfo;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V

    iput-object v1, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    iput-object v1, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    :cond_1
    iput-object v1, p0, Lcom/elgato/eyetv/b/f;->d:Ljava/net/InetAddress;

    iput-object v1, p0, Lcom/elgato/eyetv/b/f;->e:Landroid/net/DhcpInfo;

    iput-object v1, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->f:Ljava/lang/String;

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .locals 5

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/f;->a()V

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->e:Landroid/net/DhcpInfo;

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/elgato/eyetv/b/f;->f:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    const/4 v1, 0x4

    :try_start_0
    new-array v1, v1, [B

    const/4 v2, 0x0

    and-int/lit16 v3, v0, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    const/4 v2, 0x1

    shr-int/lit8 v3, v0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    const/4 v2, 0x2

    shr-int/lit8 v3, v0, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    const/4 v2, 0x3

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, v1, v2

    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->d:Ljava/net/InetAddress;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    const-string v1, "eyetv_wifi"

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createWifiLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->b:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->a:Landroid/net/wifi/WifiManager;

    const-string v1, "eyetv_multicast"

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0, v4}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->c:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    :cond_1
    return-void

    :catch_0
    move-exception v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method public b()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->d:Ljava/net/InetAddress;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public c()Ljava/net/InetAddress;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->d:Ljava/net/InetAddress;

    return-object v0
.end method

.method public d()Landroid/net/DhcpInfo;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->e:Landroid/net/DhcpInfo;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/f;->f:Ljava/lang/String;

    return-object v0
.end method
