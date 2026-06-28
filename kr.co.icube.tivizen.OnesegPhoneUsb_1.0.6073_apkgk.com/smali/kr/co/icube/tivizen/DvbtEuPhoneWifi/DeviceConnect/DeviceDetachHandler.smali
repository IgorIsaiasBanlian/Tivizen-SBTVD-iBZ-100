.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;
.super Ljava/lang/Object;
.source "DeviceDetachHandler.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private handler_Disconnection:Landroid/os/Handler;

.field private themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 17
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V
    .locals 1
    .param p1, "appDelegate"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->handler_Disconnection:Landroid/os/Handler;

    .line 24
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 25
    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .locals 1

    .prologue
    .line 17
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)V
    .locals 0

    .prologue
    .line 52
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->showDeviceDetachedDlg()V

    return-void
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method private showDeviceDetachedDlg()V
    .locals 9

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 55
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->getSize()I

    move-result v2

    .line 57
    .local v2, "size":I
    if-eqz v2, :cond_0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->isNowUpgradeing()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-boolean v3, v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isShownHomeNetworkDialog:Z

    if-eqz v3, :cond_1

    .line 120
    :cond_0
    :goto_0
    return-void

    .line 61
    :cond_1
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->TAG:Ljava/lang/String;

    const-string v4, "Number of Activities to finish %d"

    new-array v5, v8, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 63
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->getCurrentTopActivity()Landroid/app/Activity;

    move-result-object v0

    .line 65
    .local v0, "currentTopActivity":Landroid/app/Activity;
    if-eqz v0, :cond_0

    .line 68
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsDeviceNotconnect(Z)V

    .line 83
    :try_start_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v3, :cond_2

    .line 84
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v4, "Theme.Dialog"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v3, v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 85
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v4

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 86
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 87
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const-string v5, "caption_cannot_find_acc"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 88
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v3

    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v3, v4, :cond_3

    .line 89
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const-string v5, "message_turnon_acc_again"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 94
    :goto_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$2;

    invoke-direct {v4, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)V

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 105
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 107
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$3;

    invoke-direct {v4, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)V

    .line 105
    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 115
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->TAG:Ljava/lang/String;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "Disconnection Receiver - SHOWSHOWSHOWSHOW"

    aput-object v6, v4, v5

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 117
    :catch_0
    move-exception v1

    .line 118
    .local v1, "e":Ljava/lang/Exception;
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->TAG:Ljava/lang/String;

    const-string v4, "Device Detached - error : %s"

    new-array v5, v8, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 92
    .end local v1    # "e":Ljava/lang/Exception;
    :cond_3
    :try_start_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const-string v5, "message_connect_acc_again"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method


# virtual methods
.method public registerDisconnectionHandler(Lcom/valups/brengine/BREngine;)V
    .locals 1
    .param p1, "engine"    # Lcom/valups/brengine/BREngine;

    .prologue
    .line 28
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->handler_Disconnection:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Lcom/valups/brengine/BREngine;->addEventHandler(Landroid/os/Handler;)V

    .line 29
    return-void
.end method

.method public unregisterDisconnectionHandler(Lcom/valups/brengine/BREngine;)V
    .locals 1
    .param p1, "engine"    # Lcom/valups/brengine/BREngine;

    .prologue
    .line 32
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->handler_Disconnection:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Lcom/valups/brengine/BREngine;->removeEventHandler(Landroid/os/Handler;)V

    .line 33
    return-void
.end method
