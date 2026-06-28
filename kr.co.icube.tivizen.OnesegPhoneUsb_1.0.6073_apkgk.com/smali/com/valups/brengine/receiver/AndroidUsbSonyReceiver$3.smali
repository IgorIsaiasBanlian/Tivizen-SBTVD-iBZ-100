.class Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;
.super Ljava/lang/Object;
.source "AndroidUsbSonyReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->start()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;


# direct methods
.method constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 195
    const/4 v1, 0x3

    new-array v0, v1, [I

    .line 196
    .local v0, "params":[I
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    invoke-virtual {v1, v0}, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->ndkGetSignalInfo([I)I

    move-result v1

    if-nez v1, :cond_0

    .line 198
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    const/4 v2, 0x0

    aget v2, v0, v2

    add-int/lit16 v2, v2, 0x1f4

    div-int/lit16 v2, v2, 0x3e8

    iput v2, v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->InbandPower:I

    .line 199
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    const/4 v2, 0x1

    aget v2, v0, v2

    iput v2, v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->SNR:I

    .line 200
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    const/4 v2, 0x2

    aget v2, v0, v2

    add-int/lit8 v2, v2, 0x32

    div-int/lit8 v2, v2, 0x64

    iput v2, v1, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->BER:I

    .line 202
    :cond_0
    const-string v1, "AndroidUsbSonyReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SES STAT, SNR:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->SNR:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", BER:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$3;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    iget v3, v3, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;->BER:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    return-void
.end method
