.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$4;
.super Ljava/lang/Object;
.source "ChannelListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 237
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 241
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelEdit(Z)V

    .line 244
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMoviePlayerFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->refreshOverlayChannelList()Z

    .line 245
    return-void
.end method
