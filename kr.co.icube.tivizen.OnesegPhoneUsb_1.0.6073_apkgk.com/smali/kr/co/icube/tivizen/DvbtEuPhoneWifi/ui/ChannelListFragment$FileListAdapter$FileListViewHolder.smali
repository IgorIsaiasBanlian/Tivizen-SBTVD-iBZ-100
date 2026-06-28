.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;
.source "ChannelListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FileListViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
        ">.ViewHolder;"
    }
.end annotation


# instance fields
.field public mChannelNameView:Landroid/widget/TextView;

.field public mChannelTypeView:Landroid/widget/ImageView;

.field public mDeleteImgView:Landroid/widget/ImageView;

.field public mProgramNameView:Landroid/widget/TextView;

.field public mProgramTimeView:Landroid/widget/TextView;

.field public mShowDescView:Landroid/widget/ImageView;

.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

.field public watchView:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)V
    .locals 0

    .prologue
    .line 1224
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-direct {p0, p1}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 1225
    return-void
.end method
