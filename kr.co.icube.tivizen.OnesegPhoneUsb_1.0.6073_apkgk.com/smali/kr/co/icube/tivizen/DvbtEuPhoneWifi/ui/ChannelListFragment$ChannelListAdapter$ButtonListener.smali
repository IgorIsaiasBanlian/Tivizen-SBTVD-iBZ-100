.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;
.super Ljava/lang/Object;
.source "ChannelListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ButtonListener"
.end annotation


# instance fields
.field public mAdapter:Landroid/widget/BaseAdapter;

.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;Landroid/widget/BaseAdapter;)V
    .locals 0
    .param p2, "adapter"    # Landroid/widget/BaseAdapter;

    .prologue
    .line 1029
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1030
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;->mAdapter:Landroid/widget/BaseAdapter;

    .line 1031
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1035
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    .line 1036
    .local v1, "viewId":I
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1038
    .local v0, "position":I
    const-string v2, "accesory_view"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 1039
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;)Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

    move-result-object v2

    invoke-interface {v2, v0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;->onAccessoryViewClick(I)V

    .line 1041
    :cond_0
    return-void
.end method
