.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$3;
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    .line 563
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 581
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->handleRescanCancel()V

    .line 583
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 584
    return-void
.end method
