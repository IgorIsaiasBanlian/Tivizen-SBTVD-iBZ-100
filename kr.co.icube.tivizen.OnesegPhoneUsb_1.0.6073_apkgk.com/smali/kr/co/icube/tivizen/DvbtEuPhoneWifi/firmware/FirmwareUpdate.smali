.class public abstract Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;
.super Ljava/lang/Object;
.source "FirmwareUpdate.java"


# static fields
.field protected static final MAX_PROGRESS:I = 0x64

.field private static final MAX_RETRY_CNT_BATTERY:I = 0xa

.field protected static final MAX_TIMEOUT:I = 0x9c40

.field private static final MIN_BATTERY_FOR_UPDATE:I = 0x14

.field protected static final MSG_FISISH_FIRMWARE_ACTICITY:I = 0x7532

.field protected static final MSG_REBOOT:I = 0x7531

.field protected static final MSG_TIMEOUT:I = 0x7533

.field private static final TAG:Ljava/lang/String; = "FirmwarUpdate"

.field public static final UPGRADE_DONE:I = 0x1

.field public static final UPGRADE_FAILED:I = 0x0

.field public static final USB_TYPE:I = 0x2

.field public static final WIFI_TYPE:I = 0x1

.field protected static firmwareStream:Ljava/io/InputStream;

.field private static m_Firmware_Version:Ljava/lang/String;

.field protected static m_bNowUpgrading:Z


# instance fields
.field protected appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field protected engine:Lcom/valups/brengine/BREngine;

.field private firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field protected m_Context:Landroid/content/Context;

.field protected m_Handler:Landroid/os/Handler;

.field protected m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

.field protected m_bFirmwareUpgradeDone:Z

.field protected platformId:I

.field protected splashHandlerRef:Landroid/os/Handler;

.field protected timeoutHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 65
    const-string v0, ""

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Firmware_Version:Ljava/lang/String;

    .line 67
    const/4 v0, 0x0

    sput-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_bNowUpgrading:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 10
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 60
    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    .line 63
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_bFirmwareUpgradeDone:Z

    .line 78
    const-string v3, "FirmwarUpdate"

    new-array v6, v4, [Ljava/lang/Object;

    invoke-static {v3, v6}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    .line 83
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 84
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v3

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    .line 86
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->getPlatformId()I

    move-result v3

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->platformId:I

    .line 88
    const-string v3, "FirmwarUpdate"

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "@@@@@@@@@@@@@@@@@@@@@@@@ : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->platformId:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    :try_start_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 111
    .local v2, "res":Landroid/content/res/Resources;
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->platformId:I

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->getLatestFirmwareFileName(I)Ljava/lang/String;

    move-result-object v1

    .line 112
    .local v1, "name":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 113
    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v6, "firmware/%s"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v1, v7, v8

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    sput-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareStream:Ljava/io/InputStream;

    .line 114
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->versionPart(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Firmware_Version:Ljava/lang/String;

    .line 119
    :goto_0
    const-string v3, "DEBUG"

    const-string v6, "latest firmware version: %s"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    sget-object v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Firmware_Version:Ljava/lang/String;

    aput-object v9, v7, v8

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "res":Landroid/content/res/Resources;
    :goto_1
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->platformId:I

    const/16 v7, 0x136

    if-eq v3, v7, :cond_1

    .line 127
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->platformId:I

    const/16 v7, 0x138

    if-eq v3, v7, :cond_1

    move v3, v4

    .line 126
    :goto_2
    invoke-virtual {v6, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsIplugDevice(Z)V

    .line 130
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v6, "Theme.Dialog"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v3, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 131
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v5

    invoke-virtual {v3, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 132
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 133
    const-string v3, "FirmwarUpdate"

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    return-void

    .line 116
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "res":Landroid/content/res/Resources;
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v6, "firmware/firmware_icube_wifi.bin"

    invoke-virtual {v3, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    sput-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareStream:Ljava/io/InputStream;

    .line 117
    const-string v3, "firmware_version_icube_wifi"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Firmware_Version:Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 121
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "res":Landroid/content/res/Resources;
    :catch_0
    move-exception v0

    .line 122
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 123
    const-string v3, "DEBUG"

    const-string v6, "%s"

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v0, v7, v4

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    .end local v0    # "e":Ljava/io/IOException;
    :cond_1
    move v3, v5

    .line 127
    goto :goto_2
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V
    .locals 0

    .prologue
    .line 172
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->doUpdateFirmwareProgress()V

    return-void
.end method

.method private closeDialogs()V
    .locals 0

    .prologue
    .line 151
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->dismissFirmwareUpdateDlg()V

    .line 152
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->dismissProgressDlg()V

    .line 153
    return-void
.end method

.method private doUpdateFirmwareProgress()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 173
    const-string v0, "FirmwarUpdate"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    const/4 v0, 0x1

    sput-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_bNowUpgrading:Z

    .line 176
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->setFirmwareUpdateEventHandler()V

    .line 178
    const-string v0, "FirmwarUpdate"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 179
    return-void
.end method

.method public static getFirmwareUpdater(Landroid/content/Context;I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "type"    # I

    .prologue
    .line 70
    const/4 v0, 0x0

    .line 72
    .local v0, "firmwareUpdater":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    .end local v0    # "firmwareUpdater":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;
    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;-><init>(Landroid/content/Context;)V

    .line 74
    .restart local v0    # "firmwareUpdater":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;
    return-object v0
.end method

.method private hasEnoughBattery()Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 275
    const-string v3, "FirmwarUpdate"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 277
    const/4 v0, 0x0

    .line 279
    .local v0, "retryCnt":I
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->hasBattery()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 281
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->isBatteryCharging()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 283
    const-string v3, "FirmwarUpdate"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 343
    :goto_0
    return v1

    .line 288
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 289
    const/16 v3, 0xa

    if-le v0, v3, :cond_1

    .line 290
    const-string v3, "FirmwarUpdate"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "Over Retry Count"

    aput-object v5, v4, v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    move v1, v2

    .line 291
    goto :goto_0

    .line 293
    :cond_1
    const/16 v3, 0x3e8

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->sleep(I)V

    .line 287
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->getBatteryLevel()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 296
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->getBatteryLevel()I

    move-result v3

    const/16 v4, 0x14

    if-ge v3, v4, :cond_3

    .line 297
    const-string v3, "FirmwarUpdate"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v1, v2

    invoke-static {v3, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    move v1, v2

    .line 298
    goto :goto_0

    .line 342
    :cond_3
    const-string v3, "FirmwarUpdate"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static isNowUpgradeing()Z
    .locals 1

    .prologue
    .line 165
    sget-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_bNowUpgrading:Z

    return v0
.end method

.method private isUpdateExist()Z
    .locals 7

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 249
    const-string v3, "FirmwarUpdate"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 256
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->getFirmwareVersion()Ljava/lang/String;

    move-result-object v0

    .line 257
    .local v0, "version":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    .line 271
    :cond_0
    :goto_0
    return v1

    .line 261
    :cond_1
    const-string v3, "DEBUG"

    const-string v4, "Compare firmware version {Current:%s, New:%s}"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v1

    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Firmware_Version:Ljava/lang/String;

    aput-object v6, v5, v2

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 264
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Firmware_Version:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_2

    .line 265
    const-string v3, "FirmwarUpdate"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v1

    invoke-static {v3, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 270
    :cond_2
    const-string v3, "FirmwarUpdate"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    move v1, v2

    .line 271
    goto :goto_0
.end method


# virtual methods
.method public compareVersion([I[I)I
    .locals 5
    .param p1, "v1"    # [I
    .param p2, "v2"    # [I

    .prologue
    const/4 v2, 0x1

    const/4 v1, -0x1

    .line 426
    array-length v3, p1

    array-length v4, p2

    if-ge v3, v4, :cond_1

    .line 440
    :cond_0
    :goto_0
    return v1

    .line 428
    :cond_1
    array-length v3, p1

    array-length v4, p2

    if-le v3, v4, :cond_2

    move v1, v2

    .line 429
    goto :goto_0

    .line 432
    :cond_2
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v3, p1

    if-lt v0, v3, :cond_3

    .line 440
    const/4 v1, 0x0

    goto :goto_0

    .line 433
    :cond_3
    aget v3, p1, v0

    aget v4, p2, v0

    if-lt v3, v4, :cond_0

    .line 435
    aget v3, p1, v0

    aget v4, p2, v0

    if-le v3, v4, :cond_4

    move v1, v2

    .line 436
    goto :goto_0

    .line 432
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public destroy()V
    .locals 0

    .prologue
    .line 137
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->closeDialogs()V

    .line 138
    return-void
.end method

.method protected dismissFirmwareUpdateDlg()V
    .locals 1

    .prologue
    .line 141
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 142
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 143
    :cond_0
    return-void
.end method

.method protected dismissProgressDlg()V
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->dismiss()V

    .line 148
    :cond_0
    return-void
.end method

.method public getLatestFirmware(I)Ljava/io/InputStream;
    .locals 7
    .param p1, "platformId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 445
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 447
    .local v1, "res":Landroid/content/res/Resources;
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->getLatestFirmwareFileName(I)Ljava/lang/String;

    move-result-object v0

    .line 448
    .local v0, "name":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 449
    invoke-virtual {v1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "firmware/%s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    aput-object v0, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 452
    :goto_0
    return-object v2

    :cond_0
    invoke-virtual {v1}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "firmware/firmware_icube_wifi.bin"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    goto :goto_0
.end method

.method public getLatestFirmwareFileName(I)Ljava/lang/String;
    .locals 14
    .param p1, "platformId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v13, 0x3

    const/4 v9, 0x0

    .line 456
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 458
    .local v6, "res":Landroid/content/res/Resources;
    invoke-virtual {v6}, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v8

    const-string v10, "firmware"

    invoke-virtual {v8, v10}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 460
    .local v3, "list":[Ljava/lang/String;
    const/4 v0, 0x0

    .line 461
    .local v0, "filename":Ljava/lang/String;
    new-array v2, v13, [I

    fill-array-data v2, :array_0

    .line 462
    .local v2, "latest":[I
    array-length v10, v3

    move v8, v9

    :goto_0
    if-lt v8, v10, :cond_0

    .line 488
    return-object v0

    .line 462
    :cond_0
    aget-object v1, v3, v8

    .line 464
    .local v1, "item":Ljava/lang/String;
    const-string v11, "tivit_"

    invoke-virtual {v1, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2

    .line 462
    :cond_1
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 468
    :cond_2
    move-object v4, v1

    .line 469
    .local v4, "name":Ljava/lang/String;
    const-string v11, ".bin"

    invoke-virtual {v1, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 470
    const-string v11, ".bin"

    invoke-virtual {v1, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v1, v9, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 473
    :cond_3
    const-string v11, "_"

    invoke-virtual {v4, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 474
    .local v5, "parts":[Ljava/lang/String;
    array-length v11, v5

    if-lt v11, v13, :cond_1

    .line 478
    const/4 v11, 0x1

    aget-object v11, v5, v11

    const/4 v12, -0x1

    invoke-static {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->safeParseInteger(Ljava/lang/String;I)I

    move-result v11

    if-ne v11, p1, :cond_1

    .line 479
    const/4 v11, 0x2

    aget-object v11, v5, v11

    invoke-virtual {p0, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->parseVersion(Ljava/lang/String;)[I

    move-result-object v7

    .line 481
    .local v7, "version":[I
    if-eqz v7, :cond_1

    invoke-virtual {p0, v2, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->compareVersion([I[I)I

    move-result v11

    if-gez v11, :cond_1

    .line 482
    move-object v2, v7

    .line 483
    move-object v0, v1

    goto :goto_1

    .line 461
    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method public isFirmwareUpdateAvailable()Z
    .locals 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 182
    const-string v2, "FirmwarUpdate"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 184
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->isUpdateExist()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 185
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 186
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 187
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->hasEnoughBattery()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 188
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v4, "caption_firmware_update"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 189
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v4, "message_firmware_update_started"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 190
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$1;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 198
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$2;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 210
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 239
    :goto_0
    const-string v2, "FirmwarUpdate"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 243
    :goto_1
    return v0

    .line 213
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v4, "caption_firmware_update"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 214
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v4, "message_not_enough_acc_batt"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 215
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$3;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 223
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$4;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 236
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->firmwareUpdateDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto :goto_0

    .line 242
    :cond_2
    const-string v2, "FirmwarUpdate"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v1

    invoke-static {v2, v0}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    move v0, v1

    .line 243
    goto :goto_1
.end method

.method public parseVersion(Ljava/lang/String;)[I
    .locals 10
    .param p1, "versionString"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 402
    const-string v6, "\\."

    invoke-virtual {p1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 404
    .local v4, "versions":[Ljava/lang/String;
    array-length v6, v4

    if-ge v6, v7, :cond_0

    .line 420
    :goto_0
    return-object v5

    .line 410
    :cond_0
    const/4 v6, 0x0

    :try_start_0
    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 411
    .local v1, "major":I
    const/4 v6, 0x1

    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 412
    .local v2, "minor":I
    const/4 v6, 0x2

    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 414
    .local v3, "patch":I
    const/4 v6, 0x3

    new-array v6, v6, [I

    const/4 v7, 0x0

    aput v1, v6, v7

    const/4 v7, 0x1

    aput v2, v6, v7

    const/4 v7, 0x2

    aput v3, v6, v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v6

    goto :goto_0

    .line 416
    .end local v1    # "major":I
    .end local v2    # "minor":I
    .end local v3    # "patch":I
    :catch_0
    move-exception v0

    .line 417
    .local v0, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 418
    const-string v6, "DEBUG"

    const-string v7, "NumberFormatException: %s"

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v0, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 169
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    .line 170
    return-void
.end method

.method public abstract setFirmwareUpdateEventHandler()V
.end method

.method protected setTimeoutHandler()V
    .locals 1

    .prologue
    .line 349
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$5;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->timeoutHandler:Landroid/os/Handler;

    .line 363
    return-void
.end method

.method protected setTimeoutOff()V
    .locals 2

    .prologue
    .line 374
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->timeoutHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 378
    :goto_0
    return-void

    .line 377
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->timeoutHandler:Landroid/os/Handler;

    const/16 v1, 0x7533

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    goto :goto_0
.end method

.method protected setTimeoutOn()V
    .locals 4

    .prologue
    .line 366
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->timeoutHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 371
    :goto_0
    return-void

    .line 369
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->timeoutHandler:Landroid/os/Handler;

    const/16 v1, 0x7533

    const-wide/32 v2, 0x9c40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0
.end method

.method protected showFirmwareUpdateFailedMessage()V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 381
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 382
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->show()V

    .line 384
    :cond_0
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_bFirmwareUpgradeDone:Z

    .line 385
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeProgress(I)V

    .line 386
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "caption_firmware_update_failed"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 387
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "message_restart_app_reboot_acc"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 388
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeOKBtnEnable(Z)V

    .line 389
    return-void
.end method

.method public sleep(I)V
    .locals 6
    .param p1, "time"    # I

    .prologue
    .line 157
    int-to-long v2, p1

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    :goto_0
    return-void

    .line 158
    :catch_0
    move-exception v0

    .line 159
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 160
    const-string v1, "FirmwarUpdate"

    const-string v2, "%s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public versionPart(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    .line 393
    const-string v0, ".bin"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 394
    const/4 v0, 0x0

    const-string v1, ".bin"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 397
    :cond_0
    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    return-object v0
.end method
