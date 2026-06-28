.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "ChannelListFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;
    }
.end annotation


# static fields
.field private static final DEBUG_SORT:Z

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private channel_edit_cancel_text:Landroid/widget/TextView;

.field private channel_edit_ok_text:Landroid/widget/TextView;

.field private controller_file_only:Landroid/widget/RelativeLayout;

.field private edit_ok_cancel_area:Landroid/widget/LinearLayout;

.field private fileProgramList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
            ">;"
        }
    .end annotation
.end field

.field private fileTab:Landroid/widget/RelativeLayout;

.field private file_edit_complete_area:Landroid/widget/LinearLayout;

.field private file_edit_complete_text:Landroid/widget/TextView;

.field private file_select_tab_background:Landroid/widget/ImageView;

.field private isFileDeleteMode:Z

.field private mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

.field private mController:Landroid/widget/LinearLayout;

.field private mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

.field private mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private mRootView:Landroid/view/View;

.field private radioTab:Landroid/widget/RelativeLayout;

.field private radio_select_tab_background:Landroid/widget/ImageView;

.field private selectedChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

.field private tvTab:Landroid/widget/RelativeLayout;

.field private tv_select_tab_background:Landroid/widget/ImageView;

.field private txt_file:Landroid/widget/TextView;

.field private txt_file_recored_only:Landroid/widget/TextView;

.field private txt_radio:Landroid/widget/TextView;

.field private txt_tv:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 44
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    .line 48
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "TivizenAndroidPhoneConfiguration/debugsort.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    sput-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->DEBUG_SORT:Z

    .line 49
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 42
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->isFileDeleteMode:Z

    .line 42
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;
    .locals 1

    .prologue
    .line 73
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;
    .locals 1

    .prologue
    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    return-object v0
.end method

.method static synthetic access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_select_tab_background:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Ljava/util/List;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$12(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    return-object v0
.end method

.method static synthetic access$2()Z
    .locals 1

    .prologue
    .line 46
    sget-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->DEBUG_SORT:Z

    return v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 52
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$4()Ljava/lang/String;
    .locals 1

    .prologue
    .line 44
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    return-object v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Landroid/view/View;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Z
    .locals 1

    .prologue
    .line 67
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->isFileDeleteMode:Z

    return v0
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tv_select_tab_background:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radio_select_tab_background:Landroid/widget/ImageView;

    return-object v0
.end method


# virtual methods
.method public applyOrientationLayout(I)V
    .locals 2
    .param p1, "orientation"    # I

    .prologue
    .line 792
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 793
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 797
    :cond_0
    :goto_0
    return-void

    .line 794
    :cond_1
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 795
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public initLayout()V
    .locals 0

    .prologue
    .line 126
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->retrieveUIObjRefs()V

    .line 127
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->registerUIActionHandler()V

    .line 128
    return-void
.end method

.method public isAllHiddenChannels()Z
    .locals 2

    .prologue
    .line 599
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 604
    const/4 v1, 0x1

    :goto_1
    return v1

    .line 600
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden()Z

    move-result v1

    if-nez v1, :cond_1

    .line 601
    const/4 v1, 0x0

    goto :goto_1

    .line 599
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 111
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 112
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setRetainInstance(Z)V

    .line 113
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 83
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onCreate(Landroid/os/Bundle;)V

    .line 84
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 87
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 91
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 93
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 94
    const-string v0, "fragment_channel_list"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    .line 96
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 98
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 103
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->initLayout()V

    .line 104
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->prepareToLoad()V

    .line 106
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onResume()V
    .locals 0

    .prologue
    .line 122
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 123
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 117
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 118
    return-void
.end method

.method public prepareToLoad()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 695
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 697
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v0

    if-nez v0, :cond_1

    .line 698
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 699
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    .line 700
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsEpgBack(Z)V

    .line 701
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 716
    :goto_0
    return-void

    .line 705
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    goto :goto_0

    .line 708
    :cond_1
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    .line 711
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsEpgBack(Z)V

    .line 713
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 714
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file_recored_only:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray1"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0
.end method

.method public registerUIActionHandler()V
    .locals 2

    .prologue
    .line 210
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_tv:Landroid/widget/TextView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_radio:Landroid/widget/TextView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 228
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file:Landroid/widget/TextView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$3;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->channel_edit_ok_text:Landroid/widget/TextView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$4;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->channel_edit_cancel_text:Landroid/widget/TextView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$5;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_edit_complete_text:Landroid/widget/TextView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$6;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$7;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$7;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 332
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setDragStateChangedListener(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;)V

    .line 393
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->setOnAccessoryViewClickListener(Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;)V

    .line 408
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$10;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$10;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->setOnAccessoryViewClickListener(Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;)V

    .line 457
    return-void
.end method

.method public reloadData(I)V
    .locals 12
    .param p1, "selectedType"    # I

    .prologue
    const/4 v11, 0x3

    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 743
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    const-string v6, "[%s]"

    new-array v7, v10, [Ljava/lang/Object;

    new-instance v8, Ljava/lang/Throwable;

    invoke-direct {v8}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v8}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v8

    aget-object v8, v8, v9

    invoke-virtual {v8}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v9

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 744
    const/4 v0, 0x0

    .line 746
    .local v0, "chIndex":I
    if-ne p1, v11, :cond_2

    .line 748
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    if-nez v5, :cond_0

    .line 749
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    .line 753
    :goto_0
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v2

    .line 755
    .local v2, "fileList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v5

    if-lt v4, v5, :cond_1

    .line 760
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->setArrayList(Ljava/util/List;)V

    .line 761
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 762
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->reloadData()V

    .line 763
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTabType(I)V

    .line 764
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelSelect(I)V

    .line 765
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v0

    .line 780
    .end local v2    # "fileList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .end local v4    # "i":I
    :goto_2
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v5, v0, v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setItemChecked(IZ)V

    .line 783
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v5

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v6

    if-ne v5, v6, :cond_3

    .line 784
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v5, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    .line 788
    :goto_3
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 789
    return-void

    .line 751
    :cond_0
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    goto :goto_0

    .line 756
    .restart local v2    # "fileList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .restart local v4    # "i":I
    :cond_1
    invoke-virtual {v2, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v3

    .line 757
    .local v3, "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 755
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 767
    .end local v2    # "fileList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .end local v3    # "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .end local v4    # "i":I
    :cond_2
    const/4 v1, 0x0

    .line 768
    .local v1, "chList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTabType(I)V

    .line 769
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    .line 771
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v5, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 772
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelSelect(I)V

    .line 774
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 775
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->reloadData()V

    .line 776
    iput-boolean v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->isFileDeleteMode:Z

    .line 777
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v0

    goto :goto_2

    .line 786
    .end local v1    # "chList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    :cond_3
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v5, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    goto :goto_3
.end method

.method public retrieveUIObjRefs()V
    .locals 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x1

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/16 v4, 0x8

    .line 131
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "controller"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    .line 132
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 134
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "edit_ok_cancel_area"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->edit_ok_cancel_area:Landroid/widget/LinearLayout;

    .line 135
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->edit_ok_cancel_area:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 137
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "file_edit_complete_area"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_edit_complete_area:Landroid/widget/LinearLayout;

    .line 138
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_edit_complete_area:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 140
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "controller_file_only"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->controller_file_only:Landroid/widget/RelativeLayout;

    .line 141
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->controller_file_only:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 144
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "tv_tab"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tvTab:Landroid/widget/RelativeLayout;

    .line 145
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tvTab:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 146
    .local v0, "params":Landroid/widget/LinearLayout$LayoutParams;
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 147
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tvTab:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "txt_tv"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_tv:Landroid/widget/TextView;

    .line 150
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_tv:Landroid/widget/TextView;

    const-string v2, "caption_tv"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "tv_select_tab_background"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tv_select_tab_background:Landroid/widget/ImageView;

    .line 154
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "radio_tab"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radioTab:Landroid/widget/RelativeLayout;

    .line 155
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radioTab:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v4}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 157
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "txt_radio"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_radio:Landroid/widget/TextView;

    .line 158
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_radio:Landroid/widget/TextView;

    const-string v2, "caption_radio"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "radio_select_tab_background"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radio_select_tab_background:Landroid/widget/ImageView;

    .line 161
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "txt_file_recored_only"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file_recored_only:Landroid/widget/TextView;

    .line 162
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file_recored_only:Landroid/widget/TextView;

    const-string v2, "caption_file"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "file_tab"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileTab:Landroid/widget/RelativeLayout;

    .line 166
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileTab:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .end local v0    # "params":Landroid/widget/LinearLayout$LayoutParams;
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 167
    .restart local v0    # "params":Landroid/widget/LinearLayout$LayoutParams;
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 168
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileTab:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "txt_file"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file:Landroid/widget/TextView;

    .line 171
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file:Landroid/widget/TextView;

    const-string v2, "caption_file"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "file_select_tab_background"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_select_tab_background:Landroid/widget/ImageView;

    .line 174
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "channel_edit_ok_text"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->channel_edit_ok_text:Landroid/widget/TextView;

    .line 175
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "channel_edit_cancel_text"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->channel_edit_cancel_text:Landroid/widget/TextView;

    .line 176
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "file_edit_complete_text"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_edit_complete_text:Landroid/widget/TextView;

    .line 179
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mRootView:Landroid/view/View;

    const-string v2, "list_view"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    .line 180
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v1, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setItemsCanFocus(Z)V

    .line 181
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    const/high16 v2, 0x40000

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setDescendantFocusability(I)V

    .line 182
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v3, "cell_channel"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v1, p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;Landroid/content/Context;I)V

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    .line 185
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v3, "cell_file_rec"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v1, p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;Landroid/content/Context;I)V

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    .line 191
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 192
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->reloadData()V

    .line 193
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v1, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setChoiceMode(I)V

    .line 195
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 196
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->controller_file_only:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v5}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 197
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 199
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedPlayType(I)V

    .line 200
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTabType(I)V

    .line 202
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentFlIndex(I)V

    .line 205
    :cond_0
    return-void
.end method

.method public setChannelEdit(Z)V
    .locals 11
    .param p1, "val"    # Z

    .prologue
    const/4 v10, 0x1

    const/4 v9, 0x0

    .line 461
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->clearAnimation()V

    .line 463
    if-eqz p1, :cond_9

    .line 464
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->isAllHiddenChannels()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 465
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->showChannelEditFailDlg()V

    .line 537
    :goto_0
    return-void

    .line 468
    :cond_0
    const/4 v1, 0x0

    .line 469
    .local v1, "changeChIndex":Z
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannelListCheckIndex()I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_1

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannelListCheckIndex()I

    move-result v8

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 470
    const/4 v1, 0x1

    .line 472
    :cond_1
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7, v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveChannelListToEngine(Z)V

    .line 473
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->createChannelList()V

    .line 476
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v8

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v4

    .line 477
    .local v4, "channelListTabType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    const/4 v3, 0x0

    .line 478
    .local v3, "channelListPlayType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v7

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v8

    if-ne v7, v8, :cond_4

    .line 479
    move-object v3, v4

    .line 484
    :goto_1
    const/4 v6, -0x1

    .line 485
    .local v6, "seletedChannelIndex":I
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->selectedChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    if-eqz v7, :cond_2

    .line 486
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-lt v5, v7, :cond_5

    .line 494
    .end local v5    # "i":I
    :cond_2
    :goto_3
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v7, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 495
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 496
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->reloadData()V

    .line 498
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    .line 499
    if-gez v6, :cond_7

    .line 500
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v7, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    .line 505
    :goto_4
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->edit_ok_cancel_area:Landroid/widget/LinearLayout;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 506
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 507
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->controller_file_only:Landroid/widget/RelativeLayout;

    invoke-virtual {v7, v9}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 512
    :goto_5
    if-eqz v1, :cond_3

    .line 513
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    .line 514
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMoviePlayerFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v7

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v8

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startPlay(I)Z

    .line 534
    .end local v1    # "changeChIndex":Z
    .end local v3    # "channelListPlayType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v4    # "channelListTabType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v6    # "seletedChannelIndex":I
    :cond_3
    :goto_6
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setEditMode(Z)V

    .line 535
    invoke-virtual {p0, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setOrientationModeByEditMode(Z)V

    .line 536
    invoke-virtual {p0, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setEditModeComponentVisibleStatus(Z)V

    goto/16 :goto_0

    .line 481
    .restart local v1    # "changeChIndex":Z
    .restart local v3    # "channelListPlayType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .restart local v4    # "channelListTabType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    :cond_4
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v8

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v3

    goto :goto_1

    .line 487
    .restart local v5    # "i":I
    .restart local v6    # "seletedChannelIndex":I
    :cond_5
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->selectedChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 488
    move v6, v5

    .line 489
    goto :goto_3

    .line 486
    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 502
    .end local v5    # "i":I
    :cond_7
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v7, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    goto :goto_4

    .line 509
    :cond_8
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_5

    .line 518
    .end local v1    # "changeChIndex":Z
    .end local v3    # "channelListPlayType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v4    # "channelListTabType":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v6    # "seletedChannelIndex":I
    :cond_9
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v8

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v2

    .line 520
    .local v2, "channelList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v7, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 521
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 522
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->reloadData()V

    .line 523
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v0

    .line 524
    .local v0, "chIndex":I
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChannelListCheckIndex(I)V

    .line 526
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v7, v0, v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setItemChecked(IZ)V

    .line 527
    if-gez v0, :cond_a

    .line 528
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v7, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    goto :goto_6

    .line 530
    :cond_a
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v7, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    goto :goto_6
.end method

.method public setChannelEditMode()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 611
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setEditMode(Z)V

    .line 612
    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setOrientationModeByEditMode(Z)V

    .line 614
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v4

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->selectedChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 615
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelListForEdit(I)Ljava/util/List;

    move-result-object v1

    .line 616
    .local v1, "channelList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v4, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 617
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 618
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->reloadData()V

    .line 620
    const/4 v3, -0x1

    .line 622
    .local v3, "selectedChannelIndex":I
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->selectedChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    if-eqz v4, :cond_0

    .line 623
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 631
    .end local v2    # "i":I
    :cond_0
    :goto_1
    move v0, v3

    .line 632
    .local v0, "chIndex":I
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChannelListCheckIndex(I)V

    .line 633
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setItemChecked(IZ)V

    .line 634
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    .line 636
    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setEditModeComponentVisibleStatus(Z)V

    .line 637
    return-void

    .line 624
    .end local v0    # "chIndex":I
    .restart local v2    # "i":I
    :cond_1
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->selectedChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 625
    move v3, v2

    .line 626
    goto :goto_1

    .line 623
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public setChannelListFocusTop()V
    .locals 2

    .prologue
    .line 719
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 720
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    .line 722
    :cond_0
    return-void
.end method

.method public setChannelSelect(I)V
    .locals 3
    .param p1, "type"    # I

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x4

    .line 666
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 667
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tv_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 668
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radio_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 669
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 671
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_tv:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray1"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 672
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_radio:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray2"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 673
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray2"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 691
    :goto_0
    return-void

    .line 674
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 675
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tv_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 676
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radio_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 677
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 679
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_tv:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray2"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 680
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_radio:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray1"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 681
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray2"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 683
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->tv_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 684
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->radio_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 685
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_select_tab_background:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 687
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_tv:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray2"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 688
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_radio:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray2"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 689
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->txt_file:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "C_Gray1"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0
.end method

.method public setEditModeComponentVisibleStatus(Z)V
    .locals 5
    .param p1, "editMode"    # Z

    .prologue
    const/4 v4, 0x3

    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 565
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 566
    if-eqz p1, :cond_1

    .line 567
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "movie_player_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 573
    :cond_0
    :goto_0
    if-eqz p1, :cond_3

    .line 574
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v0

    if-ne v0, v4, :cond_2

    .line 575
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_edit_complete_area:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 576
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 577
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->controller_file_only:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 595
    :goto_1
    return-void

    .line 569
    :cond_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-string v1, "movie_player_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 579
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->edit_ok_cancel_area:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 580
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 583
    :cond_3
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v0

    if-ne v0, v4, :cond_5

    .line 584
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->file_edit_complete_area:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 585
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 586
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->controller_file_only:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_1

    .line 588
    :cond_4
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 591
    :cond_5
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->edit_ok_cancel_area:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 592
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mController:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1
.end method

.method public setFileEdit(Z)V
    .locals 5
    .param p1, "editMode"    # Z

    .prologue
    .line 541
    const-string v0, "DEBUG"

    const-string v1, "setFileEdit: %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 543
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setEditMode(Z)V

    .line 544
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setOrientationModeByEditMode(Z)V

    .line 546
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->isFileDeleteMode:Z

    .line 548
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setEditModeComponentVisibleStatus(Z)V

    .line 550
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->reloadData()V

    .line 551
    return-void
.end method

.method public setOrientationModeByEditMode(Z)V
    .locals 2
    .param p1, "editMode"    # Z

    .prologue
    .line 554
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 555
    if-eqz p1, :cond_1

    .line 556
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    .line 561
    :cond_0
    :goto_0
    return-void

    .line 557
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 558
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setRequestedOrientation(I)V

    goto :goto_0
.end method

.method public showChannelEditFailDlg()V
    .locals 3

    .prologue
    .line 640
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 641
    .local v0, "themeAlertDialog":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 642
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 643
    const-string v1, "caption_fail_ch_edit"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 644
    const-string v1, "message_ch_edit_failed"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 645
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$11;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$11;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 656
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$12;

    invoke-direct {v1, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$12;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 662
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 663
    return-void
.end method

.method public updateDisplay(I)V
    .locals 1
    .param p1, "selectedType"    # I

    .prologue
    .line 735
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 736
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->reloadData()V

    .line 740
    :goto_0
    return-void

    .line 738
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mChannelListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->reloadData()V

    goto :goto_0
.end method

.method public updateFileUiIndex()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 725
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 726
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 727
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->fileProgramList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->setArrayList(Ljava/util/List;)V

    .line 728
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 729
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mFileListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->reloadData()V

    .line 730
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->mListView:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelection(I)V

    .line 732
    :cond_0
    return-void
.end method
