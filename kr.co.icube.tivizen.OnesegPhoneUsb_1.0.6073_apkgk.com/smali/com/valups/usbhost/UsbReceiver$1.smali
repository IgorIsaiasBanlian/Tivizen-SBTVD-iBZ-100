.class Lcom/valups/usbhost/UsbReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "UsbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/UsbReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/UsbReceiver;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/UsbReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/UsbReceiver$1;->this$0:Lcom/valups/usbhost/UsbReceiver;

    .line 69
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    .line 74
    const-string v2, "UsbReceiver"

    const-string v3, "BroadcastReceiver.onReceive"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 76
    .local v0, "action":Ljava/lang/String;
    const-string v2, "com.android.example.USB_PERMISSION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 78
    monitor-enter p0

    .line 80
    :try_start_0
    const-string v2, "device"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbDevice;

    .line 82
    .local v1, "device":Landroid/hardware/usb/UsbDevice;
    const-string v2, "permission"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 84
    const-string v2, "UsbReceiver"

    const-string v3, "permission=true"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    :goto_0
    monitor-exit p0

    .line 116
    .end local v1    # "device":Landroid/hardware/usb/UsbDevice;
    :cond_0
    :goto_1
    return-void

    .line 92
    .restart local v1    # "device":Landroid/hardware/usb/UsbDevice;
    :cond_1
    const-string v2, "UsbReceiver"

    const-string v3, "permission=false"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 78
    .end local v1    # "device":Landroid/hardware/usb/UsbDevice;
    :catchall_0
    move-exception v2

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2

    .line 96
    :cond_2
    const-string v2, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 98
    const-string v2, "UsbReceiver"

    const-string v3, "USB ATTACHED!"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v2, "device"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbDevice;

    .line 100
    .restart local v1    # "device":Landroid/hardware/usb/UsbDevice;
    if-eqz v1, :cond_0

    .line 102
    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver$1;->this$0:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, v2, Lcom/valups/usbhost/UsbReceiver;->deviceEvent:Lcom/valups/usbhost/DeviceEvent;

    if-eqz v2, :cond_0

    .line 103
    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver$1;->this$0:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, v2, Lcom/valups/usbhost/UsbReceiver;->deviceEvent:Lcom/valups/usbhost/DeviceEvent;

    invoke-interface {v2}, Lcom/valups/usbhost/DeviceEvent;->onDeviceAttach()V

    goto :goto_1

    .line 106
    .end local v1    # "device":Landroid/hardware/usb/UsbDevice;
    :cond_3
    const-string v2, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 108
    const-string v2, "UsbReceiver"

    const-string v3, "USB DETACHED!"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string v2, "device"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbDevice;

    .line 110
    .restart local v1    # "device":Landroid/hardware/usb/UsbDevice;
    if-eqz v1, :cond_0

    .line 112
    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver$1;->this$0:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, v2, Lcom/valups/usbhost/UsbReceiver;->deviceEvent:Lcom/valups/usbhost/DeviceEvent;

    if-eqz v2, :cond_0

    .line 113
    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver$1;->this$0:Lcom/valups/usbhost/UsbReceiver;

    iget-object v2, v2, Lcom/valups/usbhost/UsbReceiver;->deviceEvent:Lcom/valups/usbhost/DeviceEvent;

    invoke-interface {v2}, Lcom/valups/usbhost/DeviceEvent;->onDeviceDetach()V

    goto :goto_1
.end method
