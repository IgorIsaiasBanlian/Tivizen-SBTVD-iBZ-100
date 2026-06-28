.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$1;
.super Ljava/lang/Object;
.source "BackgroundPlayModeFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->retrieveUIObjRefs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 3
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 83
    packed-switch p3, :pswitch_data_0

    .line 97
    :goto_0
    return-void

    .line 85
    :pswitch_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setBackgroundPlayMode(Z)V

    .line 87
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getCurrentInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setAllMultiWindowButtonsEnabled(Z)V

    goto :goto_0

    .line 91
    :pswitch_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setBackgroundPlayMode(Z)V

    .line 93
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getCurrentInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setAllMultiWindowButtonsEnabled(Z)V

    goto :goto_0

    .line 83
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
