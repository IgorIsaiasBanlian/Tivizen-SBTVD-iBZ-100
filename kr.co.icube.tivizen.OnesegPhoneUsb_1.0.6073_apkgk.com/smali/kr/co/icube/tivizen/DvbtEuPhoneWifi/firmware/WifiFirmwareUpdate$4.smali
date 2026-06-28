.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;
.super Landroid/os/Handler;
.source "WifiFirmwareUpdate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->setFirmwareUpdateEventHandler()V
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    .line 124
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 127
    const-string v2, "FirmwarUpdateWifiActivity"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "Engine handler - %d"

    aput-object v4, v3, v6

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-static {v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 129
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    .line 194
    const-string v2, "FirmwarUpdateWifiActivity"

    const-string v3, "FirmwareUpdate Wifi Engine handler : default"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 196
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 131
    :pswitch_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->setTimeoutOff()V

    .line 133
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I

    move-result v2

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-eq v2, v3, :cond_1

    .line 134
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget v3, p1, Landroid/os/Message;->arg1:I

    invoke-static {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;I)V

    .line 139
    :goto_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I

    move-result v2

    const/16 v3, 0xa

    if-le v2, v3, :cond_2

    .line 140
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->timeoutHandler:Landroid/os/Handler;

    const/16 v3, 0x7533

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 136
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;I)V

    goto :goto_1

    .line 144
    :cond_2
    iget v2, p1, Landroid/os/Message;->arg1:I

    int-to-float v2, v2

    iget v3, p1, Landroid/os/Message;->arg2:I

    int-to-float v3, v3

    div-float v1, v2, v3

    .line 145
    .local v1, "percentage":F
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v3, v1

    float-to-int v3, v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeProgress(I)V

    .line 147
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->setTimeoutOn()V

    goto :goto_0

    .line 151
    .end local v1    # "percentage":F
    :pswitch_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->setTimeoutOff()V

    .line 153
    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v2, v7, :cond_3

    .line 154
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iput-boolean v7, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_bFirmwareUpgradeDone:Z

    .line 155
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    const/16 v3, 0x1e

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeProgress(I)V

    .line 157
    const-string v2, "FirmwarUpdateWifiActivity"

    const-string v3, "FirmwareUpdate Wifi Engine handler - Update Succeed"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 161
    :try_start_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->setTimeoutOff()V

    .line 162
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->engine:Lcom/valups/brengine/BREngine;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 163
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    const/16 v3, 0x7531

    const-wide/16 v4, 0x3e8

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 164
    :catch_0
    move-exception v0

    .line 165
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "FirmwarUpdateWifiActivity"

    const-string v3, "FirmwareUpdate Wifi Engine handler - %s"

    new-array v4, v7, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 167
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_3
    iget v2, p1, Landroid/os/Message;->arg1:I

    if-nez v2, :cond_0

    .line 168
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->showFirmwareUpdateFailedMessage()V

    .line 170
    const-string v2, "FirmwarUpdateWifiActivity"

    const-string v3, "FirmwareUpdate Wifi Engine handler - Update Failed"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 129
    nop

    :pswitch_data_0
    .packed-switch 0x3ed
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
