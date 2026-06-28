.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "AutoChannelScanFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;
    }
.end annotation


# static fields
.field public static final DLG_SET_NAME:I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field public channeListData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation
.end field

.field private channelScanStatus:Landroid/widget/TextView;

.field private engine:Lcom/valups/brengine/BREngine;

.field public found:I

.field public handler:Landroid/os/Handler;

.field public isChannelInfoChanged:Z

.field public isClearStorage:Z

.field public isJustDone:Z

.field public isJustDoneNAgain:Z

.field private mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

.field private mListView:Landroid/widget/ListView;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

.field private mProgressBar:Landroid/widget/ProgressBar;

.field private mRootView:Landroid/view/View;

.field private mStatusLabel:Landroid/widget/TextView;

.field public nCurrentScanGroup:I

.field public nGroupChannel:I

.field public nScanFinished:I

.field public nTotalChannelCount:I

.field public preFound:I

.field private showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field private showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field private showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 46
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    .line 81
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 66
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    .line 67
    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nScanFinished:I

    .line 68
    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nGroupChannel:I

    .line 71
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isClearStorage:Z

    .line 72
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    .line 73
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isChannelInfoChanged:Z

    .line 74
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channeListData:Ljava/util/List;

    .line 87
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->handler:Landroid/os/Handler;

    .line 44
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Landroid/widget/ProgressBar;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mProgressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 56
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mStatusLabel:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 78
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 49
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    return-object v0
.end method

.method static synthetic access$4()Ljava/lang/String;
    .locals 1

    .prologue
    .line 46
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channelScanStatus:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;
    .locals 1

    .prologue
    .line 53
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 48
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V
    .locals 0

    .prologue
    .line 779
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->restoreCharacterSet()V

    return-void
.end method

.method private restoreCharacterSet()V
    .locals 4

    .prologue
    .line 780
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v2, "RESTORE RESTORE RESTORE CHARACTER SET !!!!!!!!!!!!!!!!!!!!!!!!!!!"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 781
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetManager(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    move-result-object v0

    .line 782
    .local v0, "csManager":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getPreviousCS()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->setCharacterSet(Ljava/lang/String;)V

    .line 784
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->restoreSelectedCountryCode()V

    .line 785
    return-void
.end method


# virtual methods
.method public doAutoChannelScanRoutine()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 457
    const/4 v2, 0x0

    .line 458
    .local v2, "retryCnt":I
    const/4 v1, 0x0

    .line 461
    .local v1, "info":Ljava/lang/String;
    :try_start_0
    iget-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isClearStorage:Z

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getEngineScanStringForBrazil(Z)Ljava/lang/String;

    move-result-object v1

    .line 473
    const-string v4, "DEBUG"

    const-string v5, "getEngineScanString/info:%s"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v1, v6, v7

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move v3, v2

    .line 474
    .end local v2    # "retryCnt":I
    .local v3, "retryCnt":I
    :goto_0
    add-int/lit8 v2, v3, 0x1

    .end local v3    # "retryCnt":I
    .restart local v2    # "retryCnt":I
    const/16 v4, 0xa

    if-ge v3, v4, :cond_0

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v1}, Lcom/valups/brengine/BREngine;->startScan(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 477
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanFlag(Z)V

    .line 483
    :goto_1
    return-void

    .line 475
    :cond_1
    const-wide/16 v4, 0x64

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v3, v2

    .end local v2    # "retryCnt":I
    .restart local v3    # "retryCnt":I
    goto :goto_0

    .line 479
    .end local v3    # "retryCnt":I
    .restart local v2    # "retryCnt":I
    :catch_0
    move-exception v0

    .line 480
    .local v0, "e":Ljava/lang/Exception;
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "error="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v8, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public finishChannelScan()V
    .locals 4

    .prologue
    .line 736
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v2, "@@ AUTO_CHANNEL_SCAN_RESULT SEND"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 737
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 738
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->setResult(ILandroid/content/Intent;)V

    .line 739
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->finish()V

    .line 740
    return-void
.end method

.method public finishChannelScanned()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 232
    const-string v2, "DEBUG"

    const-string v3, "finishChannelScanned"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 234
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mProgressBar:Landroid/widget/ProgressBar;

    const/16 v3, 0x64

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 237
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDeviceNotconnect()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 268
    :goto_0
    return-void

    .line 242
    :cond_0
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    if-nez v2, :cond_1

    .line 243
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanConfirmDialog()V

    goto :goto_0

    .line 248
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->complete()V

    .line 251
    const-string v2, "msg_chm_unknown"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    new-array v3, v6, [Ljava/lang/Object;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getNextScanCount(Z)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 253
    .local v1, "s":Ljava/lang/String;
    const-string v2, "DEBUG"

    const-string v3, "setFirstChannelScanName/auto save:%s"

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v1, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 255
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedCountryCode()Ljava/lang/String;

    move-result-object v0

    .line 265
    .local v0, "countyCode":Ljava/lang/String;
    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->setFirstChannelScanName(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public handleRescanCancel()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 487
    const-string v1, "DEBUG"

    const-string v2, "handleRescanCancel/isJustDone:%s/isJustDoneNAgain:%s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v5

    iget-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 489
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    if-eqz v1, :cond_0

    .line 490
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->resumeScan()Z

    .line 491
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    .line 514
    :goto_0
    return-void

    .line 495
    :cond_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->restoreCharacterSet()V

    .line 501
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    if-nez v1, :cond_1

    .line 502
    const-string v1, "DEBUG"

    const-string v2, "!isJustDone && !isJustDoneNAgain"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 503
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->rollbackDataStorage()Z

    .line 504
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 505
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v1, v5, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->setResult(ILandroid/content/Intent;)V

    .line 506
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 507
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->finish()V

    goto :goto_0

    .line 510
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_1
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    .line 511
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    .line 512
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isChannelInfoChanged:Z

    .line 513
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1, v6}, Lcom/valups/brengine/BREngine;->stopScan(Z)Z

    goto :goto_0
.end method

.method public initLayout()V
    .locals 0

    .prologue
    .line 344
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->retrieveUIObjRefs()V

    .line 345
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->registerUIActionHandler()V

    .line 346
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 296
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 297
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->setRetainInstance(Z)V

    .line 298
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 272
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 274
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    .line 275
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 277
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 278
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->setRequestedOrientation(I)V

    .line 281
    :cond_0
    const-string v0, "fragment_auto_channel_scan"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mRootView:Landroid/view/View;

    .line 283
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 286
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getIsMeron()Z

    .line 287
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    .line 289
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->initLayout()V

    .line 290
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->prepareToLoad()V

    .line 291
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onDestroyView()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x0

    .line 322
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v1, "%s"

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

    .line 323
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onDestroyView()V

    .line 324
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->removeEventHandler(Landroid/os/Handler;)V

    .line 326
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 328
    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 330
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v0, :cond_1

    .line 331
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 332
    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 334
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-eqz v0, :cond_2

    .line 335
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 336
    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 340
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanFlag(Z)V

    .line 341
    return-void
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 312
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onPause()V

    .line 313
    return-void
.end method

.method public onResume()V
    .locals 0

    .prologue
    .line 307
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 308
    return-void
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 302
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 303
    return-void
.end method

.method public onStop()V
    .locals 0

    .prologue
    .line 317
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStop()V

    .line 318
    return-void
.end method

.method public openDialog(ILjava/lang/Object;)V
    .locals 9
    .param p1, "id"    # I
    .param p2, "arg"    # Ljava/lang/Object;

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 789
    const-string v3, "DEBUG"

    const-string v4, "openDialog:%d"

    new-array v5, v8, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 791
    packed-switch p1, :pswitch_data_0

    .line 863
    :goto_0
    return-void

    .line 794
    :pswitch_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UI;->createThemeAlertDialog(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    .line 795
    .local v0, "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    invoke-virtual {v0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 797
    const-string v3, "caption_channel_scan"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(I)V

    .line 799
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->removeCancelButton()V

    .line 801
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    const-string v4, "dlg_channelscan_name"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 802
    .local v2, "v":Landroid/view/View;
    const v3, 0x1020003

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 803
    .local v1, "name":Landroid/widget/EditText;
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$11;

    invoke-direct {v3, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$11;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 818
    const-string v3, "msg_chm_unknown"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    new-array v4, v8, [Ljava/lang/Object;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getCurrentScanCount()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-virtual {p0, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 819
    invoke-virtual {v1}, Landroid/widget/EditText;->selectAll()V

    .line 820
    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 822
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$12;

    invoke-direct {v3, p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$12;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Landroid/widget/EditText;)V

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 857
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto :goto_0

    .line 791
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public prepareToLoad()V
    .locals 10

    .prologue
    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 365
    new-instance v2, Lcom/valups/brengine/T1Status;

    invoke-direct {v2}, Lcom/valups/brengine/T1Status;-><init>()V

    .line 366
    .local v2, "st":Lcom/valups/brengine/T1Status;
    const/4 v3, 0x0

    .line 368
    .local v3, "totalSleepTime":I
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4}, Lcom/valups/brengine/BREngine;->stop()Z

    .line 369
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v2}, Lcom/valups/brengine/BREngine;->getStatus(Lcom/valups/brengine/T1Status;)Z

    .line 371
    const-wide/16 v4, 0x32

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 375
    :goto_0
    add-int/lit8 v3, v3, 0x32

    .line 376
    const/16 v4, 0xbb8

    if-lt v3, v4, :cond_2

    .line 377
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v5, "timeout occurred"

    new-array v6, v8, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 382
    :goto_1
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->handler:Landroid/os/Handler;

    invoke-virtual {v4, v5}, Lcom/valups/brengine/BREngine;->addEventHandler(Landroid/os/Handler;)V

    .line 384
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->getTotalChannelCount(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)I

    move-result v1

    .line 385
    .local v1, "nChannelCount":I
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v5, "nChannelCount = %d"

    new-array v6, v9, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v8

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 386
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getIsMeron()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 387
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->getVhfBandCount()I

    move-result v4

    sub-int/2addr v1, v4

    .line 388
    :cond_1
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v5, "nChannelCount = %d"

    new-array v6, v9, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v8

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 390
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->setInitScanValue()V

    .line 391
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->doAutoChannelScanRoutine()V

    .line 392
    return-void

    .line 372
    .end local v1    # "nChannelCount":I
    :catch_0
    move-exception v0

    .line 373
    .local v0, "e":Ljava/lang/InterruptedException;
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->TAG:Ljava/lang/String;

    const-string v5, "error=%s"

    new-array v6, v9, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v8

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 380
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :cond_2
    iget-boolean v4, v2, Lcom/valups/brengine/T1Status;->isPlaying:Z

    if-nez v4, :cond_0

    goto :goto_1
.end method

.method public registerUIActionHandler()V
    .locals 0

    .prologue
    .line 362
    return-void
.end method

.method public reloadData()V
    .locals 0

    .prologue
    .line 397
    return-void
.end method

.method public retrieveUIObjRefs()V
    .locals 3

    .prologue
    .line 349
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mRootView:Landroid/view/View;

    const-string v1, "progress_bar"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mProgressBar:Landroid/widget/ProgressBar;

    .line 350
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mRootView:Landroid/view/View;

    const-string v1, "lbl_progress_status"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mStatusLabel:Landroid/widget/TextView;

    .line 351
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mRootView:Landroid/view/View;

    const-string v1, "channelScanStatus"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channelScanStatus:Landroid/widget/TextView;

    .line 353
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mRootView:Landroid/view/View;

    const-string v1, "list_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListView:Landroid/widget/ListView;

    .line 354
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "cell_auto_channel_scan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    .line 355
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 356
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListAdapter:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->reloadData()V

    .line 357
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 358
    return-void
.end method

.method public scanNextGroup()V
    .locals 2

    .prologue
    const/4 v1, 0x2

    .line 430
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isClearStorage:Z

    .line 432
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    packed-switch v0, :pswitch_data_0

    .line 448
    :goto_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->doAutoChannelScanRoutine()V

    .line 449
    :pswitch_0
    return-void

    .line 434
    :pswitch_1
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->isScanningAustralia()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 435
    const/4 v0, 0x3

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    goto :goto_0

    .line 437
    :cond_0
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    goto :goto_0

    .line 440
    :pswitch_2
    const/4 v0, 0x4

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    goto :goto_0

    .line 443
    :pswitch_3
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    goto :goto_0

    .line 432
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public setFirstChannelScanName(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10
    .param p1, "code"    # Ljava/lang/String;
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x4

    const/4 v9, 0x0

    .line 867
    const-string v4, "DEBUG"

    const-string v6, "setFirstChannelScanName/code:%s, name:%s"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p1, v7, v9

    const/4 v8, 0x1

    aput-object p2, v7, v8

    invoke-static {v4, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 869
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4}, Lcom/valups/brengine/BREngine;->getScanDataList()Ljava/util/List;

    move-result-object v2

    .line 870
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/scanlist/T1ScanDataInfo;>;"
    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 871
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/valups/brengine/scanlist/T1ScanDataInfo;

    iget v1, v4, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mID:I

    .line 872
    .local v1, "id":I
    new-array v0, v5, [C

    .line 873
    .local v0, "c":[C
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v6

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    array-length v4, v4

    if-ge v4, v5, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    array-length v4, v4

    :goto_0
    invoke-static {v6, v9, v0, v9, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 874
    new-instance v3, Lcom/valups/brengine/scanlist/T1ScanDataProperty;

    invoke-direct {v3, p2, v0}, Lcom/valups/brengine/scanlist/T1ScanDataProperty;-><init>(Ljava/lang/String;[C)V

    .line 875
    .local v3, "prop":Lcom/valups/brengine/scanlist/T1ScanDataProperty;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v1, v3}, Lcom/valups/brengine/BREngine;->setScanDataProperty(ILcom/valups/brengine/scanlist/T1ScanDataProperty;)Z

    .line 878
    .end local v0    # "c":[C
    .end local v1    # "id":I
    .end local v3    # "prop":Lcom/valups/brengine/scanlist/T1ScanDataProperty;
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanFlag(Z)V

    .line 879
    return-void

    .restart local v0    # "c":[C
    .restart local v1    # "id":I
    :cond_1
    move v4, v5

    .line 873
    goto :goto_0
.end method

.method public setInitScanValue()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 401
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    .line 402
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    .line 404
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    .line 405
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->preFound:I

    .line 406
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 408
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getIsMeron()Z

    .line 409
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    .line 413
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nScanFinished:I

    .line 414
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->getTotalChannelCount(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nTotalChannelCount:I

    .line 417
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getIsMeron()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 418
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nTotalChannelCount:I

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->getVhfBandCount()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nTotalChannelCount:I

    .line 420
    :cond_0
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isClearStorage:Z

    .line 421
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channeListData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 422
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mStatusLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "0 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "caption_channel_found"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channelScanStatus:Landroid/widget/TextView;

    const-string v1, "message_scanning_channels"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    return-void
.end method

.method public showCancelConfirmDialog()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 621
    const-string v2, "DEBUG"

    const-string v3, "showCancelConfirmDialog"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 623
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->pauseScan()Z

    .line 625
    const-string v2, "caption_channel_scan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 626
    .local v1, "title":Ljava/lang/String;
    const-string v2, "message_cancel_scan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 628
    .local v0, "message":Ljava/lang/String;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v2, :cond_0

    .line 629
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    const-string v4, "Theme.Dialog"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 630
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 631
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 632
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 633
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 634
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 635
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$5;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 651
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$6;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 659
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$7;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$7;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 670
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 671
    return-void
.end method

.method public showNoScanResultConfirmDialog()V
    .locals 1

    .prologue
    .line 728
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0}, Lcom/valups/brengine/BREngine;->pauseScan()Z

    .line 729
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    .line 730
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanConfirmDialog()V

    .line 731
    return-void
.end method

.method public showRescanConfirmDialog()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 519
    const-string v2, "DEBUG"

    const-string v3, "showRescanConfirmDialog"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 521
    const-string v2, "caption_channel_scan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 522
    .local v1, "title":Ljava/lang/String;
    const-string v2, "message_no_channel_scaned"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 524
    .local v0, "message":Ljava/lang/String;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v2, :cond_0

    .line 525
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    const-string v4, "Theme.Dialog"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 526
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 527
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 528
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 529
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 530
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 531
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 563
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$3;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 586
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$4;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 615
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 616
    return-void
.end method

.method public showStopConfirmDialog()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 676
    const-string v2, "DEBUG"

    const-string v3, "showStopConfirmDialog"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 678
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->pauseScan()Z

    .line 680
    const-string v2, "caption_channel_scan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 681
    .local v1, "title":Ljava/lang/String;
    const-string v2, "message_stopscan"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 683
    .local v0, "message":Ljava/lang/String;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v2, :cond_0

    .line 684
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    const-string v4, "Theme.Dialog"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v4

    invoke-direct {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 685
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 686
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 687
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 688
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 689
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 691
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$8;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$8;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 702
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$9;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$9;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 710
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$10;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$10;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 722
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showStopDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 723
    return-void
.end method
