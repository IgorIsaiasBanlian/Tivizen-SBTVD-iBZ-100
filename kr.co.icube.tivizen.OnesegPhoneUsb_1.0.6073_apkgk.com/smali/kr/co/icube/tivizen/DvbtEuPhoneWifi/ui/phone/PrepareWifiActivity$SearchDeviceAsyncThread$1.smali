.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread$1;
.super Ljava/lang/Object;
.source "PrepareWifiActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread$1;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;

    .line 1351
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;

    check-cast p2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;

    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread$1;->compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;)I

    move-result v0

    return v0
.end method

.method public compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;)I
    .locals 2
    .param p1, "lhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;
    .param p2, "rhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;

    .prologue
    .line 1354
    iget-object v0, p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 1355
    const/4 v0, 0x0

    return v0
.end method
