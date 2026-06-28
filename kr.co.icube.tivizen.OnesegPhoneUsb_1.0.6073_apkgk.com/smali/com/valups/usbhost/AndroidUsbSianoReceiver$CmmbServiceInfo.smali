.class public Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AndroidUsbSianoReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "CmmbServiceInfo"
.end annotation


# instance fields
.field public serviceHandle:I

.field public serviceId:I

.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;


# direct methods
.method protected constructor <init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V
    .locals 0

    .prologue
    .line 702
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$CmmbServiceInfo;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
