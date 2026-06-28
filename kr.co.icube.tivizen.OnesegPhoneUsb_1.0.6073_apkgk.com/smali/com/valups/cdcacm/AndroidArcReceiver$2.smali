.class Lcom/valups/cdcacm/AndroidArcReceiver$2;
.super Ljava/lang/Object;
.source "AndroidArcReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/cdcacm/AndroidArcReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/cdcacm/AndroidArcReceiver;


# direct methods
.method constructor <init>(Lcom/valups/cdcacm/AndroidArcReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/cdcacm/AndroidArcReceiver$2;->this$0:Lcom/valups/cdcacm/AndroidArcReceiver;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 93
    const-string v0, "AndroidArcReceiver"

    const-string v1, "checkConnection"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver$2;->this$0:Lcom/valups/cdcacm/AndroidArcReceiver;

    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createGetDevInfoPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/cdcacm/AndroidArcReceiver;->access$0(Lcom/valups/cdcacm/AndroidArcReceiver;Lcom/valups/protocol/udp/CommandPacket;)Z

    .line 95
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver$2;->this$0:Lcom/valups/cdcacm/AndroidArcReceiver;

    iget-object v0, v0, Lcom/valups/cdcacm/AndroidArcReceiver;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/valups/cdcacm/AndroidArcReceiver$2;->this$0:Lcom/valups/cdcacm/AndroidArcReceiver;

    iget-object v1, v1, Lcom/valups/cdcacm/AndroidArcReceiver;->checkResponse:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 96
    return-void
.end method
