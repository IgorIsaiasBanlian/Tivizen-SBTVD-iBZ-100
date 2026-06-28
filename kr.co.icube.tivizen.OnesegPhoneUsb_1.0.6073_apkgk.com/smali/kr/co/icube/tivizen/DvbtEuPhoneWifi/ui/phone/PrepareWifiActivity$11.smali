.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$11;
.super Ljava/lang/Object;
.source "PrepareWifiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->displayDeviceConnectFailDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$11;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    .line 1200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1203
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$11;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$21(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 1204
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$11;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$13(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 1205
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$11;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->finish()V

    .line 1206
    return-void
.end method
