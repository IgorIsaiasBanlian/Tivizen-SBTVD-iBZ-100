.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$4;
.super Ljava/lang/Object;
.source "FirmwareUpdate.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 226
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 227
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/firmware/FirmwareUpdate;->m_Context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 228
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 229
    const/4 v0, 0x1

    .line 231
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
