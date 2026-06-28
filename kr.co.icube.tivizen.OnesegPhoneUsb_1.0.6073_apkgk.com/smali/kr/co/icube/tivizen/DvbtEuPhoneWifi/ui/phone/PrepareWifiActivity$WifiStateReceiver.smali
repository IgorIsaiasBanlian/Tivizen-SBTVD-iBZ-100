.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PrepareWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WifiStateReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)V
    .locals 0

    .prologue
    .line 1527
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public getFilter()Landroid/content/IntentFilter;
    .locals 2

    .prologue
    .line 1530
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1531
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1532
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1534
    return-object v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 1540
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1541
    .local v0, "a":Ljava/lang/String;
    const-string v8, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 1543
    const-string v8, "DEBUG"

    const-string v9, "{SUPPLICANT_STATE_CHANGED_ACTION/state:%s}"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    iget-object v12, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1545
    const-string v8, "newState"

    invoke-virtual {p2, v8}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/SupplicantState;

    .line 1546
    .local v6, "state":Landroid/net/wifi/SupplicantState;
    const-string v8, "supplicantError"

    const/4 v9, -0x1

    invoke-virtual {p2, v8, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 1547
    .local v2, "error":I
    const-string v8, "DEBUG"

    const-string v9, "state:%s, error:%d"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v6, v10, v11

    const/4 v11, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1549
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    move-result-object v8

    sget-object v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;->WaitConnectSSID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    if-eq v8, v9, :cond_1

    .line 1550
    const-string v8, "DEBUG"

    const-string v9, "ignore [SUPPLICANT_STATE_CHANGED_ACTION]"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1607
    .end local v2    # "error":I
    .end local v6    # "state":Landroid/net/wifi/SupplicantState;
    :cond_0
    :goto_0
    return-void

    .line 1570
    .restart local v2    # "error":I
    .restart local v6    # "state":Landroid/net/wifi/SupplicantState;
    :cond_1
    const/4 v8, 0x1

    if-ne v2, v8, :cond_0

    .line 1571
    const-string v8, "DEBUG"

    const-string v9, "paired ssid: %s need to be removed from the list"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    iget-object v12, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1572
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 1573
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    const-string v9, "wifi"

    invoke-virtual {v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiManager;

    .line 1574
    .local v7, "wifi":Landroid/net/wifi/WifiManager;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v8

    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->findWifiConfiguration(Landroid/net/wifi/WifiManager;Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 1575
    .local v1, "config":Landroid/net/wifi/WifiConfiguration;
    if-eqz v1, :cond_2

    .line 1576
    iget v8, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v7, v8}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    .line 1580
    .end local v1    # "config":Landroid/net/wifi/WifiConfiguration;
    .end local v7    # "wifi":Landroid/net/wifi/WifiManager;
    :cond_2
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)V

    .line 1581
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    sget-object v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;->WaitScanSSID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    invoke-static {v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;)V

    goto :goto_0

    .line 1583
    .end local v2    # "error":I
    .end local v6    # "state":Landroid/net/wifi/SupplicantState;
    :cond_3
    const-string v8, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1585
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    move-result-object v8

    sget-object v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;->WaitConnectSSID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    if-eq v8, v9, :cond_4

    .line 1586
    const-string v8, "DEBUG"

    const-string v9, "ignore [NETWORK_STATE_CHANGED_ACTION]"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1591
    :cond_4
    const-string v8, "networkInfo"

    invoke-virtual {p2, v8}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v4

    check-cast v4, Landroid/net/NetworkInfo;

    .line 1592
    .local v4, "ni":Landroid/net/NetworkInfo;
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Landroid/net/NetworkInfo;->getType()I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_0

    invoke-virtual {v4}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1593
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    const-string v9, "wifi"

    invoke-virtual {v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/WifiManager;

    .line 1594
    .restart local v7    # "wifi":Landroid/net/wifi/WifiManager;
    invoke-virtual {v7}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    .line 1595
    .local v3, "info":Landroid/net/wifi/WifiInfo;
    const-string v8, "DEBUG"

    const-string v9, "[NETWORK_STATE_CHANGED_ACTION]connection info : [SSID:%s] %s"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x1

    aput-object v3, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1596
    const-string v8, "DEBUG"

    const-string v9, "[NETWORK_STATE_CHANGED_ACTION]paired ssid: %s / found ssid: %s"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    iget-object v12, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x1

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1597
    if-eqz v3, :cond_0

    .line 1598
    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v5

    .line 1599
    .local v5, "ssid":Ljava/lang/String;
    if-eqz v5, :cond_0

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1600
    const-string v8, "DEBUG"

    const-string v9, "Go next state! Paired!"

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1602
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$WifiStateReceiver;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    sget-object v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;->Paired:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;

    invoke-static {v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$State;)V

    goto/16 :goto_0
.end method
