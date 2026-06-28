.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;
.super Lkr/co/icube/baristar/ui/BNActivity;
.source "LaunchWifiActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 14
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 18
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 20
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setSystemDisplayScreenSize(Landroid/app/Activity;)V

    .line 24
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;->setRequestedOrientation(I)V

    .line 25
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 29
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNActivity;->onDestroy()V

    .line 30
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 34
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNActivity;->onPause()V

    .line 35
    return-void
.end method

.method protected onResume()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 39
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNActivity;->onResume()V

    .line 43
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;->startActivity(Landroid/content/Intent;)V

    .line 45
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchWifiActivity;->finish()V

    .line 46
    return-void
.end method
