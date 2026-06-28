.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "BackgroundPlayModeFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private engine:Lcom/valups/brengine/BREngine;

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

.field private mRootView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 20
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 70
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->retrieveUIObjRefs()V

    .line 71
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 53
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 54
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->setRetainInstance(Z)V

    .line 55
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->prepareToLoad()V

    .line 56
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 124
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    .line 125
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 126
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 34
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 36
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    .line 37
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 39
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 40
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->setRequestedOrientation(I)V

    .line 43
    :cond_0
    const-string v0, "fragment_settings"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mRootView:Landroid/view/View;

    .line 45
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 46
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->initLayout()V

    .line 48
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 65
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 66
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 67
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 60
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 61
    return-void
.end method

.method public prepareToLoad()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 102
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 104
    .local v2, "listData":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x2

    new-array v1, v3, [Ljava/lang/String;

    .line 105
    const-string v3, "caption_background_play_on"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v5

    .line 106
    const-string v3, "caption_background_play_off"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v4

    .line 109
    .local v1, "countryArray":[Ljava/lang/String;
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 111
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

    invoke-virtual {v3, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;->setArrayList(Ljava/util/List;)V

    .line 112
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;->reloadData()V

    .line 114
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getBackgroundPlayMode()Z

    move-result v0

    .line 116
    .local v0, "bBackgroundPlayMode":Z
    if-eqz v0, :cond_0

    .line 117
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v5, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 120
    :goto_0
    return-void

    .line 119
    :cond_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v4, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0
.end method

.method public retrieveUIObjRefs()V
    .locals 3

    .prologue
    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListView:Landroid/widget/ListView;

    .line 75
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const-string v2, "cell_default_checkable"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$DefaultListAdapter;->reloadData()V

    .line 78
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 99
    return-void
.end method
