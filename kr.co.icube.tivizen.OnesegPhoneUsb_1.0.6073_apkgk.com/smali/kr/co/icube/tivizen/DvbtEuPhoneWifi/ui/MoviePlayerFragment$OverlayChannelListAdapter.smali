.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "MoviePlayerFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "OverlayChannelListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/content/Context;I)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 2752
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    .line 2753
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 2754
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 2758
    const/4 v0, 0x0

    .line 2759
    .local v0, "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;
    if-nez p2, :cond_0

    .line 2760
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->mLayout:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 2761
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;

    .end local v0    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;
    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;-><init>()V

    .line 2762
    .restart local v0    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;
    const-string v1, "overlayChannelCell"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->overlayChannelCell:Landroid/widget/FrameLayout;

    .line 2763
    const-string v1, "overlay_channel_name"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->channelName:Landroid/widget/TextView;

    .line 2764
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 2769
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 2770
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v1

    if-ne p1, v1, :cond_1

    .line 2771
    iget-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->channelName:Landroid/widget/TextView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "C_White"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2772
    iget-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->overlayChannelCell:Landroid/widget/FrameLayout;

    const-string v2, "C_Orange3"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 2782
    :goto_1
    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->channelName:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2784
    return-object p2

    .line 2766
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;

    .restart local v0    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;
    goto :goto_0

    .line 2774
    :cond_1
    iget-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->channelName:Landroid/widget/TextView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "C_Orange1"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2775
    iget-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->overlayChannelCell:Landroid/widget/FrameLayout;

    const-string v2, "C_Transparent"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_1

    .line 2779
    :cond_2
    iget-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->channelName:Landroid/widget/TextView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "C_Orange1"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2780
    iget-object v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;->overlayChannelCell:Landroid/widget/FrameLayout;

    const-string v2, "C_Transparent"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    goto :goto_1
.end method
