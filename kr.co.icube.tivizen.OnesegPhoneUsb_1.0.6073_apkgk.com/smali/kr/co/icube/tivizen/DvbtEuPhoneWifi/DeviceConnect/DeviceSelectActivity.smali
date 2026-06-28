.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;
.super Lkr/co/icube/baristar/ui/BNFragmentActivity;
.source "DeviceSelectActivity.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE:[I = null

.field private static final DLG_PASSWORD:I = 0x0

.field public static final GOTO_RECORDED_FILE_LIST:I = 0x7d1

.field public static final RESULT_REFRESH:I = 0x3e9

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private backButton:Landroid/widget/ImageView;

.field private btnOK:Landroid/widget/Button;

.field private btnRefresh:Landroid/widget/Button;

.field private mGotoFileListButton:Landroid/widget/Button;

.field private mRefreshButton:Landroid/widget/Button;

.field private mSubmitButton:Landroid/widget/Button;

.field private mWifiConnectionFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

.field private pgrRefresh:Landroid/widget/ProgressBar;

.field private selectedSSID:Ljava/lang/String;

.field private ssidList:Landroid/widget/ListView;

.field private titleText:Landroid/widget/TextView;

.field private wifiUtil:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;


# direct methods
.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE()[I
    .locals 3

    .prologue
    .line 48
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->EAP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->PSK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 49
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->TAG:Ljava/lang/String;

    .line 78
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 48
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;-><init>()V

    .line 55
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->selectedSSID:Ljava/lang/String;

    .line 76
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->wifiUtil:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    .line 48
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->wifiUtil:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 67
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/Button;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mGotoFileListButton:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 69
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->titleText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;
    .locals 1

    .prologue
    .line 66
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mWifiConnectionFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    return-object v0
.end method


# virtual methods
.method public convertToEncType(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;
    .locals 2
    .param p1, "secureType"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    .prologue
    .line 604
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$WifiUtil$SECURE_TYPE()[I

    move-result-object v0

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 616
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    :goto_0
    return-object v0

    .line 606
    :pswitch_0
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 608
    :pswitch_1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 611
    :pswitch_2
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WPA2:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    goto :goto_0

    .line 604
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public enableSubmitButton(Z)V
    .locals 1
    .param p1, "bEnable"    # Z

    .prologue
    .line 238
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mSubmitButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 239
    return-void
.end method

.method public finishActivity()V
    .locals 0

    .prologue
    .line 245
    return-void
.end method

.method public getSelectedSSID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->selectedSSID:Ljava/lang/String;

    return-object v0
.end method

.method public initLayout()V
    .locals 5

    .prologue
    .line 114
    const-string v2, "title"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->titleText:Landroid/widget/TextView;

    .line 115
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->titleText:Landroid/widget/TextView;

    const-string v3, "caption_choose_device"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->titleText:Landroid/widget/TextView;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    const-string v2, "topbar_btn_back"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->backButton:Landroid/widget/ImageView;

    .line 120
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->backButton:Landroid/widget/ImageView;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$1;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->backButton:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 129
    const-string v2, "btn_submit"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mSubmitButton:Landroid/widget/Button;

    .line 130
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mSubmitButton:Landroid/widget/Button;

    const-string v3, "caption_ok"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 131
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mSubmitButton:Landroid/widget/Button;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$2;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    const-string v2, "btn_cancel"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mRefreshButton:Landroid/widget/Button;

    .line 140
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mRefreshButton:Landroid/widget/Button;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 141
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mRefreshButton:Landroid/widget/Button;

    const-string v3, "caption_refresh"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 142
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mRefreshButton:Landroid/widget/Button;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$3;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    const-string v2, "btn_go_record_fileList"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mGotoFileListButton:Landroid/widget/Button;

    .line 151
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mGotoFileListButton:Landroid/widget/Button;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$4;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 169
    .local v0, "fragmentManager":Landroid/support/v4/app/FragmentManager;
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    .line 171
    .local v1, "fragmentTransaction":Landroid/support/v4/app/FragmentTransaction;
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    invoke-direct {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mWifiConnectionFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    .line 173
    const-string v2, "content_view"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->mWifiConnectionFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    const-class v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 174
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 176
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 177
    return-void
.end method

.method public onBackPressed()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 231
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->TAG:Ljava/lang/String;

    const-string v2, "%s"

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

    .line 232
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 233
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v5, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->setResult(ILandroid/content/Intent;)V

    .line 234
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->finish()V

    .line 235
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, 0x1

    .line 82
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 85
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 87
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 89
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->setRequestedOrientation(I)V

    .line 93
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->requestWindowFeature(I)Z

    .line 97
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setFormat(I)V

    .line 98
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x201080

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 106
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->registerActivityToFinishList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;)V

    .line 108
    const-string v0, "dialog_fullscreen"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->setContentView(I)V

    .line 109
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->initLayout()V

    .line 110
    return-void
.end method

.method public onDestroy()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 224
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->TAG:Ljava/lang/String;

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

    .line 225
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    .line 226
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->unregisterActivityFromFinishList(Landroid/app/Activity;)V

    .line 227
    return-void
.end method

.method public openDialog(ILjava/lang/Object;)V
    .locals 8
    .param p1, "id"    # I
    .param p2, "arg"    # Ljava/lang/Object;

    .prologue
    .line 528
    packed-switch p1, :pswitch_data_0

    .line 601
    :goto_0
    return-void

    :pswitch_0
    move-object v3, p2

    .line 531
    check-cast v3, Landroid/net/wifi/ScanResult;

    .line 533
    .local v3, "sr":Landroid/net/wifi/ScanResult;
    iget-object v5, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UI;->createThemeAlertDialog(Landroid/content/Context;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v1

    .line 535
    .local v1, "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v5

    const-string v6, "dlg_appassword"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 536
    .local v4, "view":Landroid/view/View;
    const v5, 0x1020003

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 537
    .local v2, "pw":Landroid/widget/EditText;
    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;

    invoke-direct {v5, p0, p2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;Ljava/lang/Object;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v2, v5}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 557
    const v5, 0x1020001

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 558
    .local v0, "cb":Landroid/widget/CheckBox;
    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$6;

    invoke-direct {v5, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 566
    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 568
    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 570
    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$7;

    invoke-direct {v5, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$7;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 584
    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$8;

    invoke-direct {v5, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$8;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 591
    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$9;

    invoke-direct {v5, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$9;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 598
    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto :goto_0

    .line 528
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public setOKBtnEnabled(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 192
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnOK:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 193
    return-void
.end method

.method public setOKButtonDisable()V
    .locals 2

    .prologue
    .line 211
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnOK:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 212
    return-void
.end method

.method public setOKButtonEnable()V
    .locals 2

    .prologue
    .line 207
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnOK:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 208
    return-void
.end method

.method public setOKButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 1
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 180
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnOK:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 181
    return-void
.end method

.method public setOnSSIDClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 1

    .prologue
    .line 188
    .local p1, "listener":Landroid/widget/AdapterView$OnItemClickListener;, "Landroid/widget/AdapterView$OnItemClickListener;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->ssidList:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 189
    return-void
.end method

.method public setRefreshBtnEnabled(Z)V
    .locals 4
    .param p1, "val"    # Z

    .prologue
    const/4 v2, 0x4

    const/4 v1, 0x0

    .line 197
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnRefresh:Landroid/widget/Button;

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 198
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->pgrRefresh:Landroid/widget/ProgressBar;

    if-eqz p1, :cond_1

    :goto_1
    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 199
    return-void

    :cond_0
    move v0, v2

    .line 197
    goto :goto_0

    :cond_1
    move v2, v1

    .line 198
    goto :goto_1
.end method

.method public setRefreshButtonDisable()V
    .locals 2

    .prologue
    .line 219
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnRefresh:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 220
    return-void
.end method

.method public setRefreshButtonEnable()V
    .locals 2

    .prologue
    .line 215
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnRefresh:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 216
    return-void
.end method

.method public setRefreshButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 1
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 184
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->btnRefresh:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    return-void
.end method
