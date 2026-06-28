.class public Lkr/co/icube/baristar/ui/BNNavigationFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "BNNavigationFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String;


# instance fields
.field protected mRootView:Landroid/view/View;

.field public navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 18
    const-class v0, Lkr/co/icube/baristar/ui/BNTabBarFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 14
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 20
    new-instance v0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;-><init>(Lkr/co/icube/baristar/ui/BNNavigationFragment;)V

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    .line 14
    return-void
.end method


# virtual methods
.method public initLayout()V
    .locals 4

    .prologue
    .line 47
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 48
    .local v0, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-eqz v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    .line 52
    .local v1, "ft":Landroid/support/v4/app/FragmentTransaction;
    sget v2, Lkr/co/icube/baristar/R$id;->navigation_content:I

    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 53
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 55
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 57
    .end local v1    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_0
    return-void
.end method

.method public initRootFragment(Lkr/co/icube/baristar/ui/BNFragment;)V
    .locals 1
    .param p1, "frag"    # Lkr/co/icube/baristar/ui/BNFragment;

    .prologue
    .line 66
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v0, p1}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->addFragment(Lkr/co/icube/baristar/ui/BNFragment;)V

    .line 67
    iput-object p0, p1, Lkr/co/icube/baristar/ui/BNFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    .line 68
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 39
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 40
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->setRetainInstance(Z)V

    .line 42
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->prepareToLoad()V

    .line 43
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 28
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 29
    sget v0, Lkr/co/icube/baristar/R$layout;->fragment_navigation:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->mRootView:Landroid/view/View;

    .line 31
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->initLayout()V

    .line 33
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public popFragment(Z)V
    .locals 7
    .param p1, "animated"    # Z

    .prologue
    const/4 v6, 0x0

    .line 97
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v2

    if-lez v2, :cond_1

    .line 99
    sget-object v2, Lkr/co/icube/baristar/ui/BNNavigationFragment;->TAG:Ljava/lang/String;

    const-string v3, "%s: pop to fragment"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 101
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->removeLastFragment()V

    .line 103
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 104
    .local v0, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    .line 108
    .local v1, "ft":Landroid/support/v4/app/FragmentTransaction;
    if-eqz p1, :cond_0

    .line 109
    sget v2, Lkr/co/icube/baristar/R$anim;->push_right_in:I

    sget v3, Lkr/co/icube/baristar/R$anim;->push_right_out:I

    invoke-virtual {v1, v2, v3}, Landroid/support/v4/app/FragmentTransaction;->setCustomAnimations(II)Landroid/support/v4/app/FragmentTransaction;

    .line 110
    :cond_0
    sget v2, Lkr/co/icube/baristar/R$id;->navigation_content:I

    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 111
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 113
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 116
    .end local v0    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    .end local v1    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_1
    return-void
.end method

.method public popRootFragment(Z)V
    .locals 7
    .param p1, "animated"    # Z

    .prologue
    const/4 v6, 0x0

    .line 120
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v2

    if-lez v2, :cond_1

    .line 122
    sget-object v2, Lkr/co/icube/baristar/ui/BNNavigationFragment;->TAG:Ljava/lang/String;

    const-string v3, "%s: pop to fragment"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    :goto_0
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v2

    if-gtz v2, :cond_2

    .line 127
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 128
    .local v0, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-eqz v0, :cond_1

    .line 130
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    .line 132
    .local v1, "ft":Landroid/support/v4/app/FragmentTransaction;
    if-eqz p1, :cond_0

    .line 133
    sget v2, Lkr/co/icube/baristar/R$anim;->push_right_in:I

    sget v3, Lkr/co/icube/baristar/R$anim;->push_right_out:I

    invoke-virtual {v1, v2, v3}, Landroid/support/v4/app/FragmentTransaction;->setCustomAnimations(II)Landroid/support/v4/app/FragmentTransaction;

    .line 134
    :cond_0
    sget v2, Lkr/co/icube/baristar/R$id;->navigation_content:I

    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 135
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 137
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 140
    .end local v0    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    .end local v1    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_1
    return-void

    .line 125
    :cond_2
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->removeLastFragment()V

    goto :goto_0
.end method

.method public prepareToLoad()V
    .locals 0

    .prologue
    .line 62
    return-void
.end method

.method public pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V
    .locals 4
    .param p1, "frag"    # Lkr/co/icube/baristar/ui/BNFragment;
    .param p2, "animated"    # Z

    .prologue
    .line 72
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2, p1}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->addFragment(Lkr/co/icube/baristar/ui/BNFragment;)V

    .line 73
    iput-object p0, p1, Lkr/co/icube/baristar/ui/BNFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    .line 75
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v2

    if-lez v2, :cond_1

    .line 77
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment;->navigationGroup:Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;

    move-result-object v0

    .line 78
    .local v0, "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    if-eqz v0, :cond_1

    .line 80
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    .line 84
    .local v1, "ft":Landroid/support/v4/app/FragmentTransaction;
    if-eqz p2, :cond_0

    .line 85
    sget v2, Lkr/co/icube/baristar/R$anim;->push_left_in:I

    sget v3, Lkr/co/icube/baristar/R$anim;->push_left_out:I

    invoke-virtual {v1, v2, v3}, Landroid/support/v4/app/FragmentTransaction;->setCustomAnimations(II)Landroid/support/v4/app/FragmentTransaction;

    .line 86
    :cond_0
    sget v2, Lkr/co/icube/baristar/R$id;->navigation_content:I

    invoke-virtual {v0}, Lkr/co/icube/baristar/ui/BNFragment;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/support/v4/app/FragmentTransaction;->replace(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 87
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 90
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 93
    .end local v0    # "fragment":Lkr/co/icube/baristar/ui/BNFragment;
    .end local v1    # "ft":Landroid/support/v4/app/FragmentTransaction;
    :cond_1
    return-void
.end method
