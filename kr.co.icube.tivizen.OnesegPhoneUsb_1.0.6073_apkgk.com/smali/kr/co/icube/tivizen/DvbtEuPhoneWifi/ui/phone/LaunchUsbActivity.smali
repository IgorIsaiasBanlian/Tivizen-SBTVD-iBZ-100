.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;
.super Landroid/app/Activity;
.source "LaunchUsbActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 13
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 20
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->TAG:Ljava/lang/String;

    new-array v3, v5, [Ljava/lang/Object;

    aput-object p1, v3, v6

    invoke-static {v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 22
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setSystemDisplayScreenSize(Landroid/app/Activity;)V

    .line 26
    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->setRequestedOrientation(I)V

    .line 28
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->finish()V

    .line 29
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->getCurrentTopActivity()Landroid/app/Activity;

    move-result-object v0

    .line 30
    .local v0, "topActivity":Landroid/app/Activity;
    const/4 v1, 0x0

    .line 32
    .local v1, "topActivityClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-eqz v0, :cond_0

    .line 33
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->getCurrentTopActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 34
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "LauncherActivity detect first topActivityClass is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->isNormallyActivityFinished()Z

    move-result v2

    if-eqz v2, :cond_1

    if-nez v1, :cond_2

    .line 39
    :cond_1
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->TAG:Ljava/lang/String;

    const-string v3, "LauncherActivity detect first launching. goto SplashActivity"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->startActivity(Landroid/content/Intent;)V

    .line 47
    :goto_0
    return-void

    .line 45
    :cond_2
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/LaunchUsbActivity;->TAG:Ljava/lang/String;

    const-string v3, "LauncherActivity detect not a first launching. goto last activity was displayed. %s"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method
