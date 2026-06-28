.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$2;
.super Ljava/lang/Object;
.source "DeviceDetachHandler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->showDeviceDetachedDlg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 4
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v3, 0x0

    .line 97
    const/4 v0, 0x4

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 98
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->access$0()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Disconnection Receiver - OnClick"

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 100
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceDetachHandler;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->exitProgramAbnormally()V

    .line 102
    :cond_0
    return v3
.end method
