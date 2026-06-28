.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;
.super Lkr/co/icube/baristar/ui/BNFragmentActivity;
.source "ChannelScanActivity.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# static fields
.field private static final PREF_KEY_SCAN_COUNT:Ljava/lang/String; = "extra_scan_count"

.field private static final PREF_NAME:Ljava/lang/String; = "pref_name_channelscan_"


# instance fields
.field private final TAG:Ljava/lang/String;

.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private mCancelButton:Landroid/widget/Button;

.field private mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

.field private mContentView:Landroid/widget/FrameLayout;

.field private mSubmitButton:Landroid/widget/Button;

.field private topBarBackButton:Landroid/widget/ImageView;

.field private topBarTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 17
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;-><init>()V

    .line 19
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->TAG:Ljava/lang/String;

    .line 17
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;)Landroid/widget/Button;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mCancelButton:Landroid/widget/Button;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    return-object v0
.end method


# virtual methods
.method public complete()V
    .locals 2

    .prologue
    .line 162
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mSubmitButton:Landroid/widget/Button;

    const-string v1, "caption_ok"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 163
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mCancelButton:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 164
    return-void
.end method

.method public finishActivity()V
    .locals 0

    .prologue
    .line 176
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->finish()V

    .line 177
    return-void
.end method

.method public getCurrentScanCount()I
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 193
    const-string v0, "pref_name_channelscan_"

    invoke-virtual {p0, v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "extra_scan_count"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNextScanCount(Z)I
    .locals 9
    .param p1, "update"    # Z

    .prologue
    const/4 v8, 0x0

    .line 198
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getCurrentScanCount()I

    move-result v0

    .line 199
    .local v0, "current":I
    add-int/lit8 v2, v0, 0x1

    .line 201
    .local v2, "next":I
    const-string v3, "DEBUG"

    const-string v4, "current:%d / next:%d"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v8

    const/4 v6, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    if-eqz p1, :cond_0

    .line 204
    const-string v3, "pref_name_channelscan_"

    invoke-virtual {p0, v3, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 205
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v3, "extra_scan_count"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 206
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 209
    .end local v1    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_0
    return v2
.end method

.method public initLayout()V
    .locals 0

    .prologue
    .line 70
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->retrieveUIObjRefs()V

    .line 71
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->registerUIActionHandler()V

    .line 72
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 168
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mCancelButton:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    .line 169
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->finishChannelScan()V

    .line 172
    :goto_0
    return-void

    .line 171
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelConfirmDialog()V

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 38
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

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

    .line 39
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 41
    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->requestWindowFeature(I)Z

    .line 42
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/Window;->setFormat(I)V

    .line 43
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x1000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 46
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 47
    const-string v0, "dialog_fullscreen"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->setContentView(I)V

    .line 49
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->registerActivityToFinishList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;)V

    .line 50
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->initLayout()V

    .line 51
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->prepareToLoad()V

    .line 52
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 155
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    .line 156
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanChannelActivityPopup(Z)V

    .line 157
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->unregisterActivityFromFinishList(Landroid/app/Activity;)V

    .line 159
    return-void
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 61
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onPause()V

    .line 62
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 56
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onStart()V

    .line 57
    return-void
.end method

.method public onStop()V
    .locals 0

    .prologue
    .line 66
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onStop()V

    .line 67
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 183
    const/4 v0, 0x4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 185
    const/4 v0, 0x1

    .line 189
    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public prepareToLoad()V
    .locals 0

    .prologue
    .line 149
    return-void
.end method

.method public registerUIActionHandler()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->TAG:Ljava/lang/String;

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

    .line 116
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mSubmitButton:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mCancelButton:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    return-void
.end method

.method public resetScanCount(I)V
    .locals 3
    .param p1, "count"    # I

    .prologue
    .line 213
    const-string v1, "pref_name_channelscan_"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 214
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "extra_scan_count"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 215
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 216
    return-void
.end method

.method public retrieveUIObjRefs()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 75
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->TAG:Ljava/lang/String;

    const-string v4, "[%s]"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    aget-object v6, v6, v7

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 76
    const-string v3, "title"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->topBarTitle:Landroid/widget/TextView;

    .line 77
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->topBarTitle:Landroid/widget/TextView;

    const-string v4, "caption_channel_scan"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->topBarTitle:Landroid/widget/TextView;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 80
    const-string v3, "topbar_btn_back"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->topBarBackButton:Landroid/widget/ImageView;

    .line 81
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->topBarBackButton:Landroid/widget/ImageView;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 83
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentView:Landroid/widget/FrameLayout;

    .line 84
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentView:Landroid/widget/FrameLayout;

    const/16 v4, 0x320

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    .line 86
    const-string v3, "btn_submit"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mSubmitButton:Landroid/widget/Button;

    .line 87
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mSubmitButton:Landroid/widget/Button;

    const-string v4, "caption_stop"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 88
    const-string v3, "btn_cancel"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mCancelButton:Landroid/widget/Button;

    .line 89
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mCancelButton:Landroid/widget/Button;

    const-string v4, "caption_cancel"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 95
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 101
    .local v0, "fm":Landroid/support/v4/app/FragmentManager;
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentById(I)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNFragment;

    .line 102
    .local v1, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-nez v1, :cond_0

    .line 103
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-direct {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    .line 105
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v2

    .line 107
    .local v2, "ft":Landroid/support/v4/app/FragmentTransaction;
    const-string v3, "content_view"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->mContentFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 108
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 110
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 112
    .end local v2    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_0
    return-void
.end method
