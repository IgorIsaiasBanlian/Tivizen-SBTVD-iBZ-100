.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$5;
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 251
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->setChannelEdit(Z)V

    .line 252
    return-void
.end method
