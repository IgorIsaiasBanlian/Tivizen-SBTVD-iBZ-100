.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
.super Lkr/co/icube/baristar/ui/BNFragmentActivity;
.source "RootFragmentActivity.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPagerAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$ui$phone$RootFragmentActivity$SCREEN_ORIENTATION_MODE:[I = null

.field private static final DLG_APLIST:I = 0x1

.field private static final DLG_CHMODE_COMPLETED:I = 0x4

.field private static final DLG_HOMENETWORK_NOTAVAILABLE:I = 0x6

.field private static final DLG_LOADING_APLIST:I = 0x0

.field private static final DLG_PASSWORD:I = 0x2

.field private static final DLG_SELECT_CHANNEL_SCAN_TYPE:I = 0x5

.field private static final DLG_SENDING_CHMODE:I = 0x3

.field private static final PREF_KEY_OREINTATION:Ljava/lang/String; = "orienatationmode"

.field private static final PREF_KEY_SIZEMODE:Ljava/lang/String; = "sizemode"

.field private static final PREF_NAME:Ljava/lang/String; = "pref_name_for_various_purpose"

.field private static final TAG:Ljava/lang/String;

.field private static currentInstance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;


# instance fields
.field private final MENU_DETAIL_SETTINGS:I

.field private final MENU_EDIT:I

.field private final MENU_SCAN_CHANNELS:I

.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private channelSwipeViewPageChangeListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;

.field private channelSwipeViewPager:Landroid/support/v4/view/ViewPager;

.field private channelSwipeViewPagerAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPagerAdapter;

.field private contentView:Landroid/widget/FrameLayout;

.field private deviceDetachHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

.field private engine:Lcom/valups/brengine/BREngine;

.field private engineHandler:Landroid/os/Handler;

.field private fullscreen:Z

.field private iplateView:Landroid/widget/FrameLayout;

.field private isFirstLoad:Z

.field private isMoviePlayerFragmentOnCreateViewDone:Z

.field private lastSystemUiVisibility:I

.field private leftChannelSwipeFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

.field private mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

.field private mIplateView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

.field private mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

.field private menuEdit:Landroid/view/MenuItem;

.field private menuItemMultiWindow:Landroid/view/MenuItem;

.field private menuScanChannels:Landroid/view/MenuItem;

.field private menuSettings:Landroid/view/MenuItem;

.field private moviePlayerView:Landroid/widget/FrameLayout;

.field private orientationMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

.field private paddingTop:I

.field private playerAndIplate:Landroid/widget/LinearLayout;

.field private rcache:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;

.field private rightChannelSwipeFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

.field private rootLayout:Landroid/widget/LinearLayout;

.field private singleDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$ui$phone$RootFragmentActivity$SCREEN_ORIENTATION_MODE()[I
    .locals 3

    .prologue
    .line 59
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$ui$phone$RootFragmentActivity$SCREEN_ORIENTATION_MODE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->LANDSCAPE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->PORTRAIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$ui$phone$RootFragmentActivity$SCREEN_ORIENTATION_MODE:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_1
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 60
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    .line 145
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 59
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;-><init>()V

    .line 62
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->MENU_SCAN_CHANNELS:I

    .line 63
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->MENU_DETAIL_SETTINGS:I

    .line 64
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->MENU_EDIT:I

    .line 89
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isMoviePlayerFragmentOnCreateViewDone:Z

    .line 125
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFirstLoad:Z

    .line 149
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->orientationMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    .line 151
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engineHandler:Landroid/os/Handler;

    .line 59
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;
    .locals 1

    .prologue
    .line 139
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rcache:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;

    return-object v0
.end method

.method static synthetic access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->leftChannelSwipeFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rightChannelSwipeFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    return-object v0
.end method

.method static synthetic access$5()Ljava/lang/String;
    .locals 1

    .prologue
    .line 60
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Landroid/support/v4/view/ViewPager;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPager:Landroid/support/v4/view/ViewPager;

    return-object v0
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)I
    .locals 1

    .prologue
    .line 141
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->lastSystemUiVisibility:I

    return v0
.end method

.method static synthetic access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;I)V
    .locals 0

    .prologue
    .line 141
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->lastSystemUiVisibility:I

    return-void
.end method

.method public static getCurrentInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
    .locals 1

    .prologue
    .line 750
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->currentInstance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    return-object v0
.end method

.method private showAboutDialog()V
    .locals 7

    .prologue
    .line 1788
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v4, "Theme.Dialog"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v0, p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 1789
    .local v0, "alertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    const-string v4, "caption_about"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1790
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v5, "dlg_about"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 1791
    .local v3, "view":Landroid/view/ViewGroup;
    const-string v4, "firmwareVersionValue"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1792
    .local v2, "firmwareVersion":Landroid/widget/TextView;
    const-string v4, "appVersionValue"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1793
    .local v1, "appVersion":Landroid/widget/TextView;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->shouldFirmwareVisible()Z

    move-result v4

    if-nez v4, :cond_0

    .line 1794
    const-string v4, "firmwareLine"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1799
    :goto_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAppVersionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1802
    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 1803
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$9;

    invoke-direct {v4, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$9;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1809
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->removeCancelButton()V

    .line 1810
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1811
    return-void

    .line 1796
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v4, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->firmwareVersion:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private showPowerOffDialog()V
    .locals 2

    .prologue
    .line 1817
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 1818
    .local v0, "alertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1819
    const-string v1, "caption_acc_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1820
    const-string v1, "message_acc_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1821
    const-string v1, "caption_poweroff"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setBtn_submitText(Ljava/lang/String;)V

    .line 1823
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1824
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$10;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$10;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1832
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$11;

    invoke-direct {v1, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$11;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1838
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1839
    return-void
.end method


# virtual methods
.method public changemode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;Ljava/lang/String;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;Ljava/lang/String;)Z
    .locals 8
    .param p1, "mode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;
    .param p2, "ssid"    # Ljava/lang/String;
    .param p3, "enc"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;
    .param p4, "pw"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 2444
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 2445
    .local v2, "sb":Ljava/lang/StringBuffer;
    const-string v3, "mode=%s;"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2446
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;->LOCF:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;

    if-ne p1, v3, :cond_0

    .line 2447
    const-string v3, "ssid=%s;"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-static {v5, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2448
    const-string v3, "enc=%s;"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {p3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2449
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    if-eq p3, v3, :cond_0

    .line 2450
    const-string v3, "password=%s;"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object v5

    invoke-static {v5, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2454
    :cond_0
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2455
    .local v0, "param":Ljava/lang/String;
    const-string v3, "DEBUG"

    const-string v4, "chmode/param:%s"

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v0, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2456
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3, v0}, Lcom/valups/brengine/BREngine;->setChMode(Ljava/lang/String;)Z

    move-result v1

    .line 2457
    .local v1, "ret":Z
    const-string v3, "DEBUG"

    const-string v4, "chmode/ret:%s"

    new-array v5, v6, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2458
    return v1
.end method

.method public channelEditProc()V
    .locals 2

    .prologue
    .line 1766
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 1767
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setFileEdit(Z)V

    .line 1771
    :goto_0
    return-void

    .line 1769
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelEditMode()V

    goto :goto_0
.end method

.method public convertToEncType(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 2430
    packed-switch p1, :pswitch_data_0

    .line 2440
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    :goto_0
    return-object v0

    .line 2432
    :pswitch_0
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 2434
    :pswitch_1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 2436
    :pswitch_2
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WPA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 2438
    :pswitch_3
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WPA2:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 2430
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public createUncancelableThemeAlertDialog()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 2

    .prologue
    .line 1998
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 1999
    .local v0, "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 2000
    return-object v0
.end method

.method public doResume()V
    .locals 7

    .prologue
    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 370
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v4, "start"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 371
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 373
    .local v0, "c":Landroid/content/res/Configuration;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v4, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScreenOrientation(I)V

    .line 375
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 376
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 377
    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    .line 383
    :cond_0
    :goto_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 385
    iget v3, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v6, :cond_3

    .line 386
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 391
    :cond_1
    :goto_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget v4, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->applyOrientationLayout(I)V

    .line 392
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    iget v4, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->applyOrientationLayout(I)V

    .line 394
    iget v3, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v6, :cond_4

    :goto_2
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    .line 399
    :goto_3
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->forceMediaScanToPhone(Landroid/content/Context;)V

    .line 400
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "end"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v3, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 401
    return-void

    .line 379
    :cond_2
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 387
    :cond_3
    iget v3, v0, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v1, :cond_1

    .line 388
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_1

    :cond_4
    move v1, v2

    .line 394
    goto :goto_2

    .line 396
    :cond_5
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    invoke-virtual {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->applyOrientationLayout(Z)V

    goto :goto_3
.end method

.method public doStart()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 350
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "start"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 351
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isScanChannelActivityPopup()Z

    move-result v0

    if-nez v0, :cond_0

    .line 356
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getBackgroundPlayMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 357
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMoviePlayerFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isChannelPlaying()Z

    move-result v0

    if-nez v0, :cond_0

    .line 358
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startPlayFromAndroidEvent()V

    .line 366
    :cond_0
    :goto_0
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "end"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 367
    return-void

    .line 362
    :cond_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startPlayFromAndroidEvent()V

    goto :goto_0
.end method

.method public finishActivity()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1775
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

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

    .line 1776
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->finish()V

    .line 1777
    return-void
.end method

.method public getDp(F)F
    .locals 2
    .param p1, "dp"    # F

    .prologue
    .line 1780
    const/4 v0, 0x1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method public getDp(I)I
    .locals 1
    .param p1, "dp"    # I

    .prologue
    .line 1784
    int-to-float v0, p1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getDp(F)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;
    .locals 1

    .prologue
    .line 671
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    return-object v0
.end method

.method public getMoviePlayerFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;
    .locals 1

    .prologue
    .line 96
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    return-object v0
.end method

.method public getMoviePlayerView()Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 109
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getSavedOrientationMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;
    .locals 4

    .prologue
    .line 1842
    const-string v1, "pref_name_for_various_purpose"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "orienatationmode"

    const/4 v3, -0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 1843
    .local v0, "v":I
    if-ltz v0, :cond_0

    .line 1844
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    move-result-object v1

    aget-object v1, v1, v0

    .line 1846
    :goto_0
    return-object v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public initLayout()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 577
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 597
    .local v0, "fm":Landroid/support/v4/app/FragmentManager;
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-direct {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    .line 598
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    invoke-direct {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->leftChannelSwipeFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    .line 599
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    invoke-direct {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rightChannelSwipeFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    .line 600
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPagerAdapter;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPagerAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/support/v4/app/FragmentManager;)V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPagerAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPagerAdapter;

    .line 601
    const-string v3, "viewpager"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/support/v4/view/ViewPager;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPager:Landroid/support/v4/view/ViewPager;

    .line 602
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPager:Landroid/support/v4/view/ViewPager;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPagerAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPagerAdapter;

    invoke-virtual {v3, v4}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 603
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPageChangeListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;

    .line 604
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPager:Landroid/support/v4/view/ViewPager;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPageChangeListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;

    invoke-virtual {v3, v4}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 605
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPager:Landroid/support/v4/view/ViewPager;

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 609
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNFragment;

    .line 610
    .local v1, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-nez v1, :cond_0

    .line 611
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-direct {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    .line 613
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v2

    .line 615
    .local v2, "ft":Landroid/support/v4/app/FragmentTransaction;
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 616
    invoke-virtual {v2, v6}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 618
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 621
    .end local v2    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 623
    const-string v3, "iplate_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    .end local v1    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    check-cast v1, Lkr/co/icube/baristar/ui/BNFragment;

    .line 624
    .restart local v1    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-nez v1, :cond_1

    .line 625
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-direct {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mIplateView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    .line 627
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v2

    .line 629
    .restart local v2    # "ft":Landroid/support/v4/app/FragmentTransaction;
    const-string v3, "iplate_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mIplateView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mIplateView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 630
    invoke-virtual {v2, v6}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 632
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 636
    .end local v2    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_1
    const-string v3, "rootLayout"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    .line 637
    const-string v3, "player_and_iplate"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    .line 638
    const-string v3, "movie_player_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    .line 639
    const-string v3, "iplate_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->iplateView:Landroid/widget/FrameLayout;

    .line 640
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    .line 641
    return-void
.end method

.method public isFullscreen()Z
    .locals 1

    .prologue
    .line 745
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    return v0
.end method

.method public isFullscreenPlayer()Z
    .locals 1

    .prologue
    .line 705
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public layoutLargeScreenByOrientation(I)V
    .locals 12
    .param p1, "orientation"    # I

    .prologue
    const/16 v9, 0x28

    const/4 v8, 0x1

    const/high16 v11, 0x3f100000    # 0.5625f

    const/4 v10, -0x1

    const/4 v6, 0x0

    .line 1640
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v7

    if-eqz v7, :cond_2

    move v3, v6

    .line 1642
    .local v3, "p":I
    :goto_0
    const/4 v7, 0x2

    if-ne p1, v7, :cond_4

    .line 1644
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v7

    if-eqz v7, :cond_3

    move v2, v6

    .line 1646
    .local v2, "m":I
    :goto_1
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1647
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6, v3, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1648
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v10, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1649
    .local v4, "params":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1650
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6, v6, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1651
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->iplateView:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v2, v6, v6, v6}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1652
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1653
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v2, v6, v6, v6}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1655
    const/4 v5, -0x1

    .line 1656
    .local v5, "w":I
    const/4 v1, -0x1

    .line 1657
    .local v1, "h":I
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v6

    if-nez v6, :cond_0

    .line 1658
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v6, v6, 0x2

    sub-int v5, v6, v2

    .line 1659
    int-to-float v6, v5

    mul-float/2addr v6, v11

    float-to-int v1, v6

    .line 1661
    :cond_0
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1686
    .end local v1    # "h":I
    .end local v2    # "m":I
    .end local v4    # "params":Landroid/widget/LinearLayout$LayoutParams;
    .end local v5    # "w":I
    :cond_1
    :goto_2
    return-void

    .line 1640
    .end local v3    # "p":I
    :cond_2
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->paddingTop:I

    goto :goto_0

    .line 1644
    .restart local v3    # "p":I
    :cond_3
    const/16 v7, 0x14

    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getDp(I)I

    move-result v2

    goto :goto_1

    .line 1663
    :cond_4
    if-ne p1, v8, :cond_1

    .line 1665
    invoke-virtual {p0, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getDp(I)I

    move-result v2

    .line 1666
    .restart local v2    # "m":I
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v7

    if-eqz v7, :cond_6

    move v0, v6

    .line 1668
    .local v0, "am":I
    :goto_3
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1669
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v7

    if-eqz v7, :cond_7

    move v7, v6

    :goto_4
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v8

    if-eqz v8, :cond_8

    move v8, v6

    :goto_5
    invoke-virtual {v9, v7, v3, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1670
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3f0ccccd    # 0.55f

    invoke-direct {v4, v10, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1671
    .restart local v4    # "params":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1672
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v6, v0, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1673
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->iplateView:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v6, v6, v6, v6}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1674
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    .end local v4    # "params":Landroid/widget/LinearLayout$LayoutParams;
    const v7, 0x3ee66666    # 0.45f

    invoke-direct {v4, v10, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1675
    .restart local v4    # "params":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1676
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v6, v6, v6, v6}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1678
    const/4 v5, -0x1

    .line 1679
    .restart local v5    # "w":I
    const/4 v1, -0x1

    .line 1680
    .restart local v1    # "h":I
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v6

    if-nez v6, :cond_5

    .line 1681
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v7, v2, 0x2

    sub-int/2addr v6, v7

    mul-int/lit8 v7, v0, 0x2

    sub-int v5, v6, v7

    .line 1682
    int-to-float v6, v5

    mul-float/2addr v6, v11

    float-to-int v1, v6

    .line 1684
    :cond_5
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    .line 1666
    .end local v0    # "am":I
    .end local v1    # "h":I
    .end local v4    # "params":Landroid/widget/LinearLayout$LayoutParams;
    .end local v5    # "w":I
    :cond_6
    invoke-virtual {p0, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getDp(I)I

    move-result v0

    goto :goto_3

    .restart local v0    # "am":I
    :cond_7
    move v7, v2

    .line 1669
    goto :goto_4

    :cond_8
    move v8, v2

    goto :goto_5
.end method

.method public loadSizeMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    .locals 4

    .prologue
    .line 1911
    const-string v2, "pref_name_for_various_purpose"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1912
    .local v0, "pref":Landroid/content/SharedPreferences;
    const-string v2, "sizemode"

    const/4 v3, -0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1913
    .local v1, "x":I
    if-gez v1, :cond_0

    .line 1914
    const/4 v2, 0x0

    .line 1917
    :goto_0
    return-object v2

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    move-result-object v2

    aget-object v2, v2, v1

    goto :goto_0
.end method

.method public moveToCurrentPlaybackPage()V
    .locals 1

    .prologue
    .line 649
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPageChangeListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->moveToCurrentPlaybackPage()V

    .line 650
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 9
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, -0x1

    const/4 v0, 0x1

    const/4 v5, 0x0

    .line 1708
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    new-array v3, v0, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1709
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1710
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->AUTO_CHANNEL_SCAN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->ordinal()I

    move-result v1

    if-ne p1, v1, :cond_3

    .line 1711
    if-ne p2, v6, :cond_2

    .line 1728
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshChannelList()V

    .line 1736
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startPlayFromAndroidEvent()V

    .line 1763
    :cond_1
    :goto_1
    return-void

    .line 1731
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v0

    if-ne v0, v8, :cond_0

    .line 1732
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    .line 1733
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v7}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    goto :goto_0

    .line 1737
    :cond_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->SELECT_COUNTRY_TYPE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->ordinal()I

    move-result v1

    if-ne p1, v1, :cond_6

    .line 1738
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    new-array v0, v0, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v5

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v5

    invoke-static {v1, v2, v0}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1740
    if-ne p2, v6, :cond_4

    .line 1741
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpAutoChannelScanActivity()V

    goto :goto_1

    .line 1743
    :cond_4
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v0

    if-ne v0, v8, :cond_5

    .line 1744
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    .line 1745
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v7}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    .line 1747
    :cond_5
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startPlayFromAndroidEvent()V

    goto :goto_1

    .line 1750
    :cond_6
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->DETAIL_SETTINGS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->ordinal()I

    move-result v1

    if-ne p1, v1, :cond_1

    .line 1751
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    new-array v3, v0, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1753
    packed-switch p2, :pswitch_data_0

    .line 1761
    :goto_2
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x4

    :cond_7
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto/16 :goto_1

    .line 1755
    :pswitch_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-boolean v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkMode:Z

    if-nez v1, :cond_8

    .line 1756
    const/4 v1, 0x0

    invoke-virtual {p0, v5, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V

    goto :goto_2

    .line 1758
    :cond_8
    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V

    goto :goto_2

    .line 1753
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 1516
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1517
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getSelectedFragment()Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNFragment;

    .line 1518
    .local v1, "frag":Lkr/co/icube/baristar/ui/BNFragment;
    iget-object v2, v1, Lkr/co/icube/baristar/ui/BNFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v6}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    .line 1583
    .end local v1    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_0
    :goto_0
    return-void

    .line 1522
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1523
    :cond_3
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1524
    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->toggleScreenOrientation(Z)V

    goto :goto_0

    .line 1526
    :cond_4
    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setFullscreenPlayer(Z)V

    goto :goto_0

    .line 1530
    :cond_5
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 1531
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_6

    .line 1532
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v2

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setFileEdit(Z)V

    goto :goto_0

    .line 1534
    :cond_6
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v2

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelEdit(Z)V

    goto :goto_0

    .line 1537
    :cond_7
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 1539
    .local v0, "alertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 1540
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v2

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1545
    :goto_1
    const-string v2, "caption_exit_app"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1546
    const-string v2, "message_query_exit_app"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1547
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1548
    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 1549
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$6;

    invoke-direct {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1563
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$7;

    invoke-direct {v2, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$7;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1573
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1575
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1576
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_9

    .line 1577
    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto/16 :goto_0

    .line 1542
    :cond_8
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenWidth()I

    move-result v3

    const/4 v4, -0x2

    invoke-virtual {v2, v3, v4}, Landroid/view/Window;->setLayout(II)V

    goto :goto_1

    .line 1579
    :cond_9
    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto/16 :goto_0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 7
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    const/4 v6, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1602
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "onConfigurationChanged() Call"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1603
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1605
    const-string v2, "DEBUG"

    const-string v3, "onConfigurationChanged/requested orientation:%d"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getRequestedOrientation()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1607
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v3, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScreenOrientation(I)V

    .line 1609
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1611
    iget v2, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v6, :cond_1

    .line 1612
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1620
    :cond_0
    :goto_0
    iget v2, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v6, :cond_2

    :goto_1
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    .line 1622
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget v2, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->applyOrientationLayout(I)V

    .line 1623
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    iget v2, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->applyOrientationLayout(I)V

    .line 1632
    :goto_2
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "onConfigurationChanged() End"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1633
    return-void

    .line 1613
    :cond_1
    iget v2, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne v2, v0, :cond_0

    .line 1614
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    :cond_2
    move v0, v1

    .line 1620
    goto :goto_1

    .line 1627
    :cond_3
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->layoutLargeScreenByOrientation(I)V

    .line 1629
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v2

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->applyOrientationLayout(Z)V

    goto :goto_2
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 190
    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v7, "[%s]"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    new-instance v10, Ljava/lang/Throwable;

    invoke-direct {v10}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v10}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v10

    const/4 v11, 0x0

    aget-object v10, v10, v11

    invoke-virtual {v10}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 191
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 193
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v6

    sget-object v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v6, v7, :cond_1

    .line 194
    const-class v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->hasActivity(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 195
    const-string v6, "DEBUG"

    const-string v7, "PrepareActivity is not started... app will be closed"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 196
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->finish()V

    .line 342
    :cond_0
    :goto_0
    return-void

    .line 200
    :cond_1
    const-class v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->hasActivity(Ljava/lang/Class;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 201
    const-string v6, "DEBUG"

    const-string v7, "PrepareActivity is not started... app will be closed"

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->finish()V

    goto :goto_0

    .line 208
    :cond_2
    sput-object p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->currentInstance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 211
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    check-cast v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 212
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v6

    iput-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    .line 218
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engineHandler:Landroid/os/Handler;

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->registerEngineEventHandler(Landroid/os/Handler;)V

    .line 220
    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-direct {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    iput-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->deviceDetachHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    .line 221
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->deviceDetachHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->registerDisconnectionHandler(Lcom/valups/brengine/BREngine;)V

    .line 224
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 225
    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    .line 226
    const/4 v6, 0x1

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->requestWindowFeature(I)Z

    .line 227
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const/16 v7, 0x400

    const/16 v8, 0x400

    invoke-virtual {v6, v7, v8}, Landroid/view/Window;->setFlags(II)V

    .line 230
    :cond_3
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/view/Window;->setFormat(I)V

    .line 231
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    const v7, 0x201080

    invoke-virtual {v6, v7}, Landroid/view/Window;->addFlags(I)V

    .line 235
    const/4 v6, 0x3

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setVolumeControlStream(I)V

    .line 237
    const-string v6, "activity_root_fragment"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setContentView(I)V

    .line 238
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->registerActivityToFinishList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;)V

    .line 239
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->initLayout()V

    .line 241
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v6

    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->paddingTop:I

    .line 243
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 244
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setPortraitViewSize()V

    .line 271
    :goto_1
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x10

    if-lt v6, v7, :cond_4

    .line 272
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 274
    .local v0, "decorView":Landroid/view/View;
    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$3;

    invoke-direct {v6, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    .line 273
    invoke-virtual {v0, v6}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 296
    .end local v0    # "decorView":Landroid/view/View;
    :cond_4
    if-nez p1, :cond_5

    .line 297
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->startTivizenService()V

    .line 301
    :cond_5
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->loadLangCode(Landroid/content/Context;)I

    move-result v2

    .line 302
    .local v2, "langCode":I
    const-string v6, "DEBUG"

    const-string v7, "lang code : %d"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 303
    const/4 v6, -0x1

    if-eq v2, v6, :cond_6

    .line 304
    const/4 v6, 0x0

    invoke-virtual {p0, v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setMultiAudioCode(IZ)V

    .line 307
    :cond_6
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v7}, Lcom/valups/brengine/BREngine;->getHomeNetworkMode()Z

    move-result v7

    iput-boolean v7, v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkMode:Z

    .line 308
    const-string v6, "DEBUG"

    const-string v7, "isHomeNetworkMode: %s"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-boolean v10, v10, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkMode:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 309
    const-string v6, "DEBUG"

    const-string v7, "isIplugDevice: %s"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 311
    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;

    invoke-direct {v6, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    iput-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rcache:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;

    .line 322
    const-string v6, "DEBUG"

    const-string v7, "appDelegate.isRecodedFileOnly() : %s"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 324
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v6

    if-nez v6, :cond_0

    .line 325
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getEntireChannelList()Ljava/util/List;

    move-result-object v3

    .line 326
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 330
    .local v1, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v6

    check-cast v6, Lcom/valups/brengine/channellist/ISDBTChannelKey;

    iget v5, v6, Lcom/valups/brengine/channellist/ISDBTChannelKey;->channelNumber:I

    .line 336
    .local v5, "serviceId":I
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v6, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->requestEPGUpdate(I)V

    .line 338
    const-string v8, "DEBUG"

    const-string v9, "requestEPGUpdate/[%s] service id: %d, name: %s"

    const/4 v6, 0x3

    new-array v10, v6, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v6, "RADIO"

    :goto_3
    aput-object v6, v10, v11

    const/4 v6, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v10, v6

    const/4 v6, 0x2

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v6

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 247
    .end local v1    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v2    # "langCode":I
    .end local v3    # "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v5    # "serviceId":I
    :cond_7
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    iget v6, v6, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->layoutLargeScreenByOrientation(I)V

    .line 249
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSavedOrientationMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    move-result-object v4

    .line 250
    .local v4, "mode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;
    if-eqz v4, :cond_8

    .line 251
    const/4 v6, 0x0

    invoke-virtual {p0, v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setOrientationMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;Z)V

    .line 254
    :cond_8
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    new-instance v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$2;

    invoke-direct {v7, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    iput-object v7, v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

    goto/16 :goto_1

    .line 338
    .end local v4    # "mode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;
    .restart local v1    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .restart local v2    # "langCode":I
    .restart local v3    # "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .restart local v5    # "serviceId":I
    :cond_9
    const-string v6, "VIDEO"

    goto :goto_3
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 9
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/4 v8, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 776
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v6, "MENU: onCreateOptionsMenu."

    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 777
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 778
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result v2

    .line 780
    .local v2, "result":Z
    const-string v5, "caption_channel_scan"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v3, v3, v3, v5}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v5

    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    .line 781
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    const-string v6, "options_menu_scan_channels"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v5, v6}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 783
    const-string v5, "caption_option"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v3, v4, v3, v5}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v4

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    .line 784
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    const-string v5, "options_menu_settings"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v5}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 786
    const-string v4, ""

    invoke-interface {p1, v3, v8, v3, v4}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v4

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    .line 876
    .end local v2    # "result":Z
    :goto_0
    return v2

    .line 791
    :cond_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0xa

    if-le v5, v6, :cond_2

    .line 793
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "multiwindow_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 794
    const/4 v0, 0x0

    .line 795
    .local v0, "enabled":Z
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    if-eqz v5, :cond_1

    .line 797
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    invoke-interface {v5}, Landroid/view/MenuItem;->isEnabled()Z

    move-result v0

    .line 799
    :cond_1
    const-string v5, "menuitem_multiwindow"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    .line 800
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setMenuItemMultiWindowEnabled(Z)V

    .line 804
    .end local v0    # "enabled":Z
    :cond_2
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "overflow_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 805
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "volume_bar_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 809
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "size_mode_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 812
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_4

    .line 813
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "channel_edit_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 818
    :goto_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "screenmode_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 821
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "caption_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 824
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v5

    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v5, v6, :cond_7

    .line 825
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 827
    const-string v5, "menuitem_auto_sleep"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 828
    const-string v5, "menuitem_main_usb_mode"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 829
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v5, v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    const/16 v6, 0x138

    if-ne v5, v6, :cond_5

    .line 830
    const-string v5, "menuitem_power_off"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 858
    :goto_2
    const-string v5, "menuitem_background_playback"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 865
    const-string v5, "menuitem_home_network_mode"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 867
    .local v1, "item":Landroid/view/MenuItem;
    const-string v5, "DEBUG"

    const-string v6, "is HN mode: %s, HN mode supported: %s"

    new-array v7, v8, [Ljava/lang/Object;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-boolean v8, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkMode:Z

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v7, v3

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkModeSupportDevice()Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 872
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkModeSupportDevice()Z

    move-result v5

    if-eqz v5, :cond_3

    move v3, v4

    .line 874
    .local v3, "visible":Z
    :cond_3
    invoke-interface {v1, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    move v2, v4

    .line 876
    goto/16 :goto_0

    .line 815
    .end local v1    # "item":Landroid/view/MenuItem;
    .end local v3    # "visible":Z
    :cond_4
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v5

    const-string v6, "file_edit_menu"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getMenu(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    goto/16 :goto_1

    .line 832
    :cond_5
    const-string v5, "menuitem_power_off"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_2

    .line 835
    :cond_6
    const-string v5, "menuitem_auto_sleep"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 837
    const-string v5, "menuitem_main_usb_mode"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 842
    const-string v5, "menuitem_power_off"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto/16 :goto_2

    .line 845
    :cond_7
    const-string v5, "menuitem_auto_sleep"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 846
    const-string v5, "menuitem_main_usb_mode"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 847
    const-string v5, "menuitem_power_off"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto/16 :goto_2
.end method

.method protected onDestroy()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 461
    const-string v0, "DEBUG"

    const-string v1, "onDestroy"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 463
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    if-nez v0, :cond_0

    .line 464
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 465
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    .line 496
    :goto_0
    return-void

    .line 469
    :cond_0
    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopNotify(I)V

    .line 470
    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopNotify(I)V

    .line 472
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v1, 0x0

    iput-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

    .line 474
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    new-array v2, v5, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 475
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removePlayerEventHandler()V

    .line 476
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->unRegisterInfoReceiver()V

    .line 477
    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moveTaskToBack(Z)Z

    .line 478
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->unregisterActivityFromFinishList(Landroid/app/Activity;)V

    .line 480
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->deviceDetachHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->unregisterDisconnectionHandler(Lcom/valups/brengine/BREngine;)V

    .line 481
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->unregisterEngineEventHandler()V

    .line 483
    const-string v0, "DEBUG"

    const-string v1, "onDestroy/almost done"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 485
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->exitProgramNormally()V

    .line 486
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    goto :goto_0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 20
    .param p1, "item"    # Landroid/view/MenuItem;

    .prologue
    .line 1152
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-object/from16 v0, p0

    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1154
    invoke-interface/range {p1 .. p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v12

    .line 1155
    .local v12, "itemId":I
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "options item selected="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1157
    packed-switch v12, :pswitch_data_0

    .line 1188
    :goto_0
    const/16 v16, 0x0

    .line 1404
    :goto_1
    return v16

    .line 1160
    :pswitch_0
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpAutoChannelScanActivity()V

    goto :goto_0

    .line 1174
    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpSettingActivity()V

    goto :goto_0

    .line 1179
    :pswitch_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isRecording()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1180
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V

    goto :goto_0

    .line 1182
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelEditProc()V

    goto :goto_0

    .line 1192
    .end local v12    # "itemId":I
    :cond_1
    invoke-interface/range {p1 .. p1}, Landroid/view/MenuItem;->getGroupId()I

    move-result v10

    .line 1193
    .local v10, "groupId":I
    invoke-interface/range {p1 .. p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v12

    .line 1195
    .restart local v12    # "itemId":I
    const-string v2, "DEBUG"

    const-string v3, "group id : %d, item id : %d"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1197
    const-string v2, "audio_group"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v9

    .line 1198
    .local v9, "audioGroupId":I
    if-ne v10, v9, :cond_2

    .line 1200
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v12, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setMultiAudioCode(IZ)V

    .line 1201
    const/16 v16, 0x1

    goto :goto_1

    .line 1204
    :cond_2
    const-string v2, "menuitem_volume_bar"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_3

    .line 1205
    const-string v2, "audio"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/media/AudioManager;

    .line 1206
    .local v8, "am":Landroid/media/AudioManager;
    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v8, v2, v3, v4}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 1208
    const/16 v16, 0x1

    goto :goto_1

    .line 1210
    .end local v8    # "am":Landroid/media/AudioManager;
    :cond_3
    const-string v2, "menuitem_multiwindow"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_4

    .line 1211
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getVideoView()Landroid/view/View;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getLastVideoScreenWidthInNonFullScreenMode()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->moveVideoViewToHomeScreen(Landroid/view/View;I)V

    .line 1212
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moveTaskToBack(Z)Z

    .line 1214
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1216
    :cond_4
    const-string v2, "menuitem_multiaudio"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_8

    .line 1218
    const-string v2, "DEBUG"

    const-string v3, "menuitem_multiaudio"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1220
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->getMultiSoundLangInfo()Lcom/valups/brengine/multisound/MultiSoundLangInfo;

    move-result-object v14

    .line 1221
    .local v14, "msli":Lcom/valups/brengine/multisound/MultiSoundLangInfo;
    invoke-interface/range {p1 .. p1}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    move-result-object v17

    .line 1223
    .local v17, "sm":Landroid/view/SubMenu;
    move-object/from16 v0, v17

    invoke-interface {v0, v9}, Landroid/view/SubMenu;->removeGroup(I)V

    .line 1224
    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, v17

    invoke-interface {v0, v9, v2, v3}, Landroid/view/SubMenu;->setGroupCheckable(IZZ)V

    .line 1226
    if-eqz v14, :cond_5

    .line 1227
    iget-object v13, v14, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mLangCodeList:[I

    .line 1228
    .local v13, "list":[I
    const/4 v11, 0x0

    .local v11, "i":I
    :goto_2
    iget v2, v14, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mNumberOfLang:I

    if-lt v11, v2, :cond_6

    .line 1237
    .end local v11    # "i":I
    .end local v13    # "list":[I
    :cond_5
    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, v17

    invoke-interface {v0, v9, v2, v3}, Landroid/view/SubMenu;->setGroupCheckable(IZZ)V

    .line 1239
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1229
    .restart local v11    # "i":I
    .restart local v13    # "list":[I
    :cond_6
    aget v19, v13, v11

    .line 1230
    .local v19, "x":I
    invoke-static/range {v19 .. v19}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->getAudioEnc(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->getEncodeDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1231
    .local v15, "name":Ljava/lang/String;
    const/4 v2, 0x0

    const-string v3, "%s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v15, v4, v5

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, v17

    move/from16 v1, v19

    invoke-interface {v0, v9, v1, v2, v3}, Landroid/view/SubMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v18

    .line 1232
    .local v18, "smi":Landroid/view/MenuItem;
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->getMultiSoundLang()I

    move-result v2

    move/from16 v0, v19

    if-ne v0, v2, :cond_7

    .line 1233
    const/4 v2, 0x1

    move-object/from16 v0, v18

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1228
    :cond_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 1241
    .end local v11    # "i":I
    .end local v13    # "list":[I
    .end local v14    # "msli":Lcom/valups/brengine/multisound/MultiSoundLangInfo;
    .end local v15    # "name":Ljava/lang/String;
    .end local v17    # "sm":Landroid/view/SubMenu;
    .end local v18    # "smi":Landroid/view/MenuItem;
    .end local v19    # "x":I
    :cond_8
    const-string v2, "menuitem_sizemode"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_9

    .line 1242
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->toggleSizeMode()V

    .line 1243
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1244
    :cond_9
    const-string v2, "menuitem_scan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_a

    .line 1246
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpAutoChannelScanActivity()V

    .line 1247
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1257
    :cond_a
    const-string v2, "menuitem_channel_edit"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-eq v12, v2, :cond_b

    .line 1258
    const-string v2, "menuitem_file_edit"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_d

    .line 1259
    :cond_b
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isRecording()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1260
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V

    .line 1264
    :goto_3
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1262
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelEditProc()V

    goto :goto_3

    .line 1265
    :cond_d
    const-string v2, "menuitem_screenmode_landscape"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_e

    .line 1266
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->LANDSCAPE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setOrientationMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;Z)V

    .line 1267
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 1269
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1270
    :cond_e
    const-string v2, "menuitem_screenmode_portrait"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_f

    .line 1271
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->PORTRAIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setOrientationMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;Z)V

    .line 1272
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 1274
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1275
    :cond_f
    const-string v2, "menuitem_screenmode_auto"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_10

    .line 1276
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setOrientationMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;Z)V

    .line 1277
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 1279
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1280
    :cond_10
    const-string v2, "menuitem_caption_on"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_11

    .line 1281
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1282
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1283
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsCaptionEnable(Z)V

    .line 1284
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showCaptionView()V

    .line 1285
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 1286
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1287
    :cond_11
    const-string v2, "menuitem_caption_off"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_12

    .line 1288
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1289
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1290
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsCaptionEnable(Z)V

    .line 1291
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideCaptionView()V

    .line 1292
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 1293
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1294
    :cond_12
    const-string v2, "menuitem_background_playback"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_14

    .line 1295
    invoke-interface/range {p1 .. p1}, Landroid/view/MenuItem;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_13

    .line 1297
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "Background Playback OFF"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1298
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setBackgroundPlayMode(Z)V

    .line 1300
    const/4 v2, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setAllMultiWindowButtonsEnabled(Z)V

    .line 1312
    :goto_4
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1305
    :cond_13
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "Background Playback ON"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1306
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setBackgroundPlayMode(Z)V

    .line 1308
    const/4 v2, 0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setAllMultiWindowButtonsEnabled(Z)V

    goto :goto_4

    .line 1313
    :cond_14
    const-string v2, "menuitem_main_usb_mode"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_16

    .line 1314
    invoke-interface/range {p1 .. p1}, Landroid/view/MenuItem;->isChecked()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 1316
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "Device will be set USB MODE OFF"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1317
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setUsbMode(I)I

    .line 1318
    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1327
    :goto_5
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1322
    :cond_15
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "Device will be set USB MODE ON"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1323
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setUsbMode(I)I

    .line 1324
    const/4 v2, 0x1

    move-object/from16 v0, p1

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto :goto_5

    .line 1328
    :cond_16
    const-string v2, "menuitem_home_network_mode"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_18

    .line 1330
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-boolean v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHomeNetworkMode:Z

    if-nez v2, :cond_17

    .line 1331
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V

    .line 1335
    :goto_6
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1333
    :cond_17
    const/4 v2, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V

    goto :goto_6

    .line 1337
    :cond_18
    const-string v2, "menuitem_about"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_19

    .line 1342
    invoke-direct/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->showAboutDialog()V

    .line 1344
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1345
    :cond_19
    const-string v2, "menuitem_auto_sleep_5"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_1a

    .line 1348
    :try_start_0
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const/4 v3, 0x5

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    .line 1354
    :goto_7
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1355
    :cond_1a
    const-string v2, "menuitem_auto_sleep_10"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_1b

    .line 1358
    :try_start_1
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 1364
    :goto_8
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1365
    :cond_1b
    const-string v2, "menuitem_auto_sleep_30"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_1c

    .line 1368
    :try_start_2
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const/16 v3, 0x1e

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 1374
    :goto_9
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1375
    :cond_1c
    const-string v2, "menuitem_auto_sleep_60"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_1d

    .line 1378
    :try_start_3
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const/16 v3, 0x3c

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 1384
    :goto_a
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1385
    :cond_1d
    const-string v2, "menuitem_auto_sleep_never"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_1e

    .line 1388
    :try_start_4
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    const v3, 0x80520

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1394
    :goto_b
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1395
    :cond_1e
    const-string v2, "menuitem_power_off"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v12, v2, :cond_1f

    .line 1397
    invoke-direct/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->showPowerOffDialog()V

    .line 1399
    const/16 v16, 0x1

    goto/16 :goto_1

    .line 1401
    :cond_1f
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "menuitem selected with default"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1402
    invoke-super/range {p0 .. p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v16

    .line 1404
    .local v16, "res":Z
    goto/16 :goto_1

    .line 1390
    .end local v16    # "res":Z
    :catch_0
    move-exception v2

    goto :goto_b

    .line 1380
    :catch_1
    move-exception v2

    goto :goto_a

    .line 1370
    :catch_2
    move-exception v2

    goto :goto_9

    .line 1360
    :catch_3
    move-exception v2

    goto :goto_8

    .line 1350
    :catch_4
    move-exception v2

    goto/16 :goto_7

    .line 1157
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method protected onPause()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 452
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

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

    .line 453
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onPause()V

    .line 455
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->forceMediaScanToPhone(Landroid/content/Context;)V

    .line 456
    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 13
    .param p1, "menu"    # Landroid/view/Menu;

    .prologue
    const/16 v11, 0x138

    const/4 v12, 0x3

    const/4 v10, 0x0

    const/4 v9, 0x1

    .line 883
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v8

    if-nez v8, :cond_9

    .line 885
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v7

    .line 887
    .local v7, "result":Z
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v8

    if-nez v8, :cond_8

    .line 888
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1145
    .end local v7    # "result":Z
    :cond_0
    :goto_0
    return v10

    .line 891
    .restart local v7    # "result":Z
    :cond_1
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v8}, Lcom/valups/brengine/BREngine;->getNumOfScanData()I

    move-result v5

    .line 892
    .local v5, "num":I
    iget-object v11, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    if-lez v5, :cond_5

    const-string v8, "uid_caption_channels"

    :goto_1
    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {p0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v11, v8}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 894
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v8

    if-nez v8, :cond_7

    .line 895
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack()Z

    move-result v8

    if-nez v8, :cond_0

    .line 896
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 897
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 898
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 900
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 901
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 903
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v8

    if-ne v8, v12, :cond_2

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isPreparingPlay()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 904
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 906
    :cond_2
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v8

    if-ne v8, v12, :cond_6

    .line 907
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    const-string v11, "caption_delete_files"

    invoke-static {v11}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {p0, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8, v11}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 908
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    const-string v11, "options_menu_delete"

    invoke-static {v11}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v8, v11}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 909
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v8

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v8

    if-gtz v8, :cond_3

    .line 910
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 919
    :cond_3
    :goto_2
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .end local v5    # "num":I
    :cond_4
    :goto_3
    move v10, v7

    .line 950
    goto/16 :goto_0

    .line 892
    .restart local v5    # "num":I
    :cond_5
    const-string v8, "caption_channel_scan"

    goto/16 :goto_1

    .line 913
    :cond_6
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    const-string v11, "caption_show_hide"

    invoke-static {v11}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {p0, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8, v11}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 914
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    const-string v11, "options_menu_show_hide"

    invoke-static {v11}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v8, v11}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 915
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v11, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v11

    invoke-virtual {v8, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelListForEdit(I)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-gtz v8, :cond_3

    .line 916
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    goto :goto_2

    .line 927
    :cond_7
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 928
    sget-object v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v11, "FILE: Edit mode..."

    new-array v12, v10, [Ljava/lang/Object;

    invoke-static {v8, v11, v12}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 929
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 930
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 931
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 933
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 934
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 935
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_3

    .line 938
    .end local v5    # "num":I
    :cond_8
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v8

    if-nez v8, :cond_0

    .line 939
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 940
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuSettings:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 942
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    const-string v10, "caption_delete_files"

    invoke-static {v10}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {p0, v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 943
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    const-string v10, "options_menu_delete"

    invoke-static {v10}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v8, v10}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 944
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuEdit:Landroid/view/MenuItem;

    invoke-interface {v8, v9}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto/16 :goto_3

    .line 954
    .end local v7    # "result":Z
    :cond_9
    const/4 v3, 0x0

    .line 1004
    .local v3, "itm":Landroid/view/MenuItem;
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v1

    .line 1005
    .local v1, "isAirPlay":Z
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v2

    .line 1007
    .local v2, "isRecordOnly":Z
    const-string v8, "menuitem_scan"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1008
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v8

    if-nez v8, :cond_e

    if-nez v2, :cond_e

    move v8, v9

    :goto_4
    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 1009
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v8}, Lcom/valups/brengine/BREngine;->getNumOfScanData()I

    move-result v5

    .line 1010
    .restart local v5    # "num":I
    if-lez v5, :cond_f

    const-string v8, "uid_caption_channels"

    :goto_5
    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {p0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setTitle(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1011
    const-string v8, "menuitem_about"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1012
    if-eqz v2, :cond_10

    move v8, v10

    :goto_6
    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 1016
    const-string v8, "menuitem_background_playback"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1017
    invoke-interface {v3, v9}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 1020
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v8

    if-nez v8, :cond_11

    .line 1021
    const-string v8, "menuitem_auto_sleep"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1025
    :goto_7
    if-eqz v1, :cond_12

    if-nez v2, :cond_12

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v8, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    if-eq v8, v11, :cond_12

    move v8, v9

    :goto_8
    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 1026
    if-eqz v1, :cond_13

    if-nez v2, :cond_13

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v8, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    if-eq v8, v11, :cond_13

    move v8, v9

    :goto_9
    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 1028
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v8

    if-nez v8, :cond_a

    .line 1030
    const-string v8, "menuitem_main_usb_mode"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1031
    if-eqz v1, :cond_14

    if-nez v2, :cond_14

    move v8, v9

    :goto_a
    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 1032
    if-eqz v1, :cond_15

    if-nez v2, :cond_15

    move v8, v9

    :goto_b
    invoke-interface {v3, v8}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 1035
    :cond_a
    const-string v8, "menuitem_channel_edit"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 1036
    .local v4, "menuStrip":Landroid/view/MenuItem;
    if-eqz v4, :cond_b

    .line 1037
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack()Z

    move-result v8

    if-eqz v8, :cond_16

    move v8, v10

    :goto_c
    invoke-interface {v4, v8}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 1042
    :cond_b
    const-string v8, "menuitem_multiaudio"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    .line 1046
    const-string v8, "menuitem_sizemode"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v11

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getSizeMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    move-result-object v8

    sget-object v12, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->SCREEN_FIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    if-ne v8, v12, :cond_17

    const-string v8, "icon_aspect_fit_selector"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v8

    :goto_d
    invoke-interface {v11, v8}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 1049
    const-string v8, "menu_screenmode"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 1050
    const/4 v0, 0x0

    .line 1051
    .local v0, "iconId":I
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$ui$phone$RootFragmentActivity$SCREEN_ORIENTATION_MODE()[I

    move-result-object v8

    iget-object v11, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->orientationMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->ordinal()I

    move-result v11

    aget v8, v8, v11

    packed-switch v8, :pswitch_data_0

    .line 1068
    :goto_e
    invoke-interface {v3, v9}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1069
    invoke-interface {v4, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 1073
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isCaptionEnable()Z

    move-result v8

    if-eqz v8, :cond_18

    .line 1074
    const-string v8, "menuitem_caption_on"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1079
    :goto_f
    invoke-interface {v3, v9}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1082
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v8

    if-nez v8, :cond_c

    .line 1085
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v8

    invoke-virtual {v8}, Lcom/valups/brengine/BREngine;->getAutoShutdownTime()I

    move-result v8

    sparse-switch v8, :sswitch_data_0

    .line 1104
    const-string v8, "menuitem_auto_sleep_never"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1107
    :goto_10
    invoke-interface {v3, v9}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1111
    :cond_c
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v8

    if-nez v8, :cond_d

    .line 1113
    const-string v8, "menuitem_main_usb_mode"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 1114
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v8

    invoke-virtual {v8}, Lcom/valups/brengine/BREngine;->getUsbMode()I

    move-result v8

    if-ne v8, v9, :cond_19

    .line 1116
    sget-object v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v11, "Device currently USB MODE ON"

    new-array v12, v10, [Ljava/lang/Object;

    invoke-static {v8, v11, v12}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1117
    invoke-interface {v4, v9}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1128
    :cond_d
    :goto_11
    const-string v8, "menuitem_background_playback"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v4

    .line 1129
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getBackgroundPlayMode()Z

    move-result v8

    if-eqz v8, :cond_1a

    .line 1131
    invoke-interface {v4, v9}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1143
    :goto_12
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    move-result v6

    .local v6, "res":Z
    move v10, v6

    .line 1145
    goto/16 :goto_0

    .end local v0    # "iconId":I
    .end local v4    # "menuStrip":Landroid/view/MenuItem;
    .end local v5    # "num":I
    .end local v6    # "res":Z
    :cond_e
    move v8, v10

    .line 1008
    goto/16 :goto_4

    .line 1010
    .restart local v5    # "num":I
    :cond_f
    const-string v8, "caption_channel_scan"

    goto/16 :goto_5

    :cond_10
    move v8, v9

    .line 1012
    goto/16 :goto_6

    .line 1023
    :cond_11
    const-string v8, "menuitem_power_off"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    goto/16 :goto_7

    :cond_12
    move v8, v10

    .line 1025
    goto/16 :goto_8

    :cond_13
    move v8, v10

    .line 1026
    goto/16 :goto_9

    :cond_14
    move v8, v10

    .line 1031
    goto/16 :goto_a

    :cond_15
    move v8, v10

    .line 1032
    goto/16 :goto_b

    .restart local v4    # "menuStrip":Landroid/view/MenuItem;
    :cond_16
    move v8, v9

    .line 1037
    goto/16 :goto_c

    .line 1046
    :cond_17
    const-string v8, "icon_screen_fill_selector"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v8

    goto/16 :goto_d

    .line 1054
    .restart local v0    # "iconId":I
    :pswitch_0
    const-string v8, "menuitem_screenmode_landscape"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1055
    const-string v8, "icon_rotate_landscape"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    .line 1056
    goto/16 :goto_e

    .line 1059
    :pswitch_1
    const-string v8, "menuitem_screenmode_portrait"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1060
    const-string v8, "icon_rotate_portrait"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    .line 1061
    goto/16 :goto_e

    .line 1064
    :pswitch_2
    const-string v8, "menuitem_screenmode_auto"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1065
    const-string v8, "icon_rotate_auto"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    goto/16 :goto_e

    .line 1077
    :cond_18
    const-string v8, "menuitem_caption_off"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    goto/16 :goto_f

    .line 1088
    :sswitch_0
    const-string v8, "menuitem_auto_sleep_5"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1089
    goto/16 :goto_10

    .line 1092
    :sswitch_1
    const-string v8, "menuitem_auto_sleep_10"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1093
    goto/16 :goto_10

    .line 1096
    :sswitch_2
    const-string v8, "menuitem_auto_sleep_30"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1097
    goto/16 :goto_10

    .line 1100
    :sswitch_3
    const-string v8, "menuitem_auto_sleep_60"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1101
    goto/16 :goto_10

    .line 1121
    :cond_19
    sget-object v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v11, "Device currently USB MODE OFF"

    new-array v12, v10, [Ljava/lang/Object;

    invoke-static {v8, v11, v12}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1122
    invoke-interface {v4, v10}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_11

    .line 1135
    :cond_1a
    invoke-interface {v4, v10}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_12

    .line 1051
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch

    .line 1085
    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_0
        0xa -> :sswitch_1
        0x1e -> :sswitch_2
        0x3c -> :sswitch_3
    .end sparse-switch
.end method

.method protected onResume()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 422
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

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

    .line 423
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onResume()V

    .line 426
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isMoviePlayerFragmentOnCreateViewDone:Z

    if-eqz v0, :cond_0

    .line 431
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->doResume()V

    .line 434
    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 406
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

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

    .line 407
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onStart()V

    .line 410
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isMoviePlayerFragmentOnCreateViewDone:Z

    if-eqz v0, :cond_0

    .line 415
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->doStart()V

    .line 418
    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 438
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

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

    .line 439
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onStop()V

    .line 444
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getBackgroundPlayMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 445
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopPlayFromAndroidEvent()V

    .line 448
    :cond_0
    return-void
.end method

.method public openDialog(IZLjava/lang/Object;)V
    .locals 26
    .param p1, "id"    # I
    .param p2, "singleMode"    # Z
    .param p3, "arg"    # Ljava/lang/Object;

    .prologue
    .line 2005
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->createUncancelableThemeAlertDialog()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v6

    .line 2007
    .local v6, "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    packed-switch p1, :pswitch_data_0

    .line 2371
    :goto_0
    if-eqz p2, :cond_1

    .line 2372
    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->singleDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v4, :cond_0

    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->singleDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->isShowing()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2373
    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->singleDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 2374
    :cond_0
    move-object/from16 v0, p0

    iput-object v6, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->singleDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 2376
    :cond_1
    return-void

    .line 2010
    :pswitch_0
    const-string v4, "DEBUG"

    const-string v5, "engine.setScanAPList()"

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-static {v4, v5, v0}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2016
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopPlayFromAndroidEvent()V

    .line 2018
    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4}, Lcom/valups/brengine/BREngine;->setScanAPList()Z

    .line 2020
    const-string v4, "msg_ap_title"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 2023
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v5, "dlg_apsearching"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v5

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v4, v5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v20

    .line 2025
    .local v20, "view":Landroid/view/View;
    const-string v4, "circle_icon"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    .line 2026
    .local v13, "iv":Landroid/widget/ImageView;
    const/high16 v4, 0x7f040000

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v15

    .line 2027
    .local v15, "rotation":Landroid/view/animation/Animation;
    const/4 v4, -0x1

    invoke-virtual {v15, v4}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 2028
    invoke-virtual {v13, v15}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 2030
    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 2032
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->removeSubmitButton()V

    .line 2034
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$12;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$12;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2041
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .line 2046
    .end local v13    # "iv":Landroid/widget/ImageView;
    .end local v15    # "rotation":Landroid/view/animation/Animation;
    .end local v20    # "view":Landroid/view/View;
    :pswitch_1
    const-string v4, "msg_ap_title"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    move-object/from16 v14, p3

    .line 2047
    check-cast v14, Lcom/valups/brengine/TvnbAPList;

    .line 2049
    .local v14, "list":Lcom/valups/brengine/TvnbAPList;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v16

    .line 2051
    .local v16, "t":J
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v5, "dlg_aplist"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v5

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v4, v5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v20

    .line 2052
    .restart local v20    # "view":Landroid/view/View;
    const v4, 0x1020014

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v18

    check-cast v18, Landroid/widget/TextView;

    .line 2053
    .local v18, "tv":Landroid/widget/TextView;
    const-string v4, "msg_ap_found"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/16 v21, 0x0

    iget-object v0, v14, Lcom/valups/brengine/TvnbAPList;->apInfoList:Ljava/util/List;

    move-object/from16 v22, v0

    invoke-interface/range {v22 .. v22}, Ljava/util/List;->size()I

    move-result v22

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    aput-object v22, v5, v21

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2054
    const v4, 0x102000a

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ListView;

    .line 2055
    .local v8, "lv":Landroid/widget/ListView;
    const/4 v4, 0x1

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 2056
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;

    iget-object v5, v14, Lcom/valups/brengine/TvnbAPList;->apInfoList:Ljava/util/List;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v4, v0, v1, v5, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2058
    const-string v4, "DEBUG"

    const-string v5, "DLG_APLIST: %d ms."

    const/16 v21, 0x1

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    const/16 v22, 0x0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v24

    sub-long v24, v24, v16

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v23

    aput-object v23, v21, v22

    move-object/from16 v0, v21

    invoke-static {v4, v5, v0}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2060
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$13;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v8, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$13;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/widget/ListView;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 2076
    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 2078
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setEnabled(Z)V

    .line 2080
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6, v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Lcom/valups/brengine/TvnbAPList;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2102
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$15;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$15;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2109
    const-string v4, "DEBUG"

    const-string v5, "show dialog"

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    move-object/from16 v0, v21

    invoke-static {v4, v5, v0}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2110
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .end local v8    # "lv":Landroid/widget/ListView;
    .end local v14    # "list":Lcom/valups/brengine/TvnbAPList;
    .end local v16    # "t":J
    .end local v18    # "tv":Landroid/widget/TextView;
    .end local v20    # "view":Landroid/view/View;
    :pswitch_2
    move-object/from16 v12, p3

    .line 2115
    check-cast v12, Lcom/valups/brengine/TvnbAPInfo;

    .line 2117
    .local v12, "info":Lcom/valups/brengine/TvnbAPInfo;
    const-string v4, "msg_ap_title"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 2119
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v5, "dlg_appassword"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v5

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v4, v5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v20

    .line 2120
    .restart local v20    # "view":Landroid/view/View;
    const v4, 0x1020014

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v18

    check-cast v18, Landroid/widget/TextView;

    .line 2121
    .restart local v18    # "tv":Landroid/widget/TextView;
    const-string v4, "msg_ap_enter_pw"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/16 v21, 0x0

    iget-object v0, v12, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    move-object/from16 v22, v0

    aput-object v22, v5, v21

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2122
    const v4, 0x1020003

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/EditText;

    .line 2123
    .local v11, "et":Landroid/widget/EditText;
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v12, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lcom/valups/brengine/TvnbAPInfo;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2141
    const v4, 0x1020001

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/CheckBox;

    .line 2142
    .local v10, "cb":Landroid/widget/CheckBox;
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$17;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$17;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v10, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2150
    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 2152
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setEnabled(Z)V

    .line 2154
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$18;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$18;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Lcom/valups/brengine/TvnbAPInfo;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2175
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$19;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$19;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2181
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .end local v10    # "cb":Landroid/widget/CheckBox;
    .end local v11    # "et":Landroid/widget/EditText;
    .end local v12    # "info":Lcom/valups/brengine/TvnbAPInfo;
    .end local v18    # "tv":Landroid/widget/TextView;
    .end local v20    # "view":Landroid/view/View;
    :pswitch_3
    move-object/from16 v12, p3

    .line 2186
    check-cast v12, Lcom/valups/brengine/TvnbAPInfo;

    .line 2188
    .restart local v12    # "info":Lcom/valups/brengine/TvnbAPInfo;
    const-string v4, "msg_ap_title"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 2190
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v5, "dlg_apchmode"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v5

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v4, v5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v20

    .line 2192
    .restart local v20    # "view":Landroid/view/View;
    const v4, 0x1020014

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v18

    check-cast v18, Landroid/widget/TextView;

    .line 2193
    .restart local v18    # "tv":Landroid/widget/TextView;
    const-string v4, "msg_ap_sending_chmode"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/16 v21, 0x0

    iget-object v0, v12, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    move-object/from16 v22, v0

    aput-object v22, v5, v21

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, v18

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2195
    const-string v4, "circle_icon"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v0, v20

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    .line 2196
    .restart local v13    # "iv":Landroid/widget/ImageView;
    const/high16 v4, 0x7f040000

    move-object/from16 v0, p0

    invoke-static {v0, v4}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v15

    .line 2197
    .restart local v15    # "rotation":Landroid/view/animation/Animation;
    const/4 v4, -0x1

    invoke-virtual {v15, v4}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 2198
    invoke-virtual {v13, v15}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 2200
    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 2202
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->removeCancelButton()V

    .line 2203
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->removeSubmitButton()V

    .line 2205
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 2207
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$20;

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    invoke-direct {v4, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$20;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Ljava/lang/Object;)V

    .line 2212
    const-wide/16 v22, 0xbb8

    .line 2207
    move-object/from16 v0, v20

    move-wide/from16 v1, v22

    invoke-virtual {v0, v4, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_0

    .line 2218
    .end local v12    # "info":Lcom/valups/brengine/TvnbAPInfo;
    .end local v13    # "iv":Landroid/widget/ImageView;
    .end local v15    # "rotation":Landroid/view/animation/Animation;
    .end local v18    # "tv":Landroid/widget/TextView;
    .end local v20    # "view":Landroid/view/View;
    :pswitch_4
    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v5, 0x1

    iput-boolean v5, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isShownHomeNetworkDialog:Z

    move-object/from16 v12, p3

    .line 2220
    check-cast v12, Lcom/valups/brengine/TvnbAPInfo;

    .line 2222
    .restart local v12    # "info":Lcom/valups/brengine/TvnbAPInfo;
    const-string v4, "msg_ap_title"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 2223
    const-string v4, "msg_ap_almost_done"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/16 v21, 0x0

    iget-object v0, v12, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    move-object/from16 v22, v0

    aput-object v22, v5, v21

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 2225
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v4

    const-string v5, "msg_ap_close"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    move-object/from16 v0, p0

    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2226
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->removeCancelButton()V

    .line 2227
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$21;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$21;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2235
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .line 2240
    .end local v12    # "info":Lcom/valups/brengine/TvnbAPInfo;
    :pswitch_5
    const-string v4, "caption_channel_scan"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 2242
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v5, "dlg_channelscan_select"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v5

    const/16 v21, 0x0

    move-object/from16 v0, v21

    invoke-virtual {v4, v5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v19

    .line 2243
    .local v19, "v":Landroid/view/View;
    const-string v4, "group"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    move-object/from16 v0, v19

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioGroup;

    .line 2244
    .local v7, "group":Landroid/widget/RadioGroup;
    const v4, 0x102000a

    move-object/from16 v0, v19

    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ListView;

    .line 2246
    .restart local v8    # "lv":Landroid/widget/ListView;
    const/4 v4, 0x0

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setEnabled(Z)V

    .line 2248
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$22;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v8, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$22;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/widget/ListView;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v7, v4}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 2267
    const/4 v4, 0x1

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 2268
    move-object/from16 v0, p0

    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4}, Lcom/valups/brengine/BREngine;->getScanDataList()Ljava/util/List;

    move-result-object v9

    .line 2269
    .local v9, "list":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/scanlist/T1ScanDataInfo;>;"
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    invoke-direct {v4, v0, v1, v9, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2271
    invoke-virtual {v8}, Landroid/widget/ListView;->getCount()I

    move-result v4

    if-lez v4, :cond_2

    .line 2273
    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v8, v4, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 2276
    :cond_2
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$23;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$23;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v8, v4}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 2286
    move-object/from16 v0, v19

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 2288
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;

    move-object/from16 v5, p0

    invoke-direct/range {v4 .. v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Landroid/widget/RadioGroup;Landroid/widget/ListView;Ljava/util/List;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2337
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$25;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$25;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2344
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .line 2350
    .end local v7    # "group":Landroid/widget/RadioGroup;
    .end local v8    # "lv":Landroid/widget/ListView;
    .end local v9    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/scanlist/T1ScanDataInfo;>;"
    .end local v19    # "v":Landroid/view/View;
    :pswitch_6
    const-string v4, "msg_ap_title"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 2352
    const-string v4, "msg_ap_not_available"

    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 2354
    const/4 v4, 0x0

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 2356
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$26;

    move-object/from16 v0, p0

    invoke-direct {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$26;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v6, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 2363
    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .line 2007
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method public popUpAutoChannelScanActivity()V
    .locals 8

    .prologue
    const/4 v1, 0x0

    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 1411
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "[%s]"

    new-array v4, v5, [Ljava/lang/Object;

    new-instance v7, Ljava/lang/Throwable;

    invoke-direct {v7}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v7}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v7

    aget-object v7, v7, v2

    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v2

    invoke-static {v0, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1415
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const-string v3, "GB"

    invoke-virtual {v0, v3, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedCountryCode(Ljava/lang/String;Z)V

    .line 1416
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetManager(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    move-result-object v6

    .line 1417
    .local v6, "csManager":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetByDefault()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setPreviousCS(Ljava/lang/String;)V

    .line 1418
    const-string v0, "GB"

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->setCharacterSetByCountry(Ljava/lang/String;)V

    .line 1420
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1421
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-object v3, v1

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V

    .line 1425
    :goto_0
    return-void

    .line 1423
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpAutoChannelScanActivityProc()V

    goto :goto_0
.end method

.method public popUpAutoChannelScanActivityProc()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 1433
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    new-array v3, v5, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1435
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanChannelActivityPopup(Z)V

    .line 1436
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopPlayFromAndroidEvent()V

    .line 1439
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1440
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setOverlayInfoViewVisible()V

    .line 1443
    :cond_0
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 1444
    .local v0, "alertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    const-string v1, "caption_channel_scan"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1445
    const-string v1, "message_take_minutes"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1446
    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1447
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$4;

    invoke-direct {v1, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1455
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;

    invoke-direct {v1, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1463
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1464
    return-void
.end method

.method public popUpSelectCountryActivity()V
    .locals 7

    .prologue
    const/4 v1, 0x0

    const/4 v5, 0x1

    const/4 v2, 0x0

    .line 1469
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v3, "[%s]"

    new-array v4, v5, [Ljava/lang/Object;

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    aget-object v6, v6, v2

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v2

    invoke-static {v0, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1471
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1472
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-object v3, v1

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V

    .line 1477
    :goto_0
    return-void

    .line 1474
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpSelectCountryActivityProc()V

    goto :goto_0
.end method

.method public popUpSelectCountryActivityProc()V
    .locals 3

    .prologue
    .line 1480
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanChannelActivityPopup(Z)V

    .line 1481
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopPlayFromAndroidEvent()V

    .line 1484
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1485
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setOverlayInfoViewVisible()V

    .line 1488
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1489
    .local v0, "intent":Landroid/content/Intent;
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->SELECT_COUNTRY_TYPE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->ordinal()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1490
    return-void
.end method

.method public popUpSettingActivity()V
    .locals 2

    .prologue
    .line 1493
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1494
    .local v0, "intent":Landroid/content/Intent;
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->DETAIL_SETTINGS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;->ordinal()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1495
    return-void
.end method

.method public refreshActionBar()V
    .locals 1

    .prologue
    .line 1921
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1922
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->invalidateOptionsMenu()V

    .line 1923
    :cond_0
    return-void
.end method

.method public refreshChannelList()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 1689
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s] refresh channel list"

    new-array v2, v4, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v5

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1690
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedPlayType(I)V

    .line 1691
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTabType(I)V

    .line 1692
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    .line 1693
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setAirPlaymode(Z)V

    .line 1694
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->reloadData()V

    .line 1697
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 1698
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    .line 1701
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->reloadData()V

    .line 1702
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    .line 1703
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setChannelListFocusTop()V

    .line 1704
    return-void
.end method

.method public reloadData()V
    .locals 2

    .prologue
    .line 666
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getSelectedFragment()Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/ui/BNFragment;

    .line 667
    .local v0, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNFragment;->reloadData()V

    .line 668
    return-void
.end method

.method public removeChannelSwipeCallback()V
    .locals 1

    .prologue
    .line 645
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->channelSwipeViewPageChangeListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->removeChannelSwipeCallback()V

    .line 646
    return-void
.end method

.method public resumePlay()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 679
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 681
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v0

    .line 682
    .local v0, "chIndex":I
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startPlay(I)Z

    .line 683
    return-void
.end method

.method public saveSizeMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;)V
    .locals 3
    .param p1, "mode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    .prologue
    .line 1905
    const-string v1, "pref_name_for_various_purpose"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1906
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "sizemode"

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->ordinal()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1907
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1908
    return-void
.end method

.method public screenOrientationLandscape()V
    .locals 5

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 696
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    .line 698
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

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

    .line 699
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScreenOrientation(I)V

    .line 701
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    .line 702
    return-void
.end method

.method public screenOrientationPortrait()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 687
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    .line 689
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    new-array v2, v5, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 690
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScreenOrientation(I)V

    .line 691
    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    .line 692
    return-void
.end method

.method public setAllMultiWindowButtonsEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .prologue
    .line 754
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setOverlayMultiWindowBtnEnabled(Z)V

    .line 755
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setMenuItemMultiWindowEnabled(Z)V

    .line 756
    return-void
.end method

.method public setChannelListFocusTop()V
    .locals 1

    .prologue
    .line 675
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelListFocusTop()V

    .line 676
    return-void
.end method

.method public setFullscreenPlayer(Z)V
    .locals 4
    .param p1, "fullscreen"    # Z

    .prologue
    const/16 v1, 0x8

    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 710
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 711
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This method must be run in large screen."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 714
    :cond_0
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->fullscreen:Z

    .line 716
    if-eqz p1, :cond_1

    .line 717
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    .line 718
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 719
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 720
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 721
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->iplateView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 723
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    :goto_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->applyOrientationLayout(Z)V

    .line 742
    return-void

    .line 728
    :cond_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActionBar;->show()V

    .line 729
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->rootLayout:Landroid/widget/LinearLayout;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->paddingTop:I

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 730
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->playerAndIplate:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 731
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 732
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->iplateView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 734
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelShowingOSD()V

    .line 736
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->layoutLargeScreenByOrientation(I)V

    goto :goto_0
.end method

.method public setIsMoviePlayerFragmentOnCreateViewDone(Z)V
    .locals 0
    .param p1, "isDone"    # Z

    .prologue
    .line 346
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isMoviePlayerFragmentOnCreateViewDone:Z

    .line 347
    return-void
.end method

.method public setMenuItemMultiWindowEnabled(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .prologue
    .line 759
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    if-eqz v0, :cond_0

    .line 760
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 762
    if-eqz p1, :cond_1

    .line 763
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    const-string v1, "icon_multiwindow_on"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 769
    :cond_0
    :goto_0
    return-void

    .line 766
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuItemMultiWindow:Landroid/view/MenuItem;

    const-string v1, "icon_multiwindow_on_d"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0
.end method

.method public setMenuScanChannelsEnable()V
    .locals 2

    .prologue
    .line 120
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    invoke-interface {v0}, Landroid/view/MenuItem;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->menuScanChannels:Landroid/view/MenuItem;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 123
    :cond_0
    return-void
.end method

.method public setMultiAudioCode(IZ)V
    .locals 1
    .param p1, "code"    # I
    .param p2, "save"    # Z

    .prologue
    .line 1990
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, p1}, Lcom/valups/brengine/BREngine;->setMultiSoundLang(I)I

    .line 1991
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, p1}, Lcom/valups/brengine/BREngine;->setPreferMultiSoundLang(I)I

    .line 1993
    if-eqz p2, :cond_0

    .line 1994
    invoke-static {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->saveLangCode(Landroid/content/Context;I)V

    .line 1995
    :cond_0
    return-void
.end method

.method public setOrientationMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;Z)V
    .locals 3
    .param p1, "mode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;
    .param p2, "save"    # Z

    .prologue
    .line 1851
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->orientationMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    .line 1853
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$ui$phone$RootFragmentActivity$SCREEN_ORIENTATION_MODE()[I

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->orientationMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 1867
    :goto_0
    if-eqz p2, :cond_0

    .line 1868
    const-string v1, "pref_name_for_various_purpose"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1869
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "orienatationmode"

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$SCREEN_ORIENTATION_MODE;->ordinal()I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1870
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1872
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_0
    return-void

    .line 1855
    :pswitch_0
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 1858
    :pswitch_1
    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 1861
    :pswitch_2
    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 1853
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setPortraitViewSize()V
    .locals 5

    .prologue
    const/4 v4, -0x1

    .line 654
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getLandscapeScreenWidth()I

    move-result v2

    .line 655
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenHeight()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    .line 654
    invoke-direct {v0, v4, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 657
    .local v0, "param":Landroid/widget/LinearLayout$LayoutParams;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v1, v4, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 659
    .local v1, "param1":Landroid/widget/LinearLayout$LayoutParams;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->contentView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 661
    return-void
.end method

.method public setSystemBarVisibility(Z)V
    .locals 4
    .param p1, "visible"    # Z

    .prologue
    const/16 v3, 0x10

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1947
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1951
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v3, :cond_3

    .line 1952
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1987
    :cond_0
    :goto_0
    return-void

    .line 1959
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v2

    if-eqz v2, :cond_2

    if-nez p1, :cond_2

    const/4 v0, 0x6

    :cond_2
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setSystemUiVisibility(I)V

    goto :goto_0

    .line 1961
    :cond_3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xb

    if-lt v2, v3, :cond_0

    .line 1963
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v3

    if-eqz v3, :cond_4

    if-nez p1, :cond_4

    move v0, v1

    :cond_4
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setSystemUiVisibility(I)V

    goto :goto_0

    .line 1970
    :cond_5
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v3, :cond_7

    .line 1971
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1978
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v2

    if-eqz v2, :cond_6

    if-nez p1, :cond_6

    const/4 v0, 0x2

    :cond_6
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setSystemUiVisibility(I)V

    goto :goto_0

    .line 1980
    :cond_7
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0xe

    if-lt v2, v3, :cond_0

    .line 1983
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->moviePlayerView:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v3

    if-eqz v3, :cond_8

    if-nez p1, :cond_8

    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setSystemUiVisibility(I)V

    goto :goto_0

    :cond_8
    move v1, v0

    goto :goto_1
.end method

.method public showLocaleChange()V
    .locals 3

    .prologue
    .line 1586
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->getCurrentTopActivity()Landroid/app/Activity;

    move-result-object v1

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 1587
    .local v0, "alertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1588
    const-string v1, "caption_exit_app"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1589
    const-string v1, "LOCALE CHANGE"

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1590
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1591
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$8;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$8;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1597
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1598
    return-void
.end method

.method public startNotify(IILjava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "nid"    # I
    .param p2, "icon"    # I
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "text"    # Ljava/lang/String;

    .prologue
    const/4 v7, 0x0

    .line 1876
    const-string v2, "DEBUG"

    const-string v3, "[notify id: %d]"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1878
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1891
    :goto_0
    return-void

    .line 1882
    :cond_0
    new-instance v2, Landroid/support/v4/app/NotificationCompat$Builder;

    invoke-direct {v2, p0}, Landroid/support/v4/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    .line 1883
    invoke-virtual {v2, p3}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    invoke-virtual {v2, p4}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    invoke-virtual {v2, p2}, Landroid/support/v4/app/NotificationCompat$Builder;->setSmallIcon(I)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    .line 1884
    invoke-virtual {v2, v7}, Landroid/support/v4/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/support/v4/app/NotificationCompat$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 1886
    .local v1, "notification":Landroid/app/Notification;
    iget v2, v1, Landroid/app/Notification;->flags:I

    or-int/lit8 v2, v2, 0x20

    iput v2, v1, Landroid/app/Notification;->flags:I

    .line 1887
    iput-object v7, v1, Landroid/app/Notification;->tickerView:Landroid/widget/RemoteViews;

    .line 1889
    const-string v2, "notification"

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1890
    .local v0, "nm":Landroid/app/NotificationManager;
    invoke-virtual {v0, p1, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0
.end method

.method public startPlayFromAndroidEvent()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 520
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->getNumOfScanChannel()I

    move-result v0

    .line 521
    .local v0, "channelCount":I
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "number of scan channel: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 523
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFirstLoad:Z

    if-eqz v1, :cond_2

    .line 524
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFirstLoad:Z

    .line 525
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v1

    if-nez v1, :cond_1

    if-nez v0, :cond_1

    .line 526
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "start new channel scan"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 528
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpAutoChannelScanActivity()V

    .line 571
    :cond_0
    :goto_0
    return-void

    .line 534
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v1

    if-nez v1, :cond_2

    if-ltz v0, :cond_2

    .line 536
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mContentView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->reloadData()V

    .line 540
    :cond_2
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    .line 541
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    .line 542
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    .line 545
    :cond_3
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addPlayEventHandler()V

    .line 546
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 547
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setAirModeVisibility()V

    .line 548
    if-lez v0, :cond_0

    .line 550
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v1

    if-gez v1, :cond_4

    .line 554
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v2, "Setting currentChIndex to 0"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 555
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedPlayType(I)V

    .line 556
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTabType(I)V

    .line 557
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    .line 558
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setAirPlaymode(Z)V

    .line 562
    :cond_4
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v1

    const/4 v2, -0x1

    if-le v1, v2, :cond_0

    .line 563
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSwipeTune(Z)V

    .line 564
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startPlay(I)Z

    goto :goto_0

    .line 568
    :cond_5
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setFileModeVisibility()V

    .line 569
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setFileInitUI()V

    goto/16 :goto_0
.end method

.method public stopNotify(I)V
    .locals 4
    .param p1, "nid"    # I

    .prologue
    .line 1894
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1902
    :goto_0
    return-void

    .line 1898
    :cond_0
    const-string v1, "DEBUG"

    const-string v2, "stopNotification"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1900
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 1901
    .local v0, "nm":Landroid/app/NotificationManager;
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    goto :goto_0
.end method

.method public stopPlayFromAndroidEvent()V
    .locals 6

    .prologue
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 499
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 501
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 502
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-object v3, v1

    move v5, v4

    invoke-virtual/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V

    .line 511
    :goto_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removePlayerEventHandler()V

    .line 513
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 514
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    .line 515
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v2}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    .line 517
    :cond_0
    return-void

    .line 504
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineStop(Z)Z

    goto :goto_0

    .line 508
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->mMoviePlayerFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopRecordedFilePlay()V

    goto :goto_0
.end method

.method public toast(Ljava/lang/CharSequence;I)V
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;
    .param p2, "duration"    # I

    .prologue
    .line 2462
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2464
    return-void
.end method

.method public toggleScreenOrientation(Z)V
    .locals 5
    .param p1, "isAbnormal"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v4, 0x0

    .line 1499
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1500
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1501
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s] screen orientation=PORTRAIT"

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

    .line 1502
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->screenOrientationPortrait()V

    .line 1510
    :cond_0
    :goto_0
    return-void

    .line 1504
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v0

    if-ne v0, v2, :cond_0

    .line 1505
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s] screen orientation=LANDSCAPE"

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

    .line 1506
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->screenOrientationLandscape()V

    goto :goto_0
.end method
