.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$2;
.super Ljava/lang/Object;
.source "EpgProgramListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v3, 0x0

    .line 136
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "epg program list: scroll to top"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Landroid/widget/ListView;->smoothScrollBy(II)V

    .line 139
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v3, v3}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    .line 140
    return-void
.end method
