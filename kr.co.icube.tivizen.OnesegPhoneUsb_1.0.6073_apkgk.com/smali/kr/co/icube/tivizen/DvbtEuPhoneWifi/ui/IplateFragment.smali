.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "IplateFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private btn_IPlatePause:Landroid/widget/ImageButton;

.field private btn_IPlatePlay:Landroid/widget/ImageButton;

.field private btn_IPlateRec:Landroid/widget/ImageButton;

.field private btn_IPlateStop:Landroid/widget/ImageButton;

.field private engine:Lcom/valups/brengine/BREngine;

.field private globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private mRootView:Landroid/view/View;

.field private pgr_IPlateCurrEventProgress:Landroid/widget/ProgressBar;

.field private playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

.field private scr_IPlateInfoArea:Landroid/widget/ScrollView;

.field private seek_IPlateCurrFilePosition:Landroid/widget/SeekBar;

.field private text_IPlateChName:Landroid/widget/TextView;

.field private text_IPlateEndTime:Landroid/widget/TextView;

.field private text_IPlateProgram:Landroid/widget/TextView;

.field private text_IPlateStartTime:Landroid/widget/TextView;

.field private text_IPlateSynopsis:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 21
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 45
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

    .line 21
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/SeekBar;
    .locals 1

    .prologue
    .line 33
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->seek_IPlateCurrFilePosition:Landroid/widget/SeekBar;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 35
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlateRec:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 42
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateSynopsis:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 31
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateStartTime:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ProgressBar;
    .locals 1

    .prologue
    .line 32
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->pgr_IPlateCurrEventProgress:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateEndTime:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlateStop:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 37
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlatePlay:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlatePause:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateChName:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 41
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateProgram:Landroid/widget/TextView;

    return-object v0
.end method


# virtual methods
.method public initLayout()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 196
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_IPlateStartTime"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateStartTime:Landroid/widget/TextView;

    .line 197
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "pgr_IPlateCurrEventProgress"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->pgr_IPlateCurrEventProgress:Landroid/widget/ProgressBar;

    .line 198
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "seek_IPlateCurrFilePosition"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->seek_IPlateCurrFilePosition:Landroid/widget/SeekBar;

    .line 199
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_IPlateEndTime"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateEndTime:Landroid/widget/TextView;

    .line 201
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_IPlateRec"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlateRec:Landroid/widget/ImageButton;

    .line 202
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_IPlateStop"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlateStop:Landroid/widget/ImageButton;

    .line 203
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_IPlatePlay"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlatePlay:Landroid/widget/ImageButton;

    .line 204
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "btn_IPlatePause"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlatePause:Landroid/widget/ImageButton;

    .line 206
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "scr_IPlateInfoArea"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->scr_IPlateInfoArea:Landroid/widget/ScrollView;

    .line 207
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_IPlateChName"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateChName:Landroid/widget/TextView;

    .line 208
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_IPlateProgram"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateProgram:Landroid/widget/TextView;

    .line 209
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_IPlateSynopsis"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateSynopsis:Landroid/widget/TextView;

    .line 211
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->pgr_IPlateCurrEventProgress:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 212
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateChName:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateProgram:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->text_IPlateSynopsis:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlateRec:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 217
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlateRec:Landroid/widget/ImageButton;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlatePlay:Landroid/widget/ImageButton;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$3;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->btn_IPlatePause:Landroid/widget/ImageButton;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$4;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->seek_IPlateCurrFilePosition:Landroid/widget/SeekBar;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 254
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 180
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    .line 182
    const-string v0, "fragment_iplate"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    .line 183
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 185
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 186
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 188
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->initLayout()V

    .line 190
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->registerObserver(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;)V

    .line 192
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onDestroyView()V
    .locals 2

    .prologue
    .line 258
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onDestroyView()V

    .line 260
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->unregisterObserver(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;)V

    .line 261
    return-void
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 265
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onPause()V

    .line 266
    return-void
.end method

.method public onResume()V
    .locals 0

    .prologue
    .line 270
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 271
    return-void
.end method
