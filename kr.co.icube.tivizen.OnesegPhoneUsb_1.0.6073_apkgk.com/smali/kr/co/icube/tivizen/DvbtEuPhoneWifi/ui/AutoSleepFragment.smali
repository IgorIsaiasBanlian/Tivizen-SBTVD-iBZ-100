.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "AutoSleepFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private engine:Lcom/valups/brengine/BREngine;

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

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

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 18
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 70
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->retrieveUIObjRefs()V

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

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->setRetainInstance(Z)V

    .line 55
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->prepareToLoad()V

    .line 56
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 138
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    .line 139
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 140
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
    const-string v0, "fragment_settings"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mRootView:Landroid/view/View;

    .line 37
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    .line 39
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 40
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 42
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 43
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->setRequestedOrientation(I)V

    .line 46
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->initLayout()V

    .line 48
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 65
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 66
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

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
    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 104
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .local v2, "listData":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v3, "option_auto_sleep"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 107
    .local v1, "countryArray":[Ljava/lang/String;
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 109
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

    invoke-virtual {v3, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;->setArrayList(Ljava/util/List;)V

    .line 110
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;->reloadData()V

    .line 112
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->getAutoShutdownTime()I

    move-result v0

    .line 114
    .local v0, "autoSleepOption":I
    sparse-switch v0, :sswitch_data_0

    .line 131
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v4, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 134
    :goto_0
    return-void

    .line 116
    :sswitch_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v4, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 119
    :sswitch_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v5, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 122
    :sswitch_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    const/4 v4, 0x2

    invoke-virtual {v3, v4, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 125
    :sswitch_3
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    const/4 v4, 0x3

    invoke-virtual {v3, v4, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 128
    :sswitch_4
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    const/4 v4, 0x4

    invoke-virtual {v3, v4, v5}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 114
    nop

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_0
        0xa -> :sswitch_1
        0x1e -> :sswitch_2
        0x3c -> :sswitch_3
        0x80520 -> :sswitch_4
    .end sparse-switch
.end method

.method public retrieveUIObjRefs()V
    .locals 3

    .prologue
    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    .line 75
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const-string v2, "cell_default_checkable"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$DefaultListAdapter;->reloadData()V

    .line 78
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 101
    return-void
.end method
