.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;
.super Ljava/lang/Object;
.source "ChannelListFragment.java"

# interfaces
.implements Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccessoryViewClick(I)V
    .locals 5
    .param p1, "pos"    # I

    .prologue
    const/4 v4, 0x1

    .line 396
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$4()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "select accessory view="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 398
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-direct {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;-><init>(I)V

    .line 399
    .local v0, "fragment":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    iget-object v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v1, v0, v4}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    .line 400
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v1

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsEpgBack(Z)V

    .line 401
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$9;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 402
    return-void
.end method
