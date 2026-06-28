.class public Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;
.super Ljava/lang/Object;
.source "BNTabBarFragment.java"

# interfaces
.implements Landroid/widget/TabHost$OnTabChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/ui/BNTabBarFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TabManager"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$DummyTabFactory;,
        Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;,
        Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;
    }
.end annotation


# instance fields
.field private final mActivity:Landroid/support/v4/app/FragmentActivity;

.field private final mContainerId:I

.field public mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

.field private final mTabHost:Landroid/widget/TabHost;

.field private final mTabs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/FragmentActivity;Landroid/widget/TabHost;I)V
    .locals 1
    .param p1, "activity"    # Landroid/support/v4/app/FragmentActivity;
    .param p2, "tabHost"    # Landroid/widget/TabHost;
    .param p3, "containerId"    # I

    .prologue
    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabs:Ljava/util/Map;

    .line 120
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    .line 121
    iput-object p2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    .line 122
    iput p3, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mContainerId:I

    .line 124
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v0, p0}, Landroid/widget/TabHost;->setOnTabChangedListener(Landroid/widget/TabHost$OnTabChangeListener;)V

    .line 125
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;)Landroid/support/v4/app/FragmentActivity;
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    return-object v0
.end method


# virtual methods
.method public addTab(Landroid/widget/TabHost$TabSpec;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 6
    .param p1, "tabSpec"    # Landroid/widget/TabHost$TabSpec;
    .param p3, "args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/TabHost$TabSpec;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .prologue
    .line 129
    .local p2, "clss":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v4, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$DummyTabFactory;

    iget-object v5, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-direct {v4, v5}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$DummyTabFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v4}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    .line 130
    invoke-virtual {p1}, Landroid/widget/TabHost$TabSpec;->getTag()Ljava/lang/String;

    move-result-object v3

    .line 132
    .local v3, "tag":Ljava/lang/String;
    new-instance v2, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-direct {v2, v3, p2, p3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 137
    .local v2, "info":Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    invoke-static {v2, v4}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;Landroid/support/v4/app/Fragment;)V

    .line 138
    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/Fragment;->isDetached()Z

    move-result v4

    if-nez v4, :cond_0

    .line 140
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 141
    .local v0, "ft":Landroid/support/v4/app/FragmentTransaction;
    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/support/v4/app/FragmentTransaction;->detach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 142
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 145
    .end local v0    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_0
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabs:Ljava/util/Map;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4, p1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 148
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/TabWidget;->getChildCount()I

    move-result v4

    add-int/lit8 v1, v4, -0x1

    .line 149
    .local v1, "index":I
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    new-instance v5, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$1;

    invoke-direct {v5, p0, v3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$1;-><init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    return-void
.end method

.method public addTab(Landroid/widget/TabHost$TabSpec;Lkr/co/icube/baristar/ui/BNFragment;Landroid/os/Bundle;)V
    .locals 8
    .param p1, "tabSpec"    # Landroid/widget/TabHost$TabSpec;
    .param p2, "frag"    # Lkr/co/icube/baristar/ui/BNFragment;
    .param p3, "args"    # Landroid/os/Bundle;

    .prologue
    .line 161
    new-instance v4, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$DummyTabFactory;

    iget-object v5, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-direct {v4, v5}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$DummyTabFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v4}, Landroid/widget/TabHost$TabSpec;->setContent(Landroid/widget/TabHost$TabContentFactory;)Landroid/widget/TabHost$TabSpec;

    .line 162
    invoke-virtual {p1}, Landroid/widget/TabHost$TabSpec;->getTag()Ljava/lang/String;

    move-result-object v3

    .line 163
    .local v3, "tag":Ljava/lang/String;
    invoke-static {}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->access$0()Ljava/lang/String;

    move-result-object v4

    const-string v5, "tag=%s"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v3, v6, v7

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 165
    new-instance v2, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-direct {v2, v3, v4, p3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V

    .line 167
    .local v2, "info":Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    invoke-static {v2, v4}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;Landroid/support/v4/app/Fragment;)V

    .line 168
    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    if-nez v4, :cond_0

    .line 170
    invoke-static {v2, p2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;Landroid/support/v4/app/Fragment;)V

    .line 172
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 173
    .local v0, "ft":Landroid/support/v4/app/FragmentTransaction;
    iget v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mContainerId:I

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v5

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$2(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v5, v6}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 174
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 176
    .end local v0    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_0
    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/Fragment;->isDetached()Z

    move-result v4

    if-nez v4, :cond_1

    .line 178
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 179
    .restart local v0    # "ft":Landroid/support/v4/app/FragmentTransaction;
    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/support/v4/app/FragmentTransaction;->detach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 180
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 183
    .end local v0    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_1
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabs:Ljava/util/Map;

    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4, p1}, Landroid/widget/TabHost;->addTab(Landroid/widget/TabHost$TabSpec;)V

    .line 186
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/TabWidget;->getChildCount()I

    move-result v4

    add-int/lit8 v1, v4, -0x1

    .line 187
    .local v1, "index":I
    iget-object v4, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v4}, Landroid/widget/TabHost;->getTabWidget()Landroid/widget/TabWidget;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/widget/TabWidget;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    new-instance v5, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;

    invoke-direct {v5, p0, v3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;-><init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    return-void
.end method

.method public getSelectedFragment()Landroid/support/v4/app/Fragment;
    .locals 4

    .prologue
    .line 269
    const/4 v0, 0x0

    .line 270
    .local v0, "fragment":Landroid/support/v4/app/Fragment;
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    if-eqz v2, :cond_0

    .line 272
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 274
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    .line 275
    .local v1, "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    iget-object v2, v1, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 283
    .end local v1    # "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    :cond_0
    :goto_0
    return-object v0

    .line 279
    :cond_1
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    goto :goto_0
.end method

.method public getSelectedNavigationFragment()Landroid/support/v4/app/Fragment;
    .locals 4

    .prologue
    .line 288
    const/4 v0, 0x0

    .line 289
    .local v0, "fragment":Landroid/support/v4/app/Fragment;
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    if-eqz v2, :cond_0

    .line 291
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 293
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    .line 294
    .local v1, "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    move-object v0, v1

    .line 302
    .end local v1    # "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    :cond_0
    :goto_0
    return-object v0

    .line 298
    :cond_1
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    goto :goto_0
.end method

.method public onTabChanged(Ljava/lang/String;)V
    .locals 7
    .param p1, "tabId"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x0

    .line 220
    invoke-static {}, Lkr/co/icube/baristar/ui/BNTabBarFragment;->access$0()Ljava/lang/String;

    move-result-object v2

    const-string v3, "%s: tabId:%s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    const/4 v5, 0x1

    aput-object p1, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 222
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabs:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    .line 223
    .local v1, "newTab":Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    if-eq v2, v1, :cond_2

    .line 225
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 226
    .local v0, "ft":Landroid/support/v4/app/FragmentTransaction;
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    if-eqz v2, :cond_0

    .line 228
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 230
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentTransaction;->detach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 233
    :cond_0
    if-eqz v1, :cond_1

    .line 235
    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    if-nez v2, :cond_3

    .line 237
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mActivity:Landroid/support/v4/app/FragmentActivity;

    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$3(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$4(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/os/Bundle;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-static {v1, v2}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;Landroid/support/v4/app/Fragment;)V

    .line 238
    iget v2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mContainerId:I

    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v3

    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$2(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 246
    :cond_1
    :goto_0
    iput-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    .line 247
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 249
    new-instance v2, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;-><init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;)V

    new-array v3, v6, [Ljava/lang/Void;

    invoke-virtual {v2, v3}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 251
    .end local v0    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_2
    return-void

    .line 242
    .restart local v0    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_3
    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentTransaction;->attach(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_0
.end method

.method public onTabSelected(Ljava/lang/String;)V
    .locals 3
    .param p1, "tabId"    # Ljava/lang/String;

    .prologue
    .line 199
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1}, Landroid/widget/TabHost;->getCurrentTabTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 201
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 203
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mLastTab:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;

    invoke-static {v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/ui/BNNavigationFragment;

    .line 204
    .local v0, "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    iget-object v1, v0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v1

    if-lez v1, :cond_0

    .line 207
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popRootFragment(Z)V

    .line 215
    .end local v0    # "navigationFragment":Lkr/co/icube/baristar/ui/BNNavigationFragment;
    :cond_0
    :goto_0
    return-void

    .line 213
    :cond_1
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->mTabHost:Landroid/widget/TabHost;

    invoke-virtual {v1, p1}, Landroid/widget/TabHost;->setCurrentTabByTag(Ljava/lang/String;)V

    goto :goto_0
.end method
