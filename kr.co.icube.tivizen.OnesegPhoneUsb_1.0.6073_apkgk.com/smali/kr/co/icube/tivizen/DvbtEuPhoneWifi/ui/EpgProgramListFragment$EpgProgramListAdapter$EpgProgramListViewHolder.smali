.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;
.source "EpgProgramListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EpgProgramListViewHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
        ">.ViewHolder;"
    }
.end annotation


# instance fields
.field public dateIndex:Landroid/widget/TextView;

.field public dateIndexLayout:Landroid/widget/LinearLayout;

.field public programDatatime:Landroid/widget/TextView;

.field public programDescription:Landroid/widget/TextView;

.field public programTitle:Landroid/widget/TextView;

.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;)V
    .locals 0

    .prologue
    .line 332
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;

    invoke-direct {p0, p1}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 333
    return-void
.end method
