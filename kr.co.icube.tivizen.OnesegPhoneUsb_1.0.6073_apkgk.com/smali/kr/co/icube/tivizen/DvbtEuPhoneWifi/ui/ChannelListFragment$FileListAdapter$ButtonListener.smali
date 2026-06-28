.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;
.super Ljava/lang/Object;
.source "ChannelListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ButtonListener"
.end annotation


# instance fields
.field public mAdapter:Landroid/widget/BaseAdapter;

.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;Landroid/widget/BaseAdapter;)V
    .locals 0
    .param p2, "adapter"    # Landroid/widget/BaseAdapter;

    .prologue
    .line 1231
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1232
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;->mAdapter:Landroid/widget/BaseAdapter;

    .line 1233
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v7, 0x1

    .line 1237
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v3

    .line 1239
    .local v3, "viewId":I
    const-string v4, "DeleteImgView"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 1240
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 1241
    .local v2, "position":I
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

    move-result-object v4

    invoke-interface {v4, v2}, Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;->onAccessoryViewClick(I)V

    .line 1245
    .end local v2    # "position":I
    :cond_0
    const-string v4, "accesory_view"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    if-ne v3, v4, :cond_1

    .line 1247
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1249
    .local v1, "pos":I
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$4()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "select accessory view="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1251
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;

    invoke-direct {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;-><init>(I)V

    .line 1252
    .local v0, "fragment":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v4

    iget-object v4, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v4, v0, v7}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    .line 1253
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v4

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v4

    invoke-virtual {v4, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsEpgBack(Z)V

    .line 1254
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v4

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v4

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 1257
    .end local v0    # "fragment":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;
    .end local v1    # "pos":I
    :cond_1
    return-void
.end method
