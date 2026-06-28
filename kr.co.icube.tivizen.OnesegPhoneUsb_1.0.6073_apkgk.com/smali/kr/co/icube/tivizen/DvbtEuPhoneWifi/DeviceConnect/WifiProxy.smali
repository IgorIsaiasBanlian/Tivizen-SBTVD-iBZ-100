.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;
.super Ljava/lang/Object;
.source "WifiProxy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$android$net$NetworkInfo$State:[I = null

.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$DeviceConnect$WifiProxy$FILTER_TYPE:[I = null

.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE:[I = null

.field private static final TAG:Ljava/lang/String; = "WifiProxy"


# instance fields
.field private context:Landroid/content/Context;

.field private currentSSID:Ljava/lang/String;

.field private scanSSIDFinished:Z

.field private ssidFilters:[Ljava/lang/String;

.field private ssidList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ssidToConnect:Ljava/lang/String;

.field wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private wifiMgr:Landroid/net/wifi/WifiManager;


# direct methods
.method static synthetic $SWITCH_TABLE$android$net$NetworkInfo$State()[I
    .locals 3

    .prologue
    .line 19
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$android$net$NetworkInfo$State:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Landroid/net/NetworkInfo$State;->values()[Landroid/net/NetworkInfo$State;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    invoke-virtual {v1}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_5

    :goto_1
    :try_start_1
    sget-object v1, Landroid/net/NetworkInfo$State;->CONNECTING:Landroid/net/NetworkInfo$State;

    invoke-virtual {v1}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_4

    :goto_2
    :try_start_2
    sget-object v1, Landroid/net/NetworkInfo$State;->DISCONNECTED:Landroid/net/NetworkInfo$State;

    invoke-virtual {v1}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_3

    :goto_3
    :try_start_3
    sget-object v1, Landroid/net/NetworkInfo$State;->DISCONNECTING:Landroid/net/NetworkInfo$State;

    invoke-virtual {v1}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_2

    :goto_4
    :try_start_4
    sget-object v1, Landroid/net/NetworkInfo$State;->SUSPENDED:Landroid/net/NetworkInfo$State;

    invoke-virtual {v1}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_1

    :goto_5
    :try_start_5
    sget-object v1, Landroid/net/NetworkInfo$State;->UNKNOWN:Landroid/net/NetworkInfo$State;

    invoke-virtual {v1}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_0

    :goto_6
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$android$net$NetworkInfo$State:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_6

    :catch_1
    move-exception v1

    goto :goto_5

    :catch_2
    move-exception v1

    goto :goto_4

    :catch_3
    move-exception v1

    goto :goto_3

    :catch_4
    move-exception v1

    goto :goto_2

    :catch_5
    move-exception v1

    goto :goto_1
.end method

.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$DeviceConnect$WifiProxy$FILTER_TYPE()[I
    .locals 3

    .prologue
    .line 19
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$DeviceConnect$WifiProxy$FILTER_TYPE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->BASIC:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_1

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_0

    :goto_2
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$DeviceConnect$WifiProxy$FILTER_TYPE:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_1
.end method

.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE()[I
    .locals 3

    .prologue
    .line 19
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->EAP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->PSK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "ssidFilters"    # [Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidList:Ljava/util/List;

    .line 39
    const-string v4, ""

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidToConnect:Ljava/lang/String;

    .line 40
    const-string v4, ""

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->currentSSID:Ljava/lang/String;

    .line 63
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$1;

    invoke-direct {v4, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;)V

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 177
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->context:Landroid/content/Context;

    .line 179
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    .line 182
    array-length v4, p2

    new-array v4, v4, [Ljava/lang/String;

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidFilters:[Ljava/lang/String;

    .line 183
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v4, p2

    if-lt v1, v4, :cond_0

    .line 187
    const-string v4, "wifi"

    invoke-virtual {p1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiManager;

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    .line 190
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v4}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    .line 191
    .local v3, "wifiInfo":Landroid/net/wifi/WifiInfo;
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v4

    invoke-static {v4}, Landroid/net/wifi/WifiInfo;->getDetailedStateOf(Landroid/net/wifi/SupplicantState;)Landroid/net/NetworkInfo$DetailedState;

    move-result-object v4

    sget-object v5, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne v4, v5, :cond_1

    .line 192
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    .line 193
    .local v2, "ssid":Ljava/lang/String;
    const-string v4, "WifiProxy"

    const-string v5, "SSID = %s"

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v2, v6, v7

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    .end local v2    # "ssid":Ljava/lang/String;
    :goto_1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 200
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v4, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 201
    const-string v4, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 203
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v4, v5, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 204
    return-void

    .line 184
    .end local v0    # "filter":Landroid/content/IntentFilter;
    .end local v3    # "wifiInfo":Landroid/net/wifi/WifiInfo;
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidFilters:[Ljava/lang/String;

    aget-object v5, p2, v1

    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v1

    .line 183
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 196
    .restart local v3    # "wifiInfo":Landroid/net/wifi/WifiInfo;
    :cond_1
    const-string v4, "WifiProxy"

    const-string v5, "SSID: No connection"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1
.end method

.method private getNetworkIdFromScannedAP(Landroid/net/wifi/ScanResult;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 12
    .param p1, "val"    # Landroid/net/wifi/ScanResult;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    const/4 v9, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 300
    const-string v7, "WifiProxy"

    new-array v8, v10, [Ljava/lang/Object;

    invoke-static {v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 302
    const/4 v1, 0x0

    .line 303
    .local v1, "config":Landroid/net/wifi/WifiConfiguration;
    const/4 v0, 0x0

    .line 305
    .local v0, "bAlreadyRegitstered":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v7}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-lt v2, v7, :cond_0

    .line 314
    :goto_1
    const/4 v4, 0x0

    .line 316
    .local v4, "netId":Ljava/lang/Integer;
    if-eqz v0, :cond_2

    .line 319
    iget v7, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 385
    :goto_2
    const-string v7, "WifiProxy"

    new-array v8, v9, [Ljava/lang/Object;

    const-string v9, "%d"

    aput-object v9, v8, v10

    aput-object v4, v8, v11

    invoke-static {v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 386
    return-object v4

    .line 307
    .end local v4    # "netId":Ljava/lang/Integer;
    :cond_0
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v7}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiConfiguration;

    iget-object v7, v7, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 308
    const/4 v0, 0x1

    .line 309
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v7}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "config":Landroid/net/wifi/WifiConfiguration;
    check-cast v1, Landroid/net/wifi/WifiConfiguration;

    .line 310
    .restart local v1    # "config":Landroid/net/wifi/WifiConfiguration;
    goto :goto_1

    .line 305
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 322
    .restart local v4    # "netId":Ljava/lang/Integer;
    :cond_2
    new-instance v1, Landroid/net/wifi/WifiConfiguration;

    .end local v1    # "config":Landroid/net/wifi/WifiConfiguration;
    invoke-direct {v1}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 323
    .restart local v1    # "config":Landroid/net/wifi/WifiConfiguration;
    iget-object v7, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iput-object v7, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 324
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\""

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 325
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v7}, Ljava/util/BitSet;->clear()V

    .line 326
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v7}, Ljava/util/BitSet;->clear()V

    .line 327
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v7}, Ljava/util/BitSet;->clear()V

    .line 328
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v7}, Ljava/util/BitSet;->clear()V

    .line 329
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v7}, Ljava/util/BitSet;->clear()V

    .line 331
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v6

    .line 332
    .local v6, "wifiUtil":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;
    iget-object v7, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->convertToSecureType(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    move-result-object v5

    .line 334
    .local v5, "type":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE()[I

    move-result-object v7

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v8

    aget v7, v7, v8

    packed-switch v7, :pswitch_data_0

    .line 378
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 382
    :goto_3
    :pswitch_0
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v7, v1}, Landroid/net/wifi/WifiManager;->addNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto/16 :goto_2

    .line 337
    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    .line 338
    .local v3, "len":I
    const/16 v7, 0xa

    if-eq v3, v7, :cond_3

    const/16 v7, 0x1a

    if-eq v3, v7, :cond_3

    const/16 v7, 0x3a

    if-ne v3, v7, :cond_4

    :cond_3
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->isHex(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 339
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aput-object p2, v7, v10

    .line 344
    :goto_4
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 345
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    .line 346
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 347
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 348
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    .line 349
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v9}, Ljava/util/BitSet;->set(I)V

    .line 350
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    .line 351
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 352
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    goto :goto_3

    .line 341
    :cond_4
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v10

    goto :goto_4

    .line 357
    .end local v3    # "len":I
    :pswitch_2
    const-string v7, "[0-9A-Fa-f]{64}"

    invoke-virtual {p2, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 358
    iput-object p2, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 363
    :goto_5
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 364
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v7, v10}, Ljava/util/BitSet;->set(I)V

    .line 365
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedProtocols:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    .line 366
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    .line 367
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v7, v9}, Ljava/util/BitSet;->set(I)V

    .line 368
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v11}, Ljava/util/BitSet;->set(I)V

    .line 369
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v9}, Ljava/util/BitSet;->set(I)V

    .line 370
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    invoke-virtual {v7, v9}, Ljava/util/BitSet;->set(I)V

    .line 371
    iget-object v7, v1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v8, 0x3

    invoke-virtual {v7, v8}, Ljava/util/BitSet;->set(I)V

    goto/16 :goto_3

    .line 360
    :cond_5
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_5

    .line 334
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method private removeQuotationMarks(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "val"    # Ljava/lang/String;

    .prologue
    .line 148
    const-string v0, "\""

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public acquireConnectSSID(Landroid/net/wifi/ScanResult;Ljava/lang/String;)Z
    .locals 7
    .param p1, "val"    # Landroid/net/wifi/ScanResult;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 391
    invoke-direct {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->getNetworkIdFromScannedAP(Landroid/net/wifi/ScanResult;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 394
    .local v1, "netId":Ljava/lang/Integer;
    if-nez v1, :cond_0

    .line 407
    :goto_0
    return v2

    .line 397
    :cond_0
    :try_start_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    move-result v4

    if-nez v4, :cond_1

    .line 398
    const-string v3, "WifiProxy"

    const-string v4, "Cannot Connect to Selected Device"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 404
    :catch_0
    move-exception v0

    .line 405
    .local v0, "ex":Ljava/lang/Exception;
    goto :goto_0

    .line 402
    .end local v0    # "ex":Ljava/lang/Exception;
    :cond_1
    iget-object v4, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidToConnect:Ljava/lang/String;

    .line 403
    const-string v4, ""

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->currentSSID:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v3

    .line 407
    goto :goto_0
.end method

.method public getConnectedSSID()Ljava/lang/String;
    .locals 5

    .prologue
    .line 49
    :try_start_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 50
    .local v1, "wifiInfo":Landroid/net/wifi/WifiInfo;
    const-string v2, "WifiProxy"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ConnectionInfo: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v2

    invoke-static {v2}, Landroid/net/wifi/WifiInfo;->getDetailedStateOf(Landroid/net/wifi/SupplicantState;)Landroid/net/NetworkInfo$DetailedState;

    move-result-object v0

    .line 53
    .local v0, "ds":Landroid/net/NetworkInfo$DetailedState;
    sget-object v2, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-eq v0, v2, :cond_0

    sget-object v2, Landroid/net/NetworkInfo$DetailedState;->OBTAINING_IPADDR:Landroid/net/NetworkInfo$DetailedState;

    if-ne v0, v2, :cond_1

    .line 54
    :cond_0
    const-string v2, "WifiProxy"

    const-string v3, "SSID is VALID..."

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 55
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMarks(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 60
    .end local v0    # "ds":Landroid/net/NetworkInfo$DetailedState;
    .end local v1    # "wifiInfo":Landroid/net/wifi/WifiInfo;
    :goto_0
    return-object v2

    .line 57
    .restart local v0    # "ds":Landroid/net/NetworkInfo$DetailedState;
    .restart local v1    # "wifiInfo":Landroid/net/wifi/WifiInfo;
    :cond_1
    const-string v2, "WifiProxy"

    const-string v3, "SSID is INVALID..."

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    .end local v0    # "ds":Landroid/net/NetworkInfo$DetailedState;
    .end local v1    # "wifiInfo":Landroid/net/wifi/WifiInfo;
    :goto_1
    const/4 v2, 0x0

    goto :goto_0

    .line 58
    :catch_0
    move-exception v2

    goto :goto_1
.end method

.method public getCurrentSSID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->currentSSID:Ljava/lang/String;

    return-object v0
.end method

.method public getScanResultOfSSID(Ljava/lang/String;)Landroid/net/wifi/ScanResult;
    .locals 6
    .param p1, "val"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 235
    const-string v3, "WifiProxy"

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 237
    :try_start_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v1

    .line 238
    .local v1, "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    if-nez v1, :cond_0

    move-object v0, v2

    .line 256
    .end local v1    # "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :goto_0
    return-object v0

    .line 244
    .restart local v1    # "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :cond_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    .line 252
    const-string v3, "WifiProxy"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .end local v1    # "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :goto_1
    move-object v0, v2

    .line 256
    goto :goto_0

    .line 244
    .restart local v1    # "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ScanResult;

    .line 245
    .local v0, "result":Landroid/net/wifi/ScanResult;
    iget-object v4, v0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 246
    const-string v3, "WifiProxy"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 253
    .end local v0    # "result":Landroid/net/wifi/ScanResult;
    .end local v1    # "scanResults":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :catch_0
    move-exception v3

    goto :goto_1
.end method

.method public getWifiMacAddress()Ljava/lang/String;
    .locals 2

    .prologue
    .line 411
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    if-nez v1, :cond_0

    .line 412
    const-string v1, "WifiProxyNotInitialized"

    .line 418
    :goto_0
    return-object v1

    .line 414
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 415
    .local v0, "info":Landroid/net/wifi/WifiInfo;
    if-nez v0, :cond_1

    .line 416
    const-string v1, "WifiMgrReturnsNULLInfo"

    goto :goto_0

    .line 418
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public isConnectedSSID(Landroid/net/wifi/ScanResult;)Z
    .locals 9
    .param p1, "val"    # Landroid/net/wifi/ScanResult;

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 260
    const-string v5, "WifiProxy"

    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 262
    :try_start_0
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "connectivity"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 263
    .local v0, "connManager":Landroid/net/ConnectivityManager;
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v2

    .line 265
    .local v2, "info":Landroid/net/NetworkInfo;
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 266
    const-string v5, "WifiProxy"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 273
    .end local v0    # "connManager":Landroid/net/ConnectivityManager;
    .end local v2    # "info":Landroid/net/NetworkInfo;
    :goto_0
    return v3

    .line 269
    :catch_0
    move-exception v1

    .local v1, "ex":Ljava/lang/Exception;
    move v3, v4

    .line 270
    goto :goto_0

    .line 272
    .end local v1    # "ex":Ljava/lang/Exception;
    .restart local v0    # "connManager":Landroid/net/ConnectivityManager;
    .restart local v2    # "info":Landroid/net/NetworkInfo;
    :cond_0
    const-string v5, "WifiProxy"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v3, v4

    invoke-static {v5, v3}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    move v3, v4

    .line 273
    goto :goto_0
.end method

.method public isFilteredSSID(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;Ljava/lang/String;)Z
    .locals 4
    .param p1, "type"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;
    .param p2, "ssid"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    .line 82
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$DeviceConnect$WifiProxy$FILTER_TYPE()[I

    move-result-object v2

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    .line 96
    :cond_0
    const/4 v1, 0x0

    :cond_1
    :pswitch_0
    return v1

    .line 86
    :pswitch_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidFilters:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    .line 87
    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidFilters:[Ljava/lang/String;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 86
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 82
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public isHex(Ljava/lang/String;)Z
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 277
    const-string v0, "[a-fA-F0-9]+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isInterfaceEnabled()Z
    .locals 1

    .prologue
    .line 207
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    return v0
.end method

.method public isScanSSIDFinished()Z
    .locals 1

    .prologue
    .line 32
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    return v0
.end method

.method public processNetworkStateChangedActionBroadcast(Landroid/content/Intent;)V
    .locals 6
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 152
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 153
    .local v0, "extras":Landroid/os/Bundle;
    const-string v3, "networkInfo"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/NetworkInfo;

    .line 155
    .local v1, "netInfo":Landroid/net/NetworkInfo;
    if-nez v1, :cond_1

    .line 174
    :cond_0
    :goto_0
    return-void

    .line 158
    :cond_1
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v2

    .line 159
    .local v2, "state":Landroid/net/NetworkInfo$State;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->$SWITCH_TABLE$android$net$NetworkInfo$State()[I

    move-result-object v3

    invoke-virtual {v2}, Landroid/net/NetworkInfo$State;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_0

    goto :goto_0

    .line 161
    :pswitch_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v3

    sget-object v4, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne v3, v4, :cond_0

    .line 162
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidToConnect:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 163
    const-string v3, "WifiProxy"

    const-string v4, "Wifi Connect Receiver Connected"

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 165
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidToConnect:Ljava/lang/String;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->currentSSID:Ljava/lang/String;

    goto :goto_0

    .line 159
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public processScanResultActionBroadcast()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 112
    const-string v3, "DEBUG"

    const-string v4, "scanSSIDFinished: %s"

    new-array v5, v8, [Ljava/lang/Object;

    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v5, v9

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 114
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    if-eqz v3, :cond_0

    .line 144
    :goto_0
    return-void

    .line 117
    :cond_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    const-string v3, "WIFITEST"

    const-string v4, "== WIFI LIST =="

    new-array v5, v9, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 123
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_2

    .line 140
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 141
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 143
    iput-boolean v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    goto :goto_0

    .line 123
    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    .line 125
    .local v2, "ret":Landroid/net/wifi/ScanResult;
    const-string v4, "WIFITEST"

    const-string v5, "{%s %s}"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    aput-object v7, v6, v9

    iget-object v7, v2, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    aput-object v7, v6, v8

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    iget-object v4, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-direct {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->removeQuotationMarks(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 128
    .local v1, "newSSID":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 129
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;->BASIC:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;

    .line 128
    invoke-virtual {p0, v4, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->isFilteredSSID(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$FILTER_TYPE;Ljava/lang/String;)Z

    move-result v4

    .line 130
    if-eqz v4, :cond_3

    .line 131
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->ssidList:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 133
    :cond_3
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "tivizen"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 134
    sput-boolean v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFoundOthers:Z

    goto :goto_1
.end method

.method public quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 281
    const-string v0, "\"%s\""

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public removeQuotationMark(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "org"    # Ljava/lang/String;

    .prologue
    .line 422
    if-eqz p1, :cond_0

    .line 423
    const-string v0, "\""

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 425
    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public setInterfaceEnabled(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 211
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 212
    return-void
.end method

.method public startSSIDScan()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v2, 0x0

    .line 215
    sput-boolean v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFoundOthers:Z

    .line 216
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    .line 218
    :try_start_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiMgr:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->startScan()Z

    move-result v1

    .line 219
    .local v1, "ret":Z
    const-string v2, "DEBU"

    const-string v3, "wifiManager.startScan()/ret:%s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 220
    if-nez v1, :cond_0

    .line 221
    const/4 v2, 0x1

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 227
    .end local v1    # "ret":Z
    :cond_0
    :goto_0
    return-void

    .line 224
    :catch_0
    move-exception v0

    .line 225
    .local v0, "ignore":Ljava/lang/Exception;
    iput-boolean v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->scanSSIDFinished:Z

    goto :goto_0
.end method

.method public unquote(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    const/16 v3, 0x22

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 284
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v1, :cond_0

    .line 285
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_0

    .line 286
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 290
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v1, :cond_1

    .line 291
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v3, :cond_1

    .line 292
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 296
    :cond_1
    return-object p1
.end method

.method public unregisterReceiver()V
    .locals 2

    .prologue
    .line 230
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 231
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->wifiBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 232
    :cond_0
    return-void
.end method
