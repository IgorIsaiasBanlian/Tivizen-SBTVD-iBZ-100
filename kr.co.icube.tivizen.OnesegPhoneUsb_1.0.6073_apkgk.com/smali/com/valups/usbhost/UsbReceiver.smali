.class public Lcom/valups/usbhost/UsbReceiver;
.super Ljava/lang/Object;
.source "UsbReceiver.java"


# static fields
.field private static final ACTION_USB_PERMISSION:Ljava/lang/String; = "com.android.example.USB_PERMISSION"

.field public static DEVICE_GLOVANE:I = 0x0

.field public static DEVICE_SIANO:I = 0x0

.field public static DEVICE_SONY:I = 0x0

.field public static DEVICE_VALUPS:I = 0x0

.field static final TAG:Ljava/lang/String; = "UsbReceiver"


# instance fields
.field public E_in:Landroid/hardware/usb/UsbEndpoint;

.field public E_int:Landroid/hardware/usb/UsbEndpoint;

.field public E_out:Landroid/hardware/usb/UsbEndpoint;

.field public device:Landroid/hardware/usb/UsbDevice;

.field public deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

.field deviceEvent:Lcom/valups/usbhost/DeviceEvent;

.field public deviceType:I

.field protected glovaneInterface:Landroid/hardware/usb/UsbInterface;

.field private mPermissionIntent:Landroid/app/PendingIntent;

.field private final mUsbReceiver:Landroid/content/BroadcastReceiver;

.field private permissionRequested:Z

.field public productCount:I

.field public productIDs:[I

.field protected sonyInterface:Landroid/hardware/usb/UsbInterface;

.field public usbManager:Landroid/hardware/usb/UsbManager;

.field public vendorIDs:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 37
    const/4 v0, 0x0

    sput v0, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SIANO:I

    .line 38
    const/4 v0, 0x1

    sput v0, Lcom/valups/usbhost/UsbReceiver;->DEVICE_VALUPS:I

    .line 39
    const/4 v0, 0x2

    sput v0, Lcom/valups/usbhost/UsbReceiver;->DEVICE_GLOVANE:I

    .line 40
    const/4 v0, 0x3

    sput v0, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SONY:I

    .line 52
    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .prologue
    const/16 v1, 0x20

    const/4 v2, 0x0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    .line 29
    new-array v0, v1, [I

    iput-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    .line 35
    sget v0, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SIANO:I

    iput v0, p0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    .line 53
    iput-boolean v2, p0, Lcom/valups/usbhost/UsbReceiver;->permissionRequested:Z

    .line 69
    new-instance v0, Lcom/valups/usbhost/UsbReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/UsbReceiver$1;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->mUsbReceiver:Landroid/content/BroadcastReceiver;

    .line 122
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    const/16 v1, 0x2483

    aput v1, v0, v2

    .line 123
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    const v1, 0xbeef

    aput v1, v0, v2

    .line 124
    const/4 v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    .line 125
    return-void
.end method

.method public constructor <init>(II)V
    .locals 3
    .param p1, "vid"    # I
    .param p2, "pid"    # I

    .prologue
    const/16 v2, 0x20

    const/4 v1, 0x0

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    .line 29
    new-array v0, v2, [I

    iput-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    .line 35
    sget v0, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SIANO:I

    iput v0, p0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    .line 53
    iput-boolean v1, p0, Lcom/valups/usbhost/UsbReceiver;->permissionRequested:Z

    .line 69
    new-instance v0, Lcom/valups/usbhost/UsbReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/usbhost/UsbReceiver$1;-><init>(Lcom/valups/usbhost/UsbReceiver;)V

    iput-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->mUsbReceiver:Landroid/content/BroadcastReceiver;

    .line 129
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    aput p1, v0, v1

    .line 130
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    aput p2, v0, v1

    .line 131
    const/4 v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    .line 132
    return-void
.end method


# virtual methods
.method public addProduct(II)V
    .locals 2
    .param p1, "vid"    # I
    .param p2, "pid"    # I

    .prologue
    .line 136
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    iget v1, p0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    aput p1, v0, v1

    .line 137
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    iget v1, p0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    aput p2, v0, v1

    .line 138
    iget v0, p0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    .line 139
    return-void
.end method

.method public addRequest(Landroid/hardware/usb/UsbRequest;)Z
    .locals 2
    .param p1, "request"    # Landroid/hardware/usb/UsbRequest;

    .prologue
    .line 372
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->E_in:Landroid/hardware/usb/UsbEndpoint;

    invoke-virtual {p1, v0, v1}, Landroid/hardware/usb/UsbRequest;->initialize(Landroid/hardware/usb/UsbDeviceConnection;Landroid/hardware/usb/UsbEndpoint;)Z

    move-result v0

    return v0
.end method

.method public connect()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v0, 0x1

    .line 263
    const-string v1, "UsbReceiver"

    const-string v2, "Checking Permission"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->usbManager:Landroid/hardware/usb/UsbManager;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 266
    iget-boolean v1, p0, Lcom/valups/usbhost/UsbReceiver;->permissionRequested:Z

    if-nez v1, :cond_1

    .line 268
    const-string v1, "UsbReceiver"

    const-string v2, "Has no permission, Requesting permission now"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->usbManager:Landroid/hardware/usb/UsbManager;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    iget-object v3, p0, Lcom/valups/usbhost/UsbReceiver;->mPermissionIntent:Landroid/app/PendingIntent;

    invoke-virtual {v1, v2, v3}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    .line 270
    iput-boolean v0, p0, Lcom/valups/usbhost/UsbReceiver;->permissionRequested:Z

    .line 276
    :goto_0
    const/4 v0, 0x0

    .line 309
    :cond_0
    :goto_1
    return v0

    .line 274
    :cond_1
    const-string v0, "UsbReceiver"

    const-string v1, "Permission already requested wait a moment"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 279
    :cond_2
    const-string v1, "UsbReceiver"

    const-string v2, "open Device"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->usbManager:Landroid/hardware/usb/UsbManager;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object v1

    iput-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 281
    iget v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v2, Lcom/valups/usbhost/UsbReceiver;->DEVICE_GLOVANE:I

    if-ne v1, v2, :cond_3

    .line 283
    const-string v1, "UsbReceiver"

    const-string v2, "Claim glovane interface"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->glovaneInterface:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v1, v2, v0}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    goto :goto_1

    .line 286
    :cond_3
    iget v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v2, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SONY:I

    if-ne v1, v2, :cond_0

    .line 288
    const-string v1, "UsbReceiver"

    const-string v2, "Claim SONY interface "

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->sonyInterface:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v1, v2, v0}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    goto :goto_1
.end method

.method public controlTransfer(IIII[BII)I
    .locals 9
    .param p1, "type"    # I
    .param p2, "request"    # I
    .param p3, "value"    # I
    .param p4, "index"    # I
    .param p5, "buffer"    # [B
    .param p6, "length"    # I
    .param p7, "timeout"    # I

    .prologue
    .line 361
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result v8

    .line 363
    .local v8, "ret":I
    return v8
.end method

.method public disconnect()V
    .locals 4

    .prologue
    .line 314
    const-string v1, "UsbReceiver"

    const-string v2, "disconnect"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    if-nez v1, :cond_1

    .line 330
    :cond_0
    :goto_0
    return-void

    .line 320
    :cond_1
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 326
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    if-eqz v1, :cond_0

    .line 327
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDeviceConnection;->close()V

    .line 328
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    goto :goto_0

    .line 322
    :cond_2
    const-string v1, "UsbReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Release interface "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v2, v0}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z

    .line 320
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public getNativeHandle()I
    .locals 1

    .prologue
    .line 367
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->getFileDescriptor()I

    move-result v0

    return v0
.end method

.method public getProductId()I
    .locals 1

    .prologue
    .line 64
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v0

    .line 66
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getVendorId()I
    .locals 1

    .prologue
    .line 57
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v0

    .line 59
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public initialize(Landroid/content/Context;)Z
    .locals 18
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 143
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 144
    .local v2, "context":Landroid/content/Context;
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lcom/valups/usbhost/UsbReceiver;->permissionRequested:Z

    .line 145
    const/4 v12, 0x0

    new-instance v13, Landroid/content/Intent;

    const-string v14, "com.android.example.USB_PERMISSION"

    invoke-direct {v13, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v14, 0x0

    invoke-static {v2, v12, v13, v14}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v12

    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->mPermissionIntent:Landroid/app/PendingIntent;

    .line 146
    new-instance v4, Landroid/content/IntentFilter;

    const-string v12, "com.android.example.USB_PERMISSION"

    invoke-direct {v4, v12}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 147
    .local v4, "filter":Landroid/content/IntentFilter;
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->mUsbReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v12, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 149
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->mUsbReceiver:Landroid/content/BroadcastReceiver;

    new-instance v13, Landroid/content/IntentFilter;

    const-string v14, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-direct {v13, v14}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12, v13}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 150
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->mUsbReceiver:Landroid/content/BroadcastReceiver;

    new-instance v13, Landroid/content/IntentFilter;

    const-string v14, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-direct {v13, v14}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12, v13}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 152
    const-string v12, "usb"

    invoke-virtual {v2, v12}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/hardware/usb/UsbManager;

    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->usbManager:Landroid/hardware/usb/UsbManager;

    .line 153
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->usbManager:Landroid/hardware/usb/UsbManager;

    if-nez v12, :cond_0

    .line 154
    const-string v12, "UsbReceiver"

    const-string v13, "USBManager is not found USB_SERVICE"

    invoke-static {v12, v13}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    :cond_0
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->usbManager:Landroid/hardware/usb/UsbManager;

    invoke-virtual {v12}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v7

    .line 157
    .local v7, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Landroid/hardware/usb/UsbDevice;>;"
    invoke-virtual {v7}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v3

    .line 158
    .local v3, "devices":[Ljava/lang/Object;
    if-eqz v3, :cond_1

    array-length v12, v3

    if-nez v12, :cond_2

    .line 159
    :cond_1
    const-string v12, "UsbReceiver"

    const-string v13, "No USB device in USBManager"

    invoke-static {v12, v13}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    :cond_2
    const-string v12, "UsbReceiver"

    const-string v13, "List of devices"

    invoke-static {v12, v13}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    array-length v13, v3

    const/4 v12, 0x0

    :goto_0
    if-lt v12, v13, :cond_4

    .line 167
    array-length v14, v3

    const/4 v12, 0x0

    move v13, v12

    :goto_1
    if-lt v13, v14, :cond_5

    .line 258
    :cond_3
    const/4 v12, 0x1

    return v12

    .line 162
    :cond_4
    aget-object v8, v3, v12

    .local v8, "o":Ljava/lang/Object;
    move-object v10, v8

    .line 163
    check-cast v10, Landroid/hardware/usb/UsbDevice;

    .line 164
    .local v10, "usbDevice":Landroid/hardware/usb/UsbDevice;
    const-string v14, "UsbReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "vid = "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, ", pid="

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 167
    .end local v8    # "o":Ljava/lang/Object;
    .end local v10    # "usbDevice":Landroid/hardware/usb/UsbDevice;
    :cond_5
    aget-object v8, v3, v13

    .line 168
    .restart local v8    # "o":Ljava/lang/Object;
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    move-object v10, v8

    .line 169
    check-cast v10, Landroid/hardware/usb/UsbDevice;

    .line 170
    .restart local v10    # "usbDevice":Landroid/hardware/usb/UsbDevice;
    const/4 v9, 0x0

    .local v9, "p":I
    :goto_2
    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/usbhost/UsbReceiver;->productCount:I

    if-lt v9, v12, :cond_7

    .line 254
    :cond_6
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    if-nez v12, :cond_3

    .line 167
    add-int/lit8 v12, v13, 0x1

    move v13, v12

    goto :goto_1

    .line 172
    :cond_7
    const-string v12, "UsbReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "USB device check against "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    move-object/from16 v16, v0

    aget v16, v16, v9

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, ", "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    move-object/from16 v16, v0

    aget v16, v16, v9

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    aget v15, v15, v9

    if-ne v12, v15, :cond_12

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v12

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    aget v15, v15, v9

    if-ne v12, v15, :cond_12

    .line 175
    const-string v12, "UsbReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "Device found : "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, " , with vender="

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/usbhost/UsbReceiver;->vendorIDs:[I

    move-object/from16 v16, v0

    aget v16, v16, v9

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, ", product="

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/usbhost/UsbReceiver;->productIDs:[I

    move-object/from16 v16, v0

    aget v16, v16, v9

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    move-object/from16 v0, p0

    iput-object v10, v0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    .line 177
    const-string v12, "UsbReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "Interface count = "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v16}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_3
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v12}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v12

    if-ge v5, v12, :cond_6

    .line 180
    move-object/from16 v0, p0

    iget-object v12, v0, Lcom/valups/usbhost/UsbReceiver;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v12, v5}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v11

    .line 181
    .local v11, "usbInterface":Landroid/hardware/usb/UsbInterface;
    const-string v12, "UsbReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "EndPoint count = "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const/4 v6, 0x0

    .local v6, "j":I
    :goto_4
    invoke-virtual {v11}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v12

    if-lt v6, v12, :cond_8

    .line 178
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 184
    :cond_8
    invoke-virtual {v11, v6}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v1

    .line 185
    .local v1, "E":Landroid/hardware/usb/UsbEndpoint;
    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v12

    packed-switch v12, :pswitch_data_0

    .line 182
    :cond_9
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 188
    :pswitch_0
    const-string v15, "UsbReceiver"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v16, "INT_XFER_INT endpoint Endpoint number="

    move-object/from16 v0, v16

    invoke-direct {v12, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getEndpointNumber()I

    move-result v16

    move/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v16, ", "

    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v12

    const/16 v17, 0x80

    move/from16 v0, v17

    if-ne v12, v0, :cond_a

    const-string v12, "IN"

    :goto_6
    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v15, v12}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_int:Landroid/hardware/usb/UsbEndpoint;

    goto :goto_5

    .line 188
    :cond_a
    const-string v12, "OUT"

    goto :goto_6

    .line 192
    :pswitch_1
    const-string v15, "UsbReceiver"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v16, "INT_XFER_CONTROL endpoint Endpoint number="

    move-object/from16 v0, v16

    invoke-direct {v12, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getEndpointNumber()I

    move-result v16

    move/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v16, ", "

    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v12

    const/16 v17, 0x80

    move/from16 v0, v17

    if-ne v12, v0, :cond_b

    const-string v12, "IN"

    :goto_7
    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v15, v12}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    const-string v12, "OUT"

    goto :goto_7

    .line 195
    :pswitch_2
    const-string v15, "UsbReceiver"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v16, "INT_XFER_ISOC endpoint Endpoint number="

    move-object/from16 v0, v16

    invoke-direct {v12, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getEndpointNumber()I

    move-result v16

    move/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v16, ", "

    move-object/from16 v0, v16

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v12

    const/16 v17, 0x80

    move/from16 v0, v17

    if-ne v12, v0, :cond_c

    const-string v12, "IN"

    :goto_8
    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v15, v12}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_c
    const-string v12, "OUT"

    goto :goto_8

    .line 198
    :pswitch_3
    invoke-virtual {v1}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v12

    const/16 v15, 0x80

    if-ne v12, v15, :cond_f

    .line 200
    const-string v12, "UsbReceiver"

    const-string v15, "INT_BULK IN endpoint"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v15, Lcom/valups/usbhost/UsbReceiver;->DEVICE_GLOVANE:I

    if-ne v12, v15, :cond_d

    .line 203
    const/4 v12, 0x1

    if-ne v5, v12, :cond_9

    if-nez v6, :cond_9

    .line 205
    const-string v12, "UsbReceiver"

    const-string v15, "Set as INPUT Endpoint GLOVANE"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_in:Landroid/hardware/usb/UsbEndpoint;

    goto/16 :goto_5

    .line 209
    :cond_d
    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v15, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SONY:I

    if-ne v12, v15, :cond_e

    .line 211
    const-string v12, "UsbReceiver"

    const-string v15, "Set as Input Endpoint SONY"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_in:Landroid/hardware/usb/UsbEndpoint;

    .line 213
    move-object/from16 v0, p0

    iput-object v11, v0, Lcom/valups/usbhost/UsbReceiver;->sonyInterface:Landroid/hardware/usb/UsbInterface;

    goto/16 :goto_5

    .line 217
    :cond_e
    const-string v12, "UsbReceiver"

    const-string v15, "Set as INPUT Endpoint"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_in:Landroid/hardware/usb/UsbEndpoint;

    goto/16 :goto_5

    .line 223
    :cond_f
    const-string v12, "UsbReceiver"

    const-string v15, "INT_BULK OUT endpoint"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v15, Lcom/valups/usbhost/UsbReceiver;->DEVICE_GLOVANE:I

    if-ne v12, v15, :cond_10

    .line 226
    const/4 v12, 0x1

    if-ne v5, v12, :cond_9

    const/4 v12, 0x1

    if-ne v6, v12, :cond_9

    .line 228
    const-string v12, "UsbReceiver"

    const-string v15, "Set as OUTPUT Endpoint GLOVANE"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_out:Landroid/hardware/usb/UsbEndpoint;

    .line 230
    move-object/from16 v0, p0

    iput-object v11, v0, Lcom/valups/usbhost/UsbReceiver;->glovaneInterface:Landroid/hardware/usb/UsbInterface;

    goto/16 :goto_5

    .line 233
    :cond_10
    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v15, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SONY:I

    if-ne v12, v15, :cond_11

    .line 235
    const-string v12, "UsbReceiver"

    const-string v15, "Set as OUTPUT Endpoint SONY"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_out:Landroid/hardware/usb/UsbEndpoint;

    goto/16 :goto_5

    .line 240
    :cond_11
    const-string v12, "UsbReceiver"

    const-string v15, "Set as OUTPUT Endpoint"

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/valups/usbhost/UsbReceiver;->E_out:Landroid/hardware/usb/UsbEndpoint;

    goto/16 :goto_5

    .line 251
    .end local v1    # "E":Landroid/hardware/usb/UsbEndpoint;
    .end local v5    # "i":I
    .end local v6    # "j":I
    .end local v11    # "usbInterface":Landroid/hardware/usb/UsbInterface;
    :cond_12
    const-string v12, "UsbReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "Not my device vendorId="

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, ", productId="

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v10}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v12, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_2

    .line 185
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method

.method public read([B)I
    .locals 5
    .param p1, "buf"    # [B

    .prologue
    .line 334
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    if-nez v1, :cond_0

    .line 335
    const/4 v0, -0x1

    .line 343
    :goto_0
    return v0

    .line 337
    :cond_0
    iget v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    sget v2, Lcom/valups/usbhost/UsbReceiver;->DEVICE_SONY:I

    if-ne v1, v2, :cond_1

    .line 339
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->E_in:Landroid/hardware/usb/UsbEndpoint;

    array-length v3, p1

    const/16 v4, 0x64

    invoke-virtual {v1, v2, p1, v3, v4}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v0

    .line 340
    .local v0, "ret":I
    goto :goto_0

    .line 342
    .end local v0    # "ret":I
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->E_in:Landroid/hardware/usb/UsbEndpoint;

    array-length v3, p1

    const/16 v4, 0xc8

    invoke-virtual {v1, v2, p1, v3, v4}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v0

    .line 343
    .restart local v0    # "ret":I
    goto :goto_0
.end method

.method public setDeviceEvent(Lcom/valups/usbhost/DeviceEvent;)V
    .locals 0
    .param p1, "e"    # Lcom/valups/usbhost/DeviceEvent;

    .prologue
    .line 48
    iput-object p1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceEvent:Lcom/valups/usbhost/DeviceEvent;

    .line 49
    return-void
.end method

.method public waitRequest()Landroid/hardware/usb/UsbRequest;
    .locals 1

    .prologue
    .line 377
    iget-object v0, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->requestWait()Landroid/hardware/usb/UsbRequest;

    move-result-object v0

    return-object v0
.end method

.method public write([B)I
    .locals 5
    .param p1, "buf"    # [B

    .prologue
    .line 348
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    if-nez v1, :cond_1

    .line 349
    const/4 v0, -0x1

    .line 356
    :cond_0
    :goto_0
    return v0

    .line 351
    :cond_1
    iget-object v1, p0, Lcom/valups/usbhost/UsbReceiver;->deviceConnection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/valups/usbhost/UsbReceiver;->E_out:Landroid/hardware/usb/UsbEndpoint;

    array-length v3, p1

    const/16 v4, 0x1f4

    invoke-virtual {v1, v2, p1, v3, v4}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result v0

    .line 352
    .local v0, "ret":I
    array-length v1, p1

    if-eq v1, v0, :cond_0

    .line 354
    const-string v1, "UsbReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot write fully "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes should be written, but only "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
