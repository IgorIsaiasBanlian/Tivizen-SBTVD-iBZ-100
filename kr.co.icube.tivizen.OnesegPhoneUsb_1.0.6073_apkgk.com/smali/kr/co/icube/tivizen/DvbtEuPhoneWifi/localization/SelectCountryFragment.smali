.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "SelectCountryFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private mCountryListInfo:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

.field private mRootView:Landroid/view/View;

.field private previousCS:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 27
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    return-object v0
.end method

.method private selectDefaultCountry()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 118
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedCountryCode()Ljava/lang/String;

    move-result-object v0

    .line 120
    .local v0, "countryCode":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 121
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget-object v2, v2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    .line 123
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mCountryListInfo:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->getSelectedCountryIndex(Ljava/lang/String;)I

    move-result v1

    .line 134
    .local v1, "nSelectedCountry":I
    if-ltz v1, :cond_2

    .line 135
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setSelection(I)V

    .line 136
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2, v1, v6}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 137
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v2

    if-gez v2, :cond_1

    .line 138
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->TAG:Ljava/lang/String;

    const-string v3, "country is not selected."

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    :goto_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2, v1, v5}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 142
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-virtual {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->enableSubmitButton(Z)V

    .line 146
    :goto_1
    return-void

    .line 140
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v2}, Landroid/widget/ListView;->getSelectedView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/view/View;->setSelected(Z)V

    goto :goto_0

    .line 144
    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->enableSubmitButton(Z)V

    goto :goto_1
.end method

.method private setCharacterSet(Ljava/lang/String;)V
    .locals 3
    .param p1, "countryCode"    # Ljava/lang/String;

    .prologue
    .line 218
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetManager(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    move-result-object v0

    .line 219
    .local v0, "csManager":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetByDefault()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->previousCS:Ljava/lang/String;

    .line 220
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->previousCS:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setPreviousCS(Ljava/lang/String;)V

    .line 223
    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->setCharacterSetByCountry(Ljava/lang/String;)V

    .line 224
    return-void
.end method


# virtual methods
.method public getCheckedItemPosition()I
    .locals 1

    .prologue
    .line 149
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v0

    return v0
.end method

.method public initLayout()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 73
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    .line 75
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDescendantFocusability(I)V

    .line 77
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "cell_default_checkable"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    .line 78
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->reloadData()V

    .line 80
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 81
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->enableSubmitButton(Z)V

    .line 100
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 66
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 67
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->setRetainInstance(Z)V

    .line 69
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->prepareToLoad()V

    .line 70
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 54
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 56
    const-string v0, "fragment_default_list"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mRootView:Landroid/view/View;

    .line 57
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 59
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->initLayout()V

    .line 61
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public prepareToLoad()V
    .locals 3

    .prologue
    .line 103
    const-string v1, "country_name_code"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 105
    .local v0, "countryArray":[Ljava/lang/String;
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;-><init>(Lcom/valups/brengine/BREngine;[Ljava/lang/String;)V

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mCountryListInfo:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    .line 107
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mCountryListInfo:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->getCountryNameList()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->setArrayList(Ljava/util/List;)V

    .line 108
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->selectDefaultCountry()V

    .line 109
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->reloadData()V

    .line 110
    return-void
.end method

.method public submitButtonClicked()V
    .locals 9

    .prologue
    const/4 v8, 0x1

    .line 153
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v3}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v2

    .line 154
    .local v2, "selected":I
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->TAG:Ljava/lang/String;

    const-string v4, "selected country: %d"

    new-array v5, v8, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 155
    if-ltz v2, :cond_0

    .line 156
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mCountryListInfo:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    invoke-virtual {v3, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->getSelectedCountryCode(I)Ljava/lang/String;

    move-result-object v1

    .line 159
    .local v1, "countryCode":Ljava/lang/String;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, v1, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedCountryCode(Ljava/lang/String;Z)V

    .line 160
    invoke-direct {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->setCharacterSet(Ljava/lang/String;)V

    .line 172
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 173
    .local v0, "childIntent":Landroid/content/Intent;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    const/4 v4, -0x1

    invoke-virtual {v3, v4, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->setResult(ILandroid/content/Intent;)V

    .line 174
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->finish()V

    .line 177
    .end local v0    # "childIntent":Landroid/content/Intent;
    .end local v1    # "countryCode":Ljava/lang/String;
    :cond_0
    return-void
.end method
