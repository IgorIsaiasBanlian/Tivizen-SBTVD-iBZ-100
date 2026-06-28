.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$2;
.super Ljava/lang/Object;
.source "ChannelScanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 142
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->showCancelConfirmDialog()V

    .line 143
    return-void
.end method
