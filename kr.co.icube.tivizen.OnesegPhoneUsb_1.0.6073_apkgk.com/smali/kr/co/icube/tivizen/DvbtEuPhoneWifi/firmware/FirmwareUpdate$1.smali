.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$1;
.super Ljava/lang/Object;
.source "FirmwareUpdate.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->isFirmwareUpdateAvailable()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 193
    const-string v0, "FirmwarUpdate"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "isFirmwareUpdateAvailable OnClick - update"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 194
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 195
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)V

    .line 196
    return-void
.end method
