.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$2;
.super Landroid/os/Handler;
.source "PrepareWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    .line 509
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 512
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)V

    .line 514
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 515
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)V

    .line 516
    :cond_0
    return-void
.end method
