.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "FileProgramDescriptionFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private engine:Lcom/valups/brengine/BREngine;

.field private fileProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

.field private mBackButton:Landroid/widget/ImageButton;

.field private mChannelNameLabel:Landroid/widget/TextView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private mProgramDescriptionLabel:Landroid/widget/TextView;

.field private mProgramNameLabel:Landroid/widget/TextView;

.field private mRootView:Landroid/view/View;

.field private targetRecFileIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 19
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0
    .param p1, "recFileIndex"    # I

    .prologue
    .line 51
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 52
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->targetRecFileIndex:I

    .line 53
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
    .locals 1

    .prologue
    .line 29
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    return-object v0
.end method


# virtual methods
.method public initLayout()V
    .locals 0

    .prologue
    .line 81
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->retrieveUIObjRefs()V

    .line 82
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->registerUIActionHandler()V

    .line 83
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 71
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 72
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->setRetainInstance(Z)V

    .line 73
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 57
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 59
    const-string v0, "fragment_file_epg_description"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mRootView:Landroid/view/View;

    .line 60
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 62
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 63
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 64
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->initLayout()V

    .line 65
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->prepareToLoad()V

    .line 66
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 77
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 78
    return-void
.end method

.method public prepareToLoad()V
    .locals 0

    .prologue
    .line 108
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->reloadData()V

    .line 109
    return-void
.end method

.method public registerUIActionHandler()V
    .locals 2

    .prologue
    .line 97
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mBackButton:Landroid/widget/ImageButton;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    return-void
.end method

.method public reloadData()V
    .locals 3

    .prologue
    .line 116
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    if-nez v1, :cond_1

    .line 126
    :cond_0
    :goto_0
    return-void

    .line 119
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->targetRecFileIndex:I

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFile(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 120
    .local v0, "fileDet":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-eqz v0, :cond_0

    .line 123
    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->fileProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 125
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->updateDisplay()V

    goto :goto_0
.end method

.method public retrieveUIObjRefs()V
    .locals 2

    .prologue
    .line 87
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_back"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mBackButton:Landroid/widget/ImageButton;

    .line 88
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mBackButton:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 91
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mRootView:Landroid/view/View;

    const-string v1, "channel_title"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mChannelNameLabel:Landroid/widget/TextView;

    .line 92
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mRootView:Landroid/view/View;

    const-string v1, "program_title"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mProgramNameLabel:Landroid/widget/TextView;

    .line 93
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mRootView:Landroid/view/View;

    const-string v1, "program_description"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mProgramDescriptionLabel:Landroid/widget/TextView;

    .line 94
    return-void
.end method

.method public updateDisplay()V
    .locals 5

    .prologue
    .line 129
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mChannelNameLabel:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mProgramDescriptionLabel:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 131
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->fileProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    if-eqz v3, :cond_3

    .line 132
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->fileProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v0

    .line 133
    .local v0, "chName":Ljava/lang/String;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->fileProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v2

    .line 134
    .local v2, "pgName":Ljava/lang/String;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->fileProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getDescription()Ljava/lang/String;

    move-result-object v1

    .line 136
    .local v1, "pgDesc":Ljava/lang/String;
    if-nez v0, :cond_0

    const-string v0, ""

    .line 137
    :cond_0
    if-nez v2, :cond_1

    const-string v2, ""

    .line 138
    :cond_1
    if-nez v1, :cond_2

    const-string v1, ""

    .line 140
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mChannelNameLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 141
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mProgramNameLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->mProgramDescriptionLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    .end local v0    # "chName":Ljava/lang/String;
    .end local v1    # "pgDesc":Ljava/lang/String;
    .end local v2    # "pgName":Ljava/lang/String;
    :cond_3
    return-void
.end method
