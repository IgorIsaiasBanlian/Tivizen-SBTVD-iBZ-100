.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;
.super Lkr/co/icube/baristar/ui/BNTabBarFragment;
.source "MainFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private channelListFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 12
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 10
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;-><init>()V

    .line 13
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->channelListFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 10
    return-void
.end method


# virtual methods
.method public applyOrientationLayout(I)V
    .locals 2
    .param p1, "orientation"    # I

    .prologue
    .line 47
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 48
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 52
    :cond_0
    :goto_0
    return-void

    .line 49
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;
    .locals 1

    .prologue
    .line 16
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->channelListFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    return-object v0
.end method

.method public getSelectedFragment()Landroid/support/v4/app/Fragment;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->mTabManager:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->getSelectedFragment()Landroid/support/v4/app/Fragment;

    move-result-object v0

    return-object v0
.end method

.method public initLayout()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 21
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->initLayout()V

    .line 23
    const/4 v1, 0x0

    .line 24
    .local v1, "tabSpec":Landroid/widget/TabHost$TabSpec;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TabHost;->newTabSpec(Ljava/lang/String;)Landroid/widget/TabHost$TabSpec;

    move-result-object v2

    const-string v3, "Channel"

    invoke-virtual {v2, v3}, Landroid/widget/TabHost$TabSpec;->setIndicator(Ljava/lang/CharSequence;)Landroid/widget/TabHost$TabSpec;

    move-result-object v1

    .line 26
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;-><init>()V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->channelListFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 27
    new-instance v0, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-direct {v0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;-><init>()V

    .line 29
    .local v0, "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->channelListFragment:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-virtual {v0, v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->initRootFragment(Lkr/co/icube/baristar/ui/BNFragment;)V

    .line 30
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->mTabManager:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->addTab(Landroid/widget/TabHost$TabSpec;Lkr/co/icube/baristar/ui/BNFragment;Landroid/os/Bundle;)V

    .line 32
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->TAG:Ljava/lang/String;

    const-string v3, "[%s]"

    new-array v4, v7, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 33
    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->setHideDefaultTabBar(Z)V

    .line 34
    return-void
.end method

.method public reloadData()V
    .locals 1

    .prologue
    .line 38
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getSelectedFragment()Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/ui/BNFragment;

    .line 39
    .local v0, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNFragment;->reloadData()V

    .line 40
    return-void
.end method
