.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;
.super Landroid/os/Handler;
.source "WifiFirmwareUpdate.java"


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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    .line 57
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x7531

    .line 60
    const-string v0, "FirmwarUpdateWifiActivity"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Event handler - %d"

    aput-object v2, v1, v3

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    .line 103
    :goto_0
    return-void

    .line 67
    :pswitch_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->getThemeProgress()I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_0

    .line 68
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "caption_firmware_update_done"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    const-string v2, "message_restart_app"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-virtual {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setThemeOKBtnEnable(Z)V

    goto :goto_0

    .line 75
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_ProgressDlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;)I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->themeIncrementProgressBy(I)V

    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->platformId:I

    const/16 v1, 0x136

    if-ne v0, v1, :cond_1

    .line 80
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    const-wide/16 v2, 0x726

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 82
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->platformId:I

    const/16 v1, 0x138

    if-ne v0, v1, :cond_2

    .line 84
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    const-wide/16 v2, 0xa28

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 86
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->platformId:I

    const/16 v1, 0x134

    if-ne v0, v1, :cond_3

    .line 87
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    const-wide/16 v2, 0x6f4

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_0

    .line 89
    :cond_3
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Handler:Landroid/os/Handler;

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_0

    .line 94
    :pswitch_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->dismissProgressDlg()V

    .line 95
    sput-boolean v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_bNowUpgrading:Z

    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/WifiFirmwareUpdate;->m_Context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    goto/16 :goto_0

    .line 62
    nop

    :pswitch_data_0
    .packed-switch 0x7531
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
