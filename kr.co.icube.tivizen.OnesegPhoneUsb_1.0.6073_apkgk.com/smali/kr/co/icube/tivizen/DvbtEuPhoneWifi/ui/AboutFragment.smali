.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "AboutFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private engine:Lcom/valups/brengine/BREngine;

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

.field private mRootView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 72
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->retrieveUIObjRefs()V

    .line 73
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->registerUIActionHandler()V

    .line 74
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 55
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 56
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->setRetainInstance(Z)V

    .line 57
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->prepareToLoad()V

    .line 58
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 141
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    .line 142
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 143
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 35
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 37
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    .line 38
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 40
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 41
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->setRequestedOrientation(I)V

    .line 44
    :cond_0
    const-string v0, "fragment_settings"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mRootView:Landroid/view/View;

    .line 46
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 48
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->initLayout()V

    .line 50
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 67
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 68
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 69
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 62
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 63
    return-void
.end method

.method public prepareToLoad()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 94
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 98
    .local v1, "listData":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;>;"
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->TAG:Ljava/lang/String;

    const-string v3, "Firmware version: ...1..."

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->shouldFirmwareVisible()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 101
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;

    const-string v2, "caption_firmware"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v3, v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->firmwareVersion:Ljava/lang/String;

    invoke-direct {v0, p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    .local v0, "cell":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->TAG:Ljava/lang/String;

    const-string v3, "Firmware version: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v5}, Lcom/valups/brengine/BREngine;->getFirmwareVersion()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 103
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    .end local v0    # "cell":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;
    :cond_0
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;

    const-string v2, "caption_app_ver"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAppVersionName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    .restart local v0    # "cell":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    if-eqz v1, :cond_1

    .line 134
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->setArrayList(Ljava/util/List;)V

    .line 135
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->reloadData()V

    .line 137
    :cond_1
    return-void
.end method

.method public registerUIActionHandler()V
    .locals 2

    .prologue
    .line 85
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 91
    return-void
.end method

.method public retrieveUIObjRefs()V
    .locals 3

    .prologue
    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListView:Landroid/widget/ListView;

    .line 78
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const-string v2, "cell_default"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 80
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->reloadData()V

    .line 81
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 82
    return-void
.end method
