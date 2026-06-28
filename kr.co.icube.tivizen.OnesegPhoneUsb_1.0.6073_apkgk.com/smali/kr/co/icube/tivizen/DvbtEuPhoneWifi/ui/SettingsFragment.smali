.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "SettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final MENU_ABOUT:I

.field private final MENU_AUTO_POWEROFF:I

.field private final MENU_AUTO_ROTATE:I

.field private final MENU_BACKGROUND_PLAY:I

.field private final MENU_HOME_NETWORK_MODE:I

.field private final MENU_USB_MODE:I

.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private engine:Lcom/valups/brengine/BREngine;

.field listData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;",
            ">;"
        }
    .end annotation
.end field

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

.field private mRootView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 30
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 28
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    .line 44
    const/4 v0, 0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->MENU_AUTO_ROTATE:I

    .line 45
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->MENU_AUTO_POWEROFF:I

    .line 46
    const/4 v0, 0x3

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->MENU_USB_MODE:I

    .line 47
    const/4 v0, 0x4

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->MENU_HOME_NETWORK_MODE:I

    .line 48
    const/4 v0, 0x5

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->MENU_BACKGROUND_PLAY:I

    .line 49
    const/16 v0, 0x9

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->MENU_ABOUT:I

    .line 28
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)V
    .locals 0

    .prologue
    .line 278
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->showPowerOffDialog()V

    return-void
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method

.method private showPowerOffDialog()V
    .locals 3

    .prologue
    .line 279
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 280
    .local v0, "alertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 281
    const-string v1, "caption_acc_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 282
    const-string v1, "message_acc_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 283
    const-string v1, "caption_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setBtn_submitText(Ljava/lang/String;)V

    .line 285
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 286
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 294
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$3;

    invoke-direct {v1, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 300
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 301
    return-void
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 90
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->retrieveUIObjRefs()V

    .line 91
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->registerUIActionHandler()V

    .line 92
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 73
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 74
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->setRetainInstance(Z)V

    .line 75
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->prepareToLoad()V

    .line 76
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .prologue
    .line 220
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const/4 v1, -0x1

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->setResult(ILandroid/content/Intent;)V

    .line 221
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->finish()V

    .line 222
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 53
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 55
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    .line 56
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 59
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->setRequestedOrientation(I)V

    .line 62
    :cond_0
    const-string v0, "fragment_settings"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mRootView:Landroid/view/View;

    .line 64
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 66
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->initLayout()V

    .line 68
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 85
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 86
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 87
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 80
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 81
    return-void
.end method

.method public prepareToLoad()V
    .locals 10

    .prologue
    const/4 v4, 0x2

    .line 157
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 160
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v5

    .line 163
    .local v5, "enabled":Z
    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    const-string v1, "caption_auto_rotate"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    const/4 v3, 0x1

    invoke-direct {v6, p0, v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;I)V

    .line 164
    .local v6, "cell1":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    const-string v1, "caption_background_play"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    const/4 v3, 0x5

    invoke-direct {v8, p0, v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;I)V

    .line 170
    .local v8, "cellBGPlay":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v1, v2, :cond_1

    .line 174
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 177
    if-eqz v5, :cond_0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    const/16 v2, 0x138

    if-eq v1, v2, :cond_0

    .line 180
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    const-string v1, "caption_acc_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 181
    .local v0, "cell2":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    .end local v0    # "cell2":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    :cond_0
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkModeSupportDevice()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 203
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    const-string v3, "msg_ap_title"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    const/4 v9, 0x4

    invoke-direct {v2, p0, v3, v4, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    :cond_1
    new-instance v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    const-string v1, "caption_about"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    const/16 v3, 0x9

    invoke-direct {v7, p0, v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;I)V

    .line 209
    .local v7, "cell4":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    if-eqz v1, :cond_2

    .line 212
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->setArrayList(Ljava/util/List;)V

    .line 213
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->reloadData()V

    .line 216
    :cond_2
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 217
    return-void

    .line 185
    .end local v7    # "cell4":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    :cond_3
    if-eqz v5, :cond_0

    .line 188
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    const-string v1, "caption_auto_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 189
    .restart local v0    # "cell2":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public registerUIActionHandler()V
    .locals 2

    .prologue
    .line 103
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 154
    return-void
.end method

.method public retrieveUIObjRefs()V
    .locals 3

    .prologue
    .line 95
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListView:Landroid/widget/ListView;

    .line 96
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const-string v2, "cell_default"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

    .line 97
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->reloadData()V

    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 100
    return-void
.end method
