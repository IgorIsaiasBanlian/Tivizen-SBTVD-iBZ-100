.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;
.super Lkr/co/icube/baristar/ui/BNFragmentActivity;
.source "SelectCountryActivity.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private backButton:Landroid/widget/ImageView;

.field private mCancelButton:Landroid/widget/Button;

.field private mSelectCountryFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

.field private mSubmitButton:Landroid/widget/Button;

.field private titleText:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSelectCountryFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method


# virtual methods
.method public enableSubmitButton(Z)V
    .locals 1
    .param p1, "bEnable"    # Z

    .prologue
    .line 135
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSubmitButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 136
    return-void
.end method

.method public finishActivity()V
    .locals 0

    .prologue
    .line 141
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->finish()V

    .line 142
    return-void
.end method

.method public initLayout()V
    .locals 5

    .prologue
    .line 62
    const-string v2, "title"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->titleText:Landroid/widget/TextView;

    .line 68
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->titleText:Landroid/widget/TextView;

    const-string v3, "caption_select_country"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->titleText:Landroid/widget/TextView;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 74
    const-string v2, "topbar_btn_back"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->backButton:Landroid/widget/ImageView;

    .line 75
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->backButton:Landroid/widget/ImageView;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$1;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->backButton:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 84
    const-string v2, "btn_submit"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSubmitButton:Landroid/widget/Button;

    .line 85
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSubmitButton:Landroid/widget/Button;

    const-string v3, "caption_ok"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 86
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSubmitButton:Landroid/widget/Button;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$2;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    const-string v2, "btn_cancel"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mCancelButton:Landroid/widget/Button;

    .line 94
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mCancelButton:Landroid/widget/Button;

    const-string v3, "caption_cancel"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mCancelButton:Landroid/widget/Button;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$3;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 105
    .local v0, "fragmentManager":Landroid/support/v4/app/FragmentManager;
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    .line 107
    .local v1, "fragmentTransaction":Landroid/support/v4/app/FragmentTransaction;
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;-><init>()V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSelectCountryFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    .line 109
    const-string v2, "content_view"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->mSelectCountryFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    const-class v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 110
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 112
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 113
    return-void
.end method

.method public onBackPressed()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 126
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->TAG:Ljava/lang/String;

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

    .line 127
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onBackPressed()V

    .line 128
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanChannelActivityPopup(Z)V

    .line 129
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 130
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v5, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->setResult(ILandroid/content/Intent;)V

    .line 131
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->finish()V

    .line 132
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, 0x1

    .line 35
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 37
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 39
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->setRequestedOrientation(I)V

    .line 42
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->requestWindowFeature(I)Z

    .line 45
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setFormat(I)V

    .line 46
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x201080

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 50
    const-string v0, "dialog_fullscreen"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->setContentView(I)V

    .line 51
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->registerActivityToFinishList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;)V

    .line 52
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->initLayout()V

    .line 53
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .prologue
    .line 119
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    .line 120
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->unregisterActivityFromFinishList(Landroid/app/Activity;)V

    .line 122
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 57
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onStart()V

    .line 58
    return-void
.end method
