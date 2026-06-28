.class public Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;
.super Ljava/lang/Object;
.source "AndroidUsbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AndroidUsbReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TStatus"
.end annotation


# instance fields
.field public bIsConnected:Z

.field public bIsInReceive:Z

.field public bIsTryToConnect:Z

.field public bIsTryToDisconnect:Z

.field public bIsTryToReceive:Z

.field public bIsTryToStop:Z

.field public bIsTryToTune:Z

.field public bIsTuned:Z

.field public batteryPowerLevel:B

.field public signalPowerLevel:B

.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbReceiver;


# direct methods
.method public constructor <init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V
    .locals 0

    .prologue
    .line 117
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
