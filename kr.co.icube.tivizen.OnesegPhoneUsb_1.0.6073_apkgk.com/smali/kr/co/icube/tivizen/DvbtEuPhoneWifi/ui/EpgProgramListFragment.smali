.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "EpgProgramListFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private channel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

.field private day_of_week:[Ljava/lang/String;

.field private engine:Lcom/valups/brengine/BREngine;

.field private lastDate:I

.field private mBackButton:Landroid/widget/ImageButton;

.field private mChannelNameLabel:Landroid/widget/TextView;

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private mProgramDateLabel:Landroid/widget/TextView;

.field private mRootView:Landroid/view/View;

.field private mScrollToTopButton:Landroid/widget/ImageButton;

.field private month_of_year:[Ljava/lang/String;

.field private targetChIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 22
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1
    .param p1, "chIndex"    # I

    .prologue
    .line 63
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->lastDate:I

    .line 64
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->targetChIndex:I

    .line 65
    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .locals 1

    .prologue
    .line 22
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mScrollToTopButton:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/ListView;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListView:Landroid/widget/ListView;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .locals 1

    .prologue
    .line 49
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->channel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)I
    .locals 1

    .prologue
    .line 47
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->lastDate:I

    return v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)[Ljava/lang/String;
    .locals 1

    .prologue
    .line 45
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->month_of_year:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)[Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->day_of_week:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 39
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mProgramDateLabel:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;I)V
    .locals 0

    .prologue
    .line 47
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->lastDate:I

    return-void
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 96
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->retrieveUIObjRefs()V

    .line 97
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->registerUIActionHandler()V

    .line 98
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 86
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 87
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->setRetainInstance(Z)V

    .line 88
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 69
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 71
    const-string v0, "fragment_epg_program_list"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    .line 72
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 75
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 76
    const-string v0, "day_of_week"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->day_of_week:[Ljava/lang/String;

    .line 77
    const-string v0, "month_of_year"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->month_of_year:[Ljava/lang/String;

    .line 78
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->targetChIndex:I

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getEpgList(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->channel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 79
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->initLayout()V

    .line 80
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->prepareToLoad()V

    .line 81
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 92
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 93
    return-void
.end method

.method public prepareToLoad()V
    .locals 0

    .prologue
    .line 185
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->reloadData()V

    .line 186
    return-void
.end method

.method public registerUIActionHandler()V
    .locals 2

    .prologue
    .line 124
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mBackButton:Landroid/widget/ImageButton;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mScrollToTopButton:Landroid/widget/ImageButton;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListView:Landroid/widget/ListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 182
    return-void
.end method

.method public reloadData()V
    .locals 5

    .prologue
    .line 193
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    if-nez v2, :cond_1

    .line 211
    :cond_0
    :goto_0
    return-void

    .line 196
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->targetChIndex:I

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgramList(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v0

    .line 197
    .local v0, "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->getList()Ljava/util/List;

    move-result-object v1

    .line 204
    .local v1, "listData":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;>;"
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->setArrayList(Ljava/util/List;)V

    .line 205
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->reloadData()V

    .line 207
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 208
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListView:Landroid/widget/ListView;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 210
    :cond_2
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->updateDisplay()V

    goto :goto_0
.end method

.method public retrieveUIObjRefs()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 102
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_back"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mBackButton:Landroid/widget/ImageButton;

    .line 103
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mBackButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 105
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_scroll_to_top"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mScrollToTopButton:Landroid/widget/ImageButton;

    .line 106
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mScrollToTopButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 109
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    const-string v1, "channel_title"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mChannelNameLabel:Landroid/widget/TextView;

    .line 112
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    const-string v1, "program_date"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mProgramDateLabel:Landroid/widget/TextView;

    .line 115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListView:Landroid/widget/ListView;

    .line 116
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "cell_epg_program"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    .line 117
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->reloadData()V

    .line 119
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mListView:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 121
    return-void
.end method

.method public updateDisplay()V
    .locals 10

    .prologue
    const/4 v9, 0x2

    const/4 v7, 0x0

    .line 214
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mChannelNameLabel:Landroid/widget/TextView;

    const-string v5, ""

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mProgramDateLabel:Landroid/widget/TextView;

    const-string v5, ""

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->channel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    if-eqz v4, :cond_0

    .line 217
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mChannelNameLabel:Landroid/widget/TextView;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->channel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->targetChIndex:I

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v3

    .line 220
    .local v3, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v3, :cond_0

    .line 221
    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    .line 222
    .local v0, "broadcastDate":Ljava/util/Date;
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "epg program list: broadcast date="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 224
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 225
    .local v1, "calendar":Ljava/util/Calendar;
    invoke-virtual {v1, v0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 227
    const-string v4, "%s %s | %s"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x5

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    const/4 v6, 0x1

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->month_of_year:[Ljava/lang/String;

    invoke-virtual {v1, v9}, Ljava/util/Calendar;->get(I)I

    move-result v8

    aget-object v7, v7, v8

    aput-object v7, v5, v6

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->day_of_week:[Ljava/lang/String;

    const/4 v7, 0x7

    invoke-virtual {v1, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    aget-object v6, v6, v7

    aput-object v6, v5, v9

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 228
    .local v2, "date":Ljava/lang/String;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->mProgramDateLabel:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    .end local v0    # "broadcastDate":Ljava/util/Date;
    .end local v1    # "calendar":Ljava/util/Calendar;
    .end local v2    # "date":Ljava/lang/String;
    .end local v3    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_0
    return-void
.end method
