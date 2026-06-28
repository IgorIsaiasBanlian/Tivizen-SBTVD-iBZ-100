.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;

    .line 63
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 66
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 71
    .local v0, "action":Ljava/lang/String;
    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 72
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->processScanResultActionBroadcast()V

    .line 77
    :cond_0
    :goto_0
    return-void

    .line 73
    :cond_1
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 74
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;

    invoke-virtual {v1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/WifiProxy;->processNetworkStateChangedActionBroadcast(Landroid/content/Intent;)V

    goto :goto_0
.end method
