.class public Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;
.super Ljava/lang/Object;
.source "AndroidUsbGlovaneReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;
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

.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V
    .locals 0

    .prologue
    .line 87
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
