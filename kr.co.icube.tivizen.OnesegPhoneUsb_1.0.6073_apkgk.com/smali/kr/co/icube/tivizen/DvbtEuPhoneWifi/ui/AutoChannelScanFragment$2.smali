.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;
.super Ljava/lang/Object;
.source "AutoChannelScanFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showRescanConfirmDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    .line 531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v5, 0x1

    .line 535
    const-string v0, "DEBUG"

    const-string v1, "isJustDoneNAgain : %s"

    new-array v2, v5, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-boolean v4, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 540
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    invoke-virtual {v0, v5}, Lcom/valups/brengine/BREngine;->stopScan(Z)Z

    .line 542
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->setInitScanValue()V

    .line 543
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->doAutoChannelScanRoutine()V

    .line 544
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 559
    return-void
.end method
