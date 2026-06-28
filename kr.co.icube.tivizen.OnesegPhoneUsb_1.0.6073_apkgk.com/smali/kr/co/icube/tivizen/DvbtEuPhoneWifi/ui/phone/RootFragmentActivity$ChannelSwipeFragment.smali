.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "RootFragmentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ChannelSwipeFragment"
.end annotation


# instance fields
.field private channelName:Ljava/lang/String;

.field private programName:Ljava/lang/String;

.field private swipeChannelNameTextView:Landroid/widget/TextView;

.field private swipeProgramNameTextView:Landroid/widget/TextView;

.field private swipeViewGroup:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 2847
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 2851
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->channelName:Ljava/lang/String;

    .line 2852
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->programName:Ljava/lang/String;

    .line 2847
    return-void
.end method


# virtual methods
.method public addView(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 2890
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 2891
    .local v0, "viewGroup":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 2892
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 2894
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeViewGroup:Landroid/widget/FrameLayout;

    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2895
    return-void
.end method

.method public getSwipeChannelName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2868
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->channelName:Ljava/lang/String;

    return-object v0
.end method

.method public getSwipeProgramName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 2879
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->programName:Ljava/lang/String;

    return-object v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 2857
    const-string v1, "view_pager_fragment"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 2858
    .local v0, "v":Landroid/view/View;
    const-string v1, "swipeViewGroup"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeViewGroup:Landroid/widget/FrameLayout;

    .line 2859
    const-string v1, "swipeChannelName"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeChannelNameTextView:Landroid/widget/TextView;

    .line 2860
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeChannelNameTextView:Landroid/widget/TextView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->channelName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2861
    const-string v1, "swipeProgramName"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeProgramNameTextView:Landroid/widget/TextView;

    .line 2862
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeProgramNameTextView:Landroid/widget/TextView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->programName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2864
    return-object v0
.end method

.method public setSwipeChannelName(Ljava/lang/String;)V
    .locals 2
    .param p1, "channelName"    # Ljava/lang/String;

    .prologue
    .line 2872
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->channelName:Ljava/lang/String;

    .line 2873
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeChannelNameTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2874
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeChannelNameTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->channelName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2876
    :cond_0
    return-void
.end method

.method public setSwipeProgramName(Ljava/lang/String;)V
    .locals 2
    .param p1, "programName"    # Ljava/lang/String;

    .prologue
    .line 2883
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->programName:Ljava/lang/String;

    .line 2884
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeProgramNameTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2885
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->swipeProgramNameTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ChannelSwipeFragment;->programName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2887
    :cond_0
    return-void
.end method
