.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "DeviceSelectActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WiFiScanningFragment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$DefaultListAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

.field private mRootView:Landroid/view/View;

.field private noDeviceFoundText:Landroid/widget/TextView;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V
    .locals 1

    .prologue
    .line 247
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 249
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;
    .locals 1

    .prologue
    .line 253
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 256
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;
    .locals 1

    .prologue
    .line 247
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    return-object v0
.end method


# virtual methods
.method public getCheckedItemPosition()I
    .locals 1

    .prologue
    .line 406
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v0

    return v0
.end method

.method public gotoRecordedFileListButtonClicked()V
    .locals 3

    .prologue
    .line 437
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 438
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    const/16 v2, 0x7d1

    invoke-virtual {v1, v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->setResult(ILandroid/content/Intent;)V

    .line 439
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->finish()V

    .line 440
    return-void
.end method

.method public initLayout()V
    .locals 5

    .prologue
    .line 289
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    .line 290
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mRootView:Landroid/view/View;

    const-string v1, "no_device_found_text"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->noDeviceFoundText:Landroid/widget/TextView;

    .line 296
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    invoke-direct {v1, p0, v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 298
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 299
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 307
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->enableSubmitButton(Z)V

    .line 308
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 282
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 283
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->setRetainInstance(Z)V

    .line 285
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->prepareToLoad()V

    .line 286
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 270
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 272
    const-string v0, "fragment_default_list"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mRootView:Landroid/view/View;

    .line 273
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    .line 275
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->initLayout()V

    .line 277
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public prepareToLoad()V
    .locals 10

    .prologue
    const/16 v9, 0x8

    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 312
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 320
    .local v2, "listData":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$2;

    invoke-direct {v6, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;)V

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 331
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_0

    .line 335
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v5

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v5

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v5

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v5

    if-lez v5, :cond_1

    .line 336
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setVisibility(I)V

    .line 341
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-nez v5, :cond_4

    .line 342
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v5, v9}, Landroid/widget/ListView;->setVisibility(I)V

    .line 343
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->noDeviceFoundText:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 344
    sget-boolean v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFoundOthers:Z

    if-eqz v5, :cond_2

    .line 345
    const-string v0, "app_name_for_google"

    .line 356
    .local v0, "app_name_for_google":Ljava/lang/String;
    const-string v0, "app_name_brazil_for_google"

    .line 358
    const-string v5, "message_device_incompatibility"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v8

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 360
    .local v3, "message":Ljava/lang/String;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "caption_notice"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->noDeviceFoundText:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    .end local v0    # "app_name_for_google":Ljava/lang/String;
    .end local v3    # "message":Ljava/lang/String;
    :goto_2
    return-void

    .line 331
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/ScanResult;

    .line 332
    .local v4, "scanResult":Landroid/net/wifi/ScanResult;
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 338
    .end local v4    # "scanResult":Landroid/net/wifi/ScanResult;
    :cond_1
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/Button;

    move-result-object v5

    invoke-virtual {v5, v9}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 362
    :cond_2
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v5

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->hasEverPaired()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 363
    const-string v1, "properties_broadcast_standard"

    .line 369
    .local v1, "broadcastStandard":Ljava/lang/String;
    const-string v1, "properties_broadcast_standard_sbtvd"

    .line 371
    const-string v5, "message_tivizen_connection_failed"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v8

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 375
    .restart local v3    # "message":Ljava/lang/String;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "caption_notice"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->noDeviceFoundText:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 378
    .end local v1    # "broadcastStandard":Ljava/lang/String;
    .end local v3    # "message":Ljava/lang/String;
    :cond_3
    const-string v1, "properties_broadcast_standard"

    .line 384
    .restart local v1    # "broadcastStandard":Ljava/lang/String;
    const-string v1, "properties_broadcast_standard_sbtvd"

    .line 386
    const-string v5, "message_device_not_found"

    invoke-static {v5}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v8

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 390
    .restart local v3    # "message":Ljava/lang/String;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "caption_notice"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 391
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->noDeviceFoundText:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 394
    .end local v1    # "broadcastStandard":Ljava/lang/String;
    .end local v3    # "message":Ljava/lang/String;
    :cond_4
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v5, v8}, Landroid/widget/ListView;->setVisibility(I)V

    .line 395
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->noDeviceFoundText:Landroid/widget/TextView;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 400
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v5

    check-cast v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;

    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->setList(Ljava/util/List;)V

    goto/16 :goto_2
.end method

.method public refreshButtonClicked()V
    .locals 3

    .prologue
    .line 431
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 432
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    const/16 v2, 0x3e9

    invoke-virtual {v1, v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->setResult(ILandroid/content/Intent;)V

    .line 433
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->finish()V

    .line 434
    return-void
.end method

.method public submitButtonClicked()V
    .locals 8

    .prologue
    const/4 v7, -0x1

    .line 410
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v2

    .line 415
    .local v2, "position":I
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ScanResult;

    .line 416
    .local v3, "scanResult":Landroid/net/wifi/ScanResult;
    iget-object v4, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    sput-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->selectedSSID:Ljava/lang/String;

    .line 418
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v5

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    const-string v6, "wifi"

    invoke-virtual {v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiManager;

    iget-object v6, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->findWifiConfiguration(Landroid/net/wifi/WifiManager;Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 421
    .local v0, "config":Landroid/net/wifi/WifiConfiguration;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v4

    iget-object v5, v3, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->isSecure(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v5

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    const-string v6, "wifi"

    invoke-virtual {v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiManager;

    iget-object v6, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->findNetworkId(Landroid/net/wifi/WifiManager;Ljava/lang/String;)I

    move-result v4

    if-ne v4, v7, :cond_0

    .line 422
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->openDialog(ILjava/lang/Object;)V

    .line 428
    :goto_0
    return-void

    .line 424
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 425
    .local v1, "intent":Landroid/content/Intent;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-virtual {v4, v7, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->setResult(ILandroid/content/Intent;)V

    .line 426
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->finish()V

    goto :goto_0
.end method
