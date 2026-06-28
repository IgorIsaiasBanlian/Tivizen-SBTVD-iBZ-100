.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;
.super Ljava/lang/Object;
.source "RootFragmentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResourceIDCache"
.end annotation


# instance fields
.field public resDrawableChannelListviewCellBackground:I

.field public resDrawableDlgBgList:I

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)V
    .locals 1

    .prologue
    .line 133
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    const-string v0, "dlg_bg_list"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;->resDrawableDlgBgList:I

    .line 135
    const-string v0, "channel_listview_cell_background"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;->resDrawableChannelListviewCellBackground:I

    .line 136
    return-void
.end method
