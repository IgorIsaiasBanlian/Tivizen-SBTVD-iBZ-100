.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;
.super Lkr/co/icube/baristar/ui/BNFragmentActivity;
.source "SettingsActivity.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private mCancelButton:Landroid/widget/Button;

.field private mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

.field private mContentView:Landroid/widget/FrameLayout;

.field private mSubmitButton:Landroid/widget/Button;

.field private topBarBackButton:Landroid/widget/ImageView;

.field private topBarTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 18
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;-><init>()V

    .line 20
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->TAG:Ljava/lang/String;

    .line 18
    return-void
.end method


# virtual methods
.method public finishActivity()V
    .locals 0

    .prologue
    .line 190
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->finish()V

    .line 192
    return-void
.end method

.method public initLayout()V
    .locals 0

    .prologue
    .line 72
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->retrieveUIObjRefs()V

    .line 73
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->registerUIActionHandler()V

    .line 74
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .prologue
    .line 171
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    iget-object v1, v1, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 173
    .local v0, "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 174
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->onBackPressed()V

    .line 186
    :cond_0
    :goto_0
    return-void

    .line 175
    .restart local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 176
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;

    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;->onBackPressed()V

    goto :goto_0

    .line 177
    .restart local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 178
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->onBackPressed()V

    goto :goto_0

    .line 179
    .restart local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 180
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->onBackPressed()V

    goto :goto_0

    .line 181
    .restart local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 182
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->onBackPressed()V

    goto :goto_0

    .line 183
    .restart local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 184
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;

    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->onBackPressed()V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v1, 0x1

    .line 36
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 40
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->requestWindowFeature(I)Z

    .line 44
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setFormat(I)V

    .line 45
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x1000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 49
    const-string v0, "dialog_fullscreen"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->setContentView(I)V

    .line 51
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->registerActivityToFinishList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;)V

    .line 53
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->initLayout()V

    .line 54
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->prepareToLoad()V

    .line 55
    return-void
.end method

.method public onDestroy()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 59
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    .line 60
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->unregisterActivityFromFinishList(Landroid/app/Activity;)V

    .line 61
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->TAG:Ljava/lang/String;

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

    .line 63
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 67
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onStart()V

    .line 69
    return-void
.end method

.method public prepareToLoad()V
    .locals 0

    .prologue
    .line 143
    return-void
.end method

.method public registerUIActionHandler()V
    .locals 2

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarBackButton:Landroid/widget/ImageView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mSubmitButton:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    return-void
.end method

.method public retrieveUIObjRefs()V
    .locals 6

    .prologue
    const/16 v5, 0x8

    .line 77
    const-string v3, "title"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    .line 78
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v4, "caption_option"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 81
    const-string v3, "topbar_btn_back"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarBackButton:Landroid/widget/ImageView;

    .line 82
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarBackButton:Landroid/widget/ImageView;

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 83
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarBackButton:Landroid/widget/ImageView;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 85
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentView:Landroid/widget/FrameLayout;

    .line 86
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentView:Landroid/widget/FrameLayout;

    const/16 v4, 0xf0

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    .line 88
    const-string v3, "btn_submit"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mSubmitButton:Landroid/widget/Button;

    .line 89
    const-string v3, "btn_cancel"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mCancelButton:Landroid/widget/Button;

    .line 90
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mCancelButton:Landroid/widget/Button;

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setVisibility(I)V

    .line 96
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 102
    .local v0, "fm":Landroid/support/v4/app/FragmentManager;
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNFragment;

    .line 103
    .local v1, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-nez v1, :cond_0

    .line 104
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    .end local v1    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-direct {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;-><init>()V

    .line 105
    .restart local v1    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    new-instance v3, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-direct {v3}, Lkr/co/icube/baristar/ui/BNNavigationFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    .line 106
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v3, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->initRootFragment(Lkr/co/icube/baristar/ui/BNFragment;)V

    .line 108
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v2

    .line 110
    .local v2, "ft":Landroid/support/v4/app/FragmentTransaction;
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v5}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 111
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 113
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 115
    .end local v2    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_0
    return-void
.end method

.method public updateDisplay()V
    .locals 3

    .prologue
    .line 146
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    iget-object v1, v1, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v1

    if-nez v1, :cond_1

    .line 147
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarBackButton:Landroid/widget/ImageView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 151
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->mContentFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    iget-object v1, v1, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 153
    .local v0, "frag":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 154
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v2, "caption_option"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 167
    :cond_0
    :goto_1
    return-void

    .line 149
    .end local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarBackButton:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 155
    .restart local v0    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 156
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v2, "caption_auto_rotate"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 157
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 158
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v2, "caption_background_play"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 159
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 160
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v2, "caption_about"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 161
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 162
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v2, "caption_usb_mode"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 163
    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 164
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v2, "caption_auto_poweroff"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1
.end method
