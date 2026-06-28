.class public Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;
.super Ljava/lang/Object;
.source "AndroidUsbSonyReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;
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

.field public bIsTryToSetPlayMode:Z

.field public bIsTryToStop:Z

.field public bIsTryToTune:Z

.field public bIsTuned:Z

.field public batteryPowerLevel:B

.field public signalPowerLevel:B

.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V
    .locals 0

    .prologue
    .line 31
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$TStatus;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
