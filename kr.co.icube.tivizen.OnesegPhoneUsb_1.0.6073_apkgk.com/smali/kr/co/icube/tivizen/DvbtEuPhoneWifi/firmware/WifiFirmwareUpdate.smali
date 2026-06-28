.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;
.super Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;
.source "WifiFirmwareUpdate.java"


# static fields
.field private static final MAX_WIFI_PROGRESS_RETRY:I = 0xa

.field private static final MSG_REBOOT_WIFI:I = 0x7531

.field private static final TAG:Ljava/lang/String; = "FirmwarUpdateWifiActivity"


# instance fields
.field private previousReceivedByte:I

.field private progressIncrement:I

.field private retryCnt:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    const/4 v3, 0x0

    .line 26
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;-><init>(Landroid/content/Context;)V

    .line 20
    const/4 v0, 0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->progressIncrement:I

    .line 22
    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->previousReceivedByte:I

    .line 23
    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->retryCnt:I

    .line 28
    const-string v0, "FirmwarUpdateWifiActivity"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    .line 31
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeMax(I)V

    .line 32
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setCanceledOnTouchOutside(Z)V

    .line 33
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "caption_firmware_updating"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 34
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "message_firmware_updating_no_batt"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 40
    :goto_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeCancelBtnVisible(Z)V

    .line 42
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 48
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 57
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    .line 106
    const-string v0, "FirmwarUpdateWifiActivity"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 108
    return-void

    .line 37
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "message_firmware_updating"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeMessage(Ljava/lang/String;)V

    goto :goto_0
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I
    .locals 1

    .prologue
    .line 20
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->progressIncrement:I

    return v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I
    .locals 1

    .prologue
    .line 22
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->previousReceivedByte:I

    return v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;I)V
    .locals 0

    .prologue
    .line 22
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->previousReceivedByte:I

    return-void
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I
    .locals 1

    .prologue
    .line 23
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->retryCnt:I

    return v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;I)V
    .locals 0

    .prologue
    .line 23
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->retryCnt:I

    return-void
.end method


# virtual methods
.method public setFirmwareUpdateEventHandler()V
    .locals 6

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 112
    const-string v1, "FirmwarUpdateWifiActivity"

    new-array v2, v4, [Ljava/lang/Object;

    const-string v3, "setFirmwareUpdateEventHandler"

    aput-object v3, v2, v5

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    :try_start_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->firmwareStream:Ljava/io/InputStream;

    invoke-virtual {v1, v2}, Lcom/valups/brengine/BREngine;->upgradeReceiverFirmware(Ljava/io/InputStream;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 117
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 204
    :goto_0
    return-void

    .line 120
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->show()V

    .line 122
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeOKBtnEnable(Z)V

    .line 124
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;

    invoke-direct {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)V

    invoke-virtual {v1, v2}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 199
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->setTimeoutHandler()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 200
    :catch_0
    move-exception v0

    .line 201
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "FirmwarUpdateWifiActivity"

    const-string v2, "FirmwareUpdate Wifi Failed - %s"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->showFirmwareUpdateFailedMessage()V

    goto :goto_0
.end method
