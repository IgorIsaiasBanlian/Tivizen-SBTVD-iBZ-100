.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$2;
.super Ljava/lang/Object;
.source "WifiFirmwareUpdate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 51
    const-string v0, "FirmwarUpdateWifiActivity"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "Firmware Update Failed - close"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    const/16 v1, 0x7532

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 53
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->dismiss()V

    .line 54
    return-void
.end method
