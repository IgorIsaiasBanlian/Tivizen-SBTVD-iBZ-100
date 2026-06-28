.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;
.super Ljava/lang/Object;
.source "AutoSleepFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->retrieveUIObjRefs()V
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
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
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
    .line 82
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    packed-switch p3, :pswitch_data_0

    .line 99
    :goto_0
    return-void

    .line 84
    :pswitch_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I

    goto :goto_0

    .line 87
    :pswitch_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I

    goto :goto_0

    .line 90
    :pswitch_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I

    goto :goto_0

    .line 93
    :pswitch_3
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    const/16 v1, 0x3c

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I

    goto :goto_0

    .line 96
    :pswitch_4
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    const v1, 0x80520

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setAutoShutdownTime(I)I

    goto :goto_0

    .line 82
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method
