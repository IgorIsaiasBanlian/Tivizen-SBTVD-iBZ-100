.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;
.super Lkr/co/icube/baristar/ui/BNPrepareActivity;
.source "PrepareUsbActivity.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static final UID_START_MAIN:I

.field public static nomallyActivityFinished:Z


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private bInitiated:Z

.field public dlgBackKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field private engine:Lcom/valups/brengine/BREngine;

.field private handler:Landroid/os/Handler;

.field private imageView:Landroid/widget/ImageView;

.field private themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field private turnOnWiFiConfirmDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 58
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    .line 72
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 52
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNPrepareActivity;-><init>()V

    .line 70
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->imageView:Landroid/widget/ImageView;

    .line 74
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->handler:Landroid/os/Handler;

    .line 294
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$2;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->dlgBackKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 52
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V
    .locals 0

    .prologue
    .line 279
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->schprocFinish()V

    return-void
.end method

.method static synthetic access$1()Ljava/lang/String;
    .locals 1

    .prologue
    .line 58
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 61
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V
    .locals 0

    .prologue
    .line 349
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->displayDeviceConnectFailDialog()V

    return-void
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 54
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Z
    .locals 1

    .prologue
    .line 63
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->bInitiated:Z

    return v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 218
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->initEngine()V

    return-void
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method private deviceNotSupportDialog()V
    .locals 2

    .prologue
    .line 319
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_0

    .line 320
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 321
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 322
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_not_supported_device"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 323
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_jailbroken_device"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 324
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 325
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$4;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 338
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$5;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 346
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 347
    return-void
.end method

.method private displayDeviceConnectFailDialog()V
    .locals 2

    .prologue
    .line 350
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_0

    .line 351
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 352
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 353
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 354
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 355
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 356
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_file"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnSettext(Ljava/lang/String;)V

    .line 358
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_cannot_find_acc"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 359
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_connect_acc_again"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 360
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$6;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 373
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$7;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$7;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 381
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 399
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 400
    return-void
.end method

.method private initEngine()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 219
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->create(Landroid/content/Context;)V

    .line 222
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isExternalMetadata()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 223
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 227
    .local v1, "szMetaPath":Ljava/lang/String;
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUsbEngineInitString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "storage-filepath="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getStorageFilename()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 228
    .local v0, "initStr":Ljava/lang/String;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const-string v3, "INIT STRING: %s"

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 229
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2, v0}, Lcom/valups/brengine/BREngine;->initialize(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 230
    const-string v2, "Engine init failed"

    invoke-static {p0, v2, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 277
    :goto_1
    return-void

    .line 225
    .end local v0    # "initStr":Ljava/lang/String;
    .end local v1    # "szMetaPath":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .restart local v1    # "szMetaPath":Ljava/lang/String;
    goto :goto_0

    .line 234
    .restart local v0    # "initStr":Ljava/lang/String;
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->initPlayer(Lcom/valups/brengine/BREngine;)V

    .line 236
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    .line 237
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 276
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->bInitiated:Z

    goto :goto_1
.end method

.method public static isNormallyActivityFinished()Z
    .locals 1

    .prologue
    .line 67
    sget-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->nomallyActivityFinished:Z

    return v0
.end method

.method private schprocFinish()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 280
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 281
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->bInitiated:Z

    .line 282
    const/4 v2, 0x1

    sput-boolean v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->nomallyActivityFinished:Z

    .line 283
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetManager(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    move-result-object v1

    .line 284
    .local v1, "locale":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->setCharacterSetByDefault()V

    .line 285
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->reloadData()V

    .line 286
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->initData()V

    .line 287
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 290
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->startActivity(Landroid/content/Intent;)V

    .line 291
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->finish()V

    .line 292
    return-void
.end method


# virtual methods
.method public finishActivity()V
    .locals 0

    .prologue
    .line 404
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->finish()V

    .line 406
    return-void
.end method

.method public handleOrientation(I)V
    .locals 0
    .param p1, "orientation"    # I

    .prologue
    .line 462
    return-void
.end method

.method public initLayout()V
    .locals 2

    .prologue
    .line 307
    const-string v1, "img_loading_spinner"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->imageView:Landroid/widget/ImageView;

    .line 308
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->imageView:Landroid/widget/ImageView;

    if-eqz v1, :cond_0

    .line 309
    const/high16 v1, 0x7f040000

    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 310
    .local v0, "rotation":Landroid/view/animation/Animation;
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 311
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 314
    .end local v0    # "rotation":Landroid/view/animation/Animation;
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->handleOrientation(I)V

    .line 315
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 187
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 189
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->terminate()V

    .line 191
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 192
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 466
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 468
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->handleOrientation(I)V

    .line 469
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 88
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const-string v5, " ONCreate"

    new-array v6, v9, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 96
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->onCreate(Landroid/os/Bundle;)V

    .line 97
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setPrepareActivity(Lkr/co/icube/baristar/ui/BNPrepareActivity;)V

    .line 101
    :try_start_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    check-cast v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 102
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v4

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    .line 106
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "TivizenRecord"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v6, "ProgramMetadata.dat"

    invoke-virtual {v4, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->initializeRecordFileInfo(Ljava/io/File;Ljava/lang/String;)V

    .line 111
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->initEngine()V

    .line 116
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/view/Window;->setFormat(I)V

    .line 117
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x400

    const/16 v6, 0x400

    invoke-virtual {v4, v5, v6}, Landroid/view/Window;->setFlags(II)V

    .line 118
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    const v5, 0x201080

    invoke-virtual {v4, v5}, Landroid/view/Window;->addFlags(I)V

    .line 121
    const-string v2, "activity_prepare_usb"

    .line 126
    .local v2, "layout":Ljava/lang/String;
    const-string v2, "activity_prepare_usb_brazil"

    .line 128
    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->setContentView(I)V

    .line 135
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->registerActivityToFinishList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;)V

    .line 138
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->initLayout()V

    .line 142
    const-string v4, "isdbt_rio"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getRaw(Ljava/lang/String;)I

    move-result v3

    .line 147
    .local v3, "resId":I
    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getEngineConnectString(I)Ljava/lang/String;

    move-result-object v0

    .line 148
    .local v0, "command":Ljava/lang/String;
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const-string v5, "resId:%d, command:%s"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x1

    aput-object v0, v6, v7

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 149
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v0}, Lcom/valups/brengine/BREngine;->connect(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 151
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const-string v5, "engine.connect error!!!"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 152
    const-string v4, "Splash Engine Event Handler - Engine connect failed"

    const/4 v5, 0x0

    invoke-static {p0, v4, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 154
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    const-string v7, "connection failed"

    aput-object v7, v5, v6

    invoke-static {v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    .end local v0    # "command":Ljava/lang/String;
    .end local v2    # "layout":Ljava/lang/String;
    .end local v3    # "resId":I
    :cond_0
    :goto_0
    return-void

    .line 158
    :catch_0
    move-exception v1

    .line 159
    .local v1, "ex":Ljava/lang/Exception;
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const-string v5, "Error : %s"

    new-array v6, v10, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v9

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public onDestroy()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 196
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    const-string v1, "%s"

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

    .line 197
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 201
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->turnOnWiFiConfirmDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->turnOnWiFiConfirmDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 204
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v0, :cond_1

    .line 205
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 207
    :cond_1
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->unregisterActivityFromFinishList(Landroid/app/Activity;)V

    .line 210
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->bInitiated:Z

    if-eqz v0, :cond_2

    .line 211
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->exitProgramNormally()V

    .line 213
    :cond_2
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 214
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->onDestroy()V

    .line 216
    return-void
.end method

.method protected onPause()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 181
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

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

    .line 182
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->onPause()V

    .line 183
    return-void
.end method

.method protected onResume()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 173
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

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

    .line 174
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->onResume()V

    .line 175
    return-void
.end method

.method public onStart()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 165
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->TAG:Ljava/lang/String;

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

    .line 166
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->onStart()V

    .line 167
    return-void
.end method
