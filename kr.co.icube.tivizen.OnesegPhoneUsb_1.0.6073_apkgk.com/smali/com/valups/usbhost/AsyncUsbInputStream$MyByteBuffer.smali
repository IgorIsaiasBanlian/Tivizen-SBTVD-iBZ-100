.class public Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;
.super Ljava/lang/Object;
.source "AsyncUsbInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AsyncUsbInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyByteBuffer"
.end annotation


# instance fields
.field public buffer:Ljava/nio/ByteBuffer;

.field public length:I

.field public request:Landroid/hardware/usb/UsbRequest;

.field final synthetic this$0:Lcom/valups/usbhost/AsyncUsbInputStream;


# direct methods
.method public constructor <init>(Lcom/valups/usbhost/AsyncUsbInputStream;)V
    .locals 0

    .prologue
    .line 19
    iput-object p1, p0, Lcom/valups/usbhost/AsyncUsbInputStream$MyByteBuffer;->this$0:Lcom/valups/usbhost/AsyncUsbInputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
