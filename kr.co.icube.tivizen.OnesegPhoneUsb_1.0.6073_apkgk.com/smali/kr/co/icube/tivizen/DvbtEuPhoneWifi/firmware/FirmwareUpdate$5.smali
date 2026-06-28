.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$5;
.super Landroid/os/Handler;
.source "FirmwareUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->setTimeoutHandler()V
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    .line 349
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 352
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 361
    :goto_0
    return-void

    .line 355
    :pswitch_0
    const-string v0, "FirmwarUpdate"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "Firmware Update Timeout"

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 357
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->showFirmwareUpdateFailedMessage()V

    .line 358
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    goto :goto_0

    .line 352
    nop

    :pswitch_data_0
    .packed-switch 0x7533
        :pswitch_0
    .end packed-switch
.end method
