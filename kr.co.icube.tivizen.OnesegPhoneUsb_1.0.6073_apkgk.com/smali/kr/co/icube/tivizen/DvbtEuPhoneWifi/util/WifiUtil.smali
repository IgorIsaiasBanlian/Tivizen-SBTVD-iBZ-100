.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;
.super Ljava/lang/Object;
.source "WifiUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
    }
.end annotation


# static fields
.field private static final instance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 10
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;-><init>()V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->instance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method public static getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;
    .locals 1

    .prologue
    .line 16
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->instance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    return-object v0
.end method


# virtual methods
.method public convertToSecureType(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
    .locals 4
    .param p1, "capability"    # Ljava/lang/String;

    .prologue
    .line 36
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    .line 38
    .local v1, "s":Ljava/lang/String;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    move-result-object v2

    .line 39
    .local v2, "types":[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
    array-length v3, v2

    add-int/lit8 v0, v3, -0x1

    .local v0, "i":I
    :goto_0
    if-gtz v0, :cond_0

    .line 45
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    :goto_1
    return-object v3

    .line 40
    :cond_0
    aget-object v3, v2, v0

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->getKeyword()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 41
    aget-object v3, v2, v0

    goto :goto_1

    .line 39
    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public findNetworkId(Landroid/net/wifi/WifiManager;Ljava/lang/String;)I
    .locals 2
    .param p1, "wifi"    # Landroid/net/wifi/WifiManager;
    .param p2, "ssid"    # Ljava/lang/String;

    .prologue
    .line 65
    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->findWifiConfiguration(Landroid/net/wifi/WifiManager;Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 66
    .local v0, "config":Landroid/net/wifi/WifiConfiguration;
    if-eqz v0, :cond_0

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public findWifiConfiguration(Landroid/net/wifi/WifiManager;Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .locals 5
    .param p1, "wifi"    # Landroid/net/wifi/WifiManager;
    .param p2, "ssid"    # Ljava/lang/String;

    .prologue
    .line 53
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    .line 55
    .local v1, "configs":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/WifiConfiguration;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 60
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 55
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiConfiguration;

    .line 56
    .local v0, "config":Landroid/net/wifi/WifiConfiguration;
    iget-object v3, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->removeQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->removeQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0
.end method

.method public isEnterprise(Ljava/lang/String;)Z
    .locals 1
    .param p1, "capability"    # Ljava/lang/String;

    .prologue
    .line 70
    const-string v0, "-EAP-"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public isSecure(Ljava/lang/String;)Z
    .locals 2
    .param p1, "capability"    # Ljava/lang/String;

    .prologue
    .line 49
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->convertToSecureType(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    move-result-object v0

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
