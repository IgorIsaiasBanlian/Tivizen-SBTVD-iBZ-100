.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "UsbModeFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private engine:Lcom/valups/brengine/BREngine;

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

.field private mRootView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 19
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 17
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 64
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->retrieveUIObjRefs()V

    .line 65
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 47
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 48
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->setRetainInstance(Z)V

    .line 49
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->prepareToLoad()V

    .line 50
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .prologue
    .line 114
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    .line 115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 116
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 33
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 35
    const-string v0, "fragment_settings"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mRootView:Landroid/view/View;

    .line 36
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    .line 38
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 39
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 40
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->initLayout()V

    .line 42
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onResume()V
    .locals 1

    .prologue
    .line 59
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 60
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->updateDisplay()V

    .line 61
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 54
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 55
    return-void
.end method

.method public prepareToLoad()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    .line 89
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .local v1, "listData":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v3, "set_usb_mode"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 92
    .local v0, "countryArray":[Ljava/lang/String;
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 94
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

    invoke-virtual {v3, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;->setArrayList(Ljava/util/List;)V

    .line 95
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;->reloadData()V

    .line 97
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->getUsbMode()I

    move-result v2

    .line 99
    .local v2, "usbMode":I
    packed-switch v2, :pswitch_data_0

    .line 107
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v5, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 110
    :goto_0
    return-void

    .line 101
    :pswitch_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v4, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 104
    :pswitch_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3, v5, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    goto :goto_0

    .line 99
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public retrieveUIObjRefs()V
    .locals 3

    .prologue
    .line 68
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    .line 69
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    const-string v2, "cell_default_checkable"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 71
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$DefaultListAdapter;->reloadData()V

    .line 72
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 73
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 86
    return-void
.end method
