.class public Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;
.super Ljava/lang/Object;
.source "BufferedUsbInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/BufferedUsbInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyByteBuffer"
.end annotation


# instance fields
.field public buffer:[B

.field public length:I

.field final synthetic this$0:Lcom/valups/usbhost/BufferedUsbInputStream;


# direct methods
.method public constructor <init>(Lcom/valups/usbhost/BufferedUsbInputStream;)V
    .locals 0

    .prologue
    .line 14
    iput-object p1, p0, Lcom/valups/usbhost/BufferedUsbInputStream$MyByteBuffer;->this$0:Lcom/valups/usbhost/BufferedUsbInputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
