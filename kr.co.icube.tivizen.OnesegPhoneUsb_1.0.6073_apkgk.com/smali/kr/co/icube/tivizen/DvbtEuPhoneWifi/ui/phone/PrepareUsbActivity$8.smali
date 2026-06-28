.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;
.super Ljava/lang/Object;
.source "PrepareUsbActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->displayDeviceConnectFailDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    .line 381
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 385
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 387
    :try_start_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 393
    :cond_0
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v1

    invoke-virtual {v1, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setRecodedFileOnly(Z)V

    .line 394
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 396
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v5, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 397
    return-void

    .line 388
    :catch_0
    move-exception v0

    .line 389
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "DEBUG"

    const-string v2, "Error/initEngine(): %s"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method
