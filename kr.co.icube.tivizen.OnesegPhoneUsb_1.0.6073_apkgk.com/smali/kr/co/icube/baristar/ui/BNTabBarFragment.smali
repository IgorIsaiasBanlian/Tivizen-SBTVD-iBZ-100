.class public Lkr/co/icube/baristar/ui/BNTabBarFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "BNTabBarFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected mCurrentTab:I

.field protected mParentActivity:Lkr/co/icube/baristar/ui/BNFragmentActivity;

.field protected mRootView:Landroid/view/View;

.field protected mTabHost:Landroid/widget/TabHost;

.field protected mTabManager:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 28
    const-class v0, Lkr/co/icube/baristar/ui/BNTabBarFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 24
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .locals 1

    .prologue
    .line 28
    sget-object v0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public initLayout()V
    .locals 4

    .prologue
    .line 62
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mRootView:Landroid/view/View;

    const v1, 0x1020012

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TabHost;

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mTabHost:Landroid/widget/TabHost;

    .line 63
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0}, Landroid/widget/TabHost;->setup()V

    .line 65
    new-instance v0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mTabHost:Landroid/widget/TabHost;

    sget v3, Lkr/co/icube/baristar/R$id;->realtabcontent:I

    invoke-direct {v0, v1, v2, v3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;-><init>(Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;I)V

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mTabManager:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    .line 66
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 54
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 55
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->setRetainInstance(Z)V

    .line 57
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->prepareToLoad()V

    .line 58
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 42
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 44
    sget v0, Lkr/co/icube/baristar/R$layout;->fragment_tabbar:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mRootView:Landroid/view/View;

    .line 45
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/ui/BNFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mParentActivity:Lkr/co/icube/baristar/ui/BNFragmentActivity;

    .line 46
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->initLayout()V

    .line 48
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public prepareToLoad()V
    .locals 0

    .prologue
    .line 71
    return-void
.end method

.method public setHideDefaultTabBar(Z)V
    .locals 3
    .param p1, "bHidden"    # Z

    .prologue
    .line 308
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment;->mRootView:Landroid/view/View;

    const v2, 0x1020013

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 310
    .local v0, "tabBar":Landroid/view/View;
    if-nez p1, :cond_0

    .line 311
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 314
    :goto_0
    return-void

    .line 313
    :cond_0
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method
