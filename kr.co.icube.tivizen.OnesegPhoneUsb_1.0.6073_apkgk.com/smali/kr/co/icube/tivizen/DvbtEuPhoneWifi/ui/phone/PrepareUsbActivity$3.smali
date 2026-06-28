.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;
.super Landroid/os/Handler;
.source "PrepareUsbActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->initEngine()V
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    .line 237
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 240
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    const-string v2, "Splash Engine Event Handler"

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 242
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_4

    .line 243
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Device connected."

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 244
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_1

    iget v0, p1, Landroid/os/Message;->arg2:I

    if-nez v0, :cond_1

    .line 245
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Splash Engine Event Handler - CONNECTION Message received"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 247
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 250
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 273
    :cond_0
    :goto_0
    return-void

    .line 251
    :cond_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v5, :cond_0

    .line 252
    iget v0, p1, Landroid/os/Message;->arg2:I

    if-ne v0, v3, :cond_2

    .line 253
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Splash Engine Event Handler - Device Not Connected Message received"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 255
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    goto :goto_0

    .line 256
    :cond_2
    iget v0, p1, Landroid/os/Message;->arg2:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 257
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Splash Engine Event Handler - Device In-Use Message received"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 260
    :cond_3
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)V

    goto :goto_0

    .line 264
    :cond_4
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3ed

    if-ne v0, v1, :cond_5

    .line 265
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Device event."

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 266
    iget v0, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_0

    .line 267
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Splash Engine Event Handler - Device Detached Message received"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 268
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    goto :goto_0

    .line 271
    :cond_5
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareUsbActivity;->access$1()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Splash Engine Event Handler - Unexpected message "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method
