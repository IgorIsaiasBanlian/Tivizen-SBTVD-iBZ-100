.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;
.source "ChannelListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChannelListViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
        ">.ViewHolder;"
    }
.end annotation


# instance fields
.field public base:Landroid/view/View;

.field public channel_number:Landroid/widget/TextView;

.field public currentDatatime:Landroid/widget/TextView;

.field public currentProgramTitle:Landroid/widget/TextView;

.field public nextDatatime:Landroid/widget/TextView;

.field public nextProgramTitle:Landroid/widget/TextView;

.field public reorderView:Landroid/widget/ImageView;

.field public selected:Z

.field public showHdChannelView:Landroid/widget/ImageView;

.field public showHideButton:Landroid/widget/CheckBox;

.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;)V
    .locals 0

    .prologue
    .line 1022
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    invoke-direct {p0, p1}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 1023
    return-void
.end method
