.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;
.super Ljava/lang/Object;
.source "DeviceSelectActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->openDialog(ILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

.field private final synthetic val$arg:Ljava/lang/Object;

.field private final synthetic val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;Ljava/lang/Object;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;->val$arg:Ljava/lang/Object;

    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 537
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 555
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    .line 551
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 6
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    .line 541
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;->val$arg:Ljava/lang/Object;

    check-cast v1, Landroid/net/wifi/ScanResult;

    .line 542
    .local v1, "sr":Landroid/net/wifi/ScanResult;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v2

    .line 544
    .local v2, "wifiUtil":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;

    move-result-object v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    iget-object v5, v1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->convertToSecureType(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    move-result-object v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->convertToEncType(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    move-result-object v4

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->validatePassword(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    move-result-object v0

    .line 545
    .local v0, "error":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v4

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->OK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    if-ne v0, v3, :cond_0

    const/4 v3, 0x1

    :goto_0
    invoke-virtual {v4, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 546
    return-void

    .line 545
    :cond_0
    const/4 v3, 0x0

    goto :goto_0
.end method
