.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;
.super Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;
.source "RootFragmentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChannelSwipeViewPageChangeListener"
.end annotation


# instance fields
.field private channelSwipeRunnable:Ljava/lang/Runnable;

.field private currentChannelSwipeIndex:I

.field private isThisAudioOnly:Z

.field private movingDirection:I

.field private position:I

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V
    .locals 2

    .prologue
    const/4 v1, -0x1

    .line 2539
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-direct {p0}, Landroid/support/v4/view/ViewPager$SimpleOnPageChangeListener;-><init>()V

    .line 2541
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    .line 2542
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->channelSwipeRunnable:Ljava/lang/Runnable;

    .line 2543
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2544
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
    .locals 1

    .prologue
    .line 2539
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    return-object v0
.end method


# virtual methods
.method public moveToCurrentPlaybackPage()V
    .locals 1

    .prologue
    .line 2547
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2548
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2554
    :goto_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    .line 2555
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideChannelSplashChannelAndProgramName()V

    .line 2556
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-eqz v0, :cond_0

    .line 2557
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showAudioOnlyView()V

    .line 2559
    :cond_0
    return-void

    .line 2551
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    goto :goto_0
.end method

.method public onPageScrollStateChanged(I)V
    .locals 11
    .param p1, "state"    # I

    .prologue
    .line 2734
    :try_start_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v6

    const-string v7, "state=%d,position=%d"

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x1

    iget v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->position:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2735
    if-nez p1, :cond_3

    .line 2736
    const/4 v5, 0x0

    .line 2737
    .local v5, "newChannelIndex":I
    const/4 v2, 0x0

    .line 2738
    .local v2, "currentChannelIndex":I
    const/4 v1, 0x0

    .line 2739
    .local v1, "chCount":I
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 2740
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v2

    .line 2741
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v7

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    .line 2748
    :goto_0
    const/4 v0, 0x1

    .line 2749
    .local v0, "addVideoViewNeeded":Z
    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->position:I

    const/4 v7, 0x2

    if-ne v6, v7, :cond_5

    .line 2750
    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    add-int/lit8 v6, v6, 0x1

    rem-int v5, v6, v1

    .line 2751
    iput v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2753
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->getSwipeChannelName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setChannelSplashChannelName(Ljava/lang/String;)V

    .line 2754
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->getSwipeProgramName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setChannelSplashProgramName(Ljava/lang/String;)V

    .line 2756
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v6

    if-nez v6, :cond_0

    .line 2757
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideFileOnlyView()V

    .line 2780
    :cond_0
    :goto_1
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0xb

    if-lt v6, v7, :cond_1

    .line 2783
    if-eqz v0, :cond_1

    .line 2784
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addVideoView()V

    .line 2788
    :cond_1
    if-ne v5, v2, :cond_7

    .line 2789
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    .line 2790
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideChannelSplashChannelAndProgramName()V

    .line 2791
    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-eqz v6, :cond_2

    .line 2792
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showAudioOnlyView()V

    .line 2827
    :cond_2
    :goto_2
    const/4 v6, -0x1

    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    .line 2828
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Landroid/support/v4/view/ViewPager;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    .line 2838
    .end local v0    # "addVideoViewNeeded":Z
    .end local v1    # "chCount":I
    .end local v2    # "currentChannelIndex":I
    .end local v5    # "newChannelIndex":I
    :cond_3
    :goto_3
    return-void

    .line 2744
    .restart local v1    # "chCount":I
    .restart local v2    # "currentChannelIndex":I
    .restart local v5    # "newChannelIndex":I
    :cond_4
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v2

    .line 2745
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v1

    goto/16 :goto_0

    .line 2760
    .restart local v0    # "addVideoViewNeeded":Z
    :cond_5
    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->position:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_6

    .line 2761
    iget v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2762
    if-ne v5, v2, :cond_0

    .line 2765
    const/4 v0, 0x0

    .line 2767
    goto :goto_1

    .line 2768
    :cond_6
    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->position:I

    if-nez v6, :cond_0

    .line 2769
    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    add-int/lit8 v6, v6, -0x1

    add-int/2addr v6, v1

    rem-int v5, v6, v1

    .line 2770
    iput v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2772
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->getSwipeChannelName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setChannelSplashChannelName(Ljava/lang/String;)V

    .line 2773
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->getSwipeProgramName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setChannelSplashProgramName(Ljava/lang/String;)V

    .line 2775
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v6

    if-nez v6, :cond_0

    .line 2776
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideFileOnlyView()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 2831
    .end local v0    # "addVideoViewNeeded":Z
    .end local v1    # "chCount":I
    .end local v2    # "currentChannelIndex":I
    .end local v5    # "newChannelIndex":I
    :catch_0
    move-exception v3

    .line 2832
    .local v3, "e":Ljava/lang/Exception;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "e="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2835
    const/4 v6, -0x1

    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    .line 2836
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Landroid/support/v4/view/ViewPager;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    goto/16 :goto_3

    .line 2796
    .end local v3    # "e":Ljava/lang/Exception;
    .restart local v0    # "addVideoViewNeeded":Z
    .restart local v1    # "chCount":I
    .restart local v2    # "currentChannelIndex":I
    .restart local v5    # "newChannelIndex":I
    :cond_7
    :try_start_1
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideVideoView()V

    .line 2797
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showChannelSplashChannelAndProgramName()V

    .line 2798
    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-eqz v6, :cond_8

    .line 2799
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideAudioOnlyView()V

    .line 2802
    :cond_8
    move v4, v5

    .line 2803
    .local v4, "finalNewChannelIndex":I
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 2804
    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener$1;

    invoke-direct {v6, p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;I)V

    iput-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->channelSwipeRunnable:Ljava/lang/Runnable;

    .line 2824
    :goto_4
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Landroid/support/v4/view/ViewPager;

    move-result-object v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->channelSwipeRunnable:Ljava/lang/Runnable;

    const-wide/16 v8, 0x7d0

    invoke-virtual {v6, v7, v8, v9}, Landroid/support/v4/view/ViewPager;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_2

    .line 2817
    :cond_9
    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener$2;

    invoke-direct {v6, p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;I)V

    iput-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->channelSwipeRunnable:Ljava/lang/Runnable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4
.end method

.method public onPageScrolled(IFI)V
    .locals 16
    .param p1, "position"    # I
    .param p2, "positionOffset"    # F
    .param p3, "positionOffsetPixels"    # I

    .prologue
    .line 2568
    if-nez p3, :cond_1

    .line 2569
    const/4 v11, 0x1

    move/from16 v0, p1

    if-ne v0, v11, :cond_0

    .line 2571
    const/4 v11, -0x1

    :try_start_0
    move-object/from16 v0, p0

    iput v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    .line 2572
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v11

    const-string v12, "movingDirection=%d"

    const/4 v13, 0x1

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p0

    iget v15, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v11, v12, v13}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2729
    :cond_0
    :goto_0
    return-void

    .line 2579
    :cond_1
    move/from16 v7, p1

    .line 2580
    .local v7, "newDirection":I
    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    if-eq v11, v7, :cond_0

    .line 2581
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v11

    const-string v12, "movingDirection=%d,newDirection=%d"

    const/4 v13, 0x2

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p0

    iget v15, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v11, v12, v13}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2583
    const/4 v1, 0x0

    .line 2584
    .local v1, "chCount":I
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v11

    if-eqz v11, :cond_4

    .line 2585
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    .line 2591
    :goto_1
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getVideoViewVisibility()I

    move-result v11

    if-nez v11, :cond_2

    .line 2593
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v11

    if-eqz v11, :cond_5

    .line 2594
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v11

    move-object/from16 v0, p0

    iput v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2599
    :goto_2
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getAudioOnlyViewVisibility()I

    move-result v11

    if-nez v11, :cond_6

    .line 2601
    const/4 v11, 0x1

    move-object/from16 v0, p0

    iput-boolean v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    .line 2607
    :cond_2
    :goto_3
    move-object/from16 v0, p0

    iget v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    .line 2608
    .local v2, "currentChIndex":I
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v11

    const-string v12, "currentChannelSwipeIndex=%d"

    const/4 v13, 0x1

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    move-object/from16 v0, p0

    iget v15, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v11, v12, v13}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2610
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->removeChannelSwipeCallback()V

    .line 2611
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideOverlayUI()V

    .line 2612
    const/4 v11, 0x1

    if-ne v7, v11, :cond_b

    .line 2613
    add-int/lit8 v11, v2, 0x1

    rem-int v8, v11, v1

    .line 2615
    .local v8, "rightChIndex":I
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v11

    if-eqz v11, :cond_9

    .line 2616
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 2617
    .local v9, "rightChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-eqz v9, :cond_7

    .line 2618
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    .line 2623
    :goto_4
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v12

    invoke-virtual {v11, v8, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v10

    .line 2624
    .local v10, "rightEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v10, :cond_8

    .line 2625
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    .line 2631
    :goto_5
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0xb

    if-lt v11, v12, :cond_3

    .line 2634
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v11

    if-ne v8, v11, :cond_3

    .line 2635
    move-object/from16 v0, p0

    iget-boolean v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-nez v11, :cond_3

    .line 2636
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getVideoView()Landroid/view/View;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->addView(Landroid/view/View;)V

    .line 2637
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    .line 2718
    .end local v8    # "rightChIndex":I
    .end local v9    # "rightChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v10    # "rightEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_3
    :goto_6
    move-object/from16 v0, p0

    iput v7, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 2722
    .end local v1    # "chCount":I
    .end local v2    # "currentChIndex":I
    .end local v7    # "newDirection":I
    :catch_0
    move-exception v3

    .line 2723
    .local v3, "e":Ljava/lang/Exception;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "e="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    new-array v13, v13, [Ljava/lang/Object;

    invoke-static {v11, v12, v13}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2726
    const/4 v11, -0x1

    move-object/from16 v0, p0

    iput v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->movingDirection:I

    .line 2727
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Landroid/support/v4/view/ViewPager;

    move-result-object v11

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-virtual {v11, v12, v13}, Landroid/support/v4/view/ViewPager;->setCurrentItem(IZ)V

    goto/16 :goto_0

    .line 2588
    .end local v3    # "e":Ljava/lang/Exception;
    .restart local v1    # "chCount":I
    .restart local v7    # "newDirection":I
    :cond_4
    :try_start_1
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v1

    goto/16 :goto_1

    .line 2597
    :cond_5
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v11

    move-object/from16 v0, p0

    iput v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->currentChannelSwipeIndex:I

    goto/16 :goto_2

    .line 2604
    :cond_6
    const/4 v11, 0x0

    move-object/from16 v0, p0

    iput-boolean v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    goto/16 :goto_3

    .line 2621
    .restart local v2    # "currentChIndex":I
    .restart local v8    # "rightChIndex":I
    .restart local v9    # "rightChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_7
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2628
    .restart local v10    # "rightEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_8
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    goto/16 :goto_5

    .line 2643
    .end local v9    # "rightChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v10    # "rightEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_9
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v11

    invoke-virtual {v11, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v9

    .line 2644
    .local v9, "rightChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-eqz v9, :cond_a

    .line 2645
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    .line 2646
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    .line 2653
    :goto_7
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0xb

    if-lt v11, v12, :cond_3

    .line 2656
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v11

    if-ne v8, v11, :cond_3

    .line 2657
    move-object/from16 v0, p0

    iget-boolean v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-nez v11, :cond_3

    .line 2658
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getVideoView()Landroid/view/View;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->addView(Landroid/view/View;)V

    .line 2659
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    goto/16 :goto_6

    .line 2649
    :cond_a
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    .line 2650
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    goto :goto_7

    .line 2665
    .end local v8    # "rightChIndex":I
    .end local v9    # "rightChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    :cond_b
    if-nez v7, :cond_3

    .line 2666
    add-int/lit8 v11, v2, -0x1

    add-int/2addr v11, v1

    rem-int v4, v11, v1

    .line 2668
    .local v4, "leftChIndex":I
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v11

    if-eqz v11, :cond_e

    .line 2669
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 2670
    .local v5, "leftChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-eqz v5, :cond_c

    .line 2671
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    .line 2676
    :goto_8
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v12

    invoke-virtual {v11, v4, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v6

    .line 2677
    .local v6, "leftEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v6, :cond_d

    .line 2678
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    .line 2684
    :goto_9
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0xb

    if-lt v11, v12, :cond_3

    .line 2687
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v11

    if-ne v4, v11, :cond_3

    .line 2688
    move-object/from16 v0, p0

    iget-boolean v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-nez v11, :cond_3

    .line 2689
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getVideoView()Landroid/view/View;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->addView(Landroid/view/View;)V

    .line 2690
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    goto/16 :goto_6

    .line 2674
    .end local v6    # "leftEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_c
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    goto :goto_8

    .line 2681
    .restart local v6    # "leftEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_d
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    goto :goto_9

    .line 2696
    .end local v5    # "leftChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v6    # "leftEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_e
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v11

    invoke-virtual {v11, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v5

    .line 2697
    .local v5, "leftChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-eqz v5, :cond_f

    .line 2698
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    .line 2699
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V

    .line 2706
    :goto_a
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0xb

    if-lt v11, v12, :cond_3

    .line 2709
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v11

    if-ne v4, v11, :cond_3

    .line 2710
    move-object/from16 v0, p0

    iget-boolean v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->isThisAudioOnly:Z

    if-nez v11, :cond_3

    .line 2711
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v12

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getVideoView()Landroid/view/View;

    move-result-object v12

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->addView(Landroid/view/View;)V

    .line 2712
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v11

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    goto/16 :goto_6

    .line 2702
    :cond_f
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeChannelName(Ljava/lang/String;)V

    .line 2703
    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;

    move-result-object v11

    const-string v12, ""

    invoke-virtual {v11, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->setSwipeProgramName(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_a
.end method

.method public onPageSelected(I)V
    .locals 3
    .param p1, "position"    # I

    .prologue
    .line 2842
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$5()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "position="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2843
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->position:I

    .line 2844
    return-void
.end method

.method public removeChannelSwipeCallback()V
    .locals 2

    .prologue
    .line 2562
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Landroid/support/v4/view/ViewPager;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeViewPageChangeListener;->channelSwipeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 2563
    return-void
.end method
