.class Lcom/valups/cdcacm/AndroidArcReceiver$1;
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
.field alreadyDetached:Z

.field final synthetic this$0:Lcom/valups/cdcacm/AndroidArcReceiver;


# direct methods
.method constructor <init>(Lcom/valups/cdcacm/AndroidArcReceiver;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/cdcacm/AndroidArcReceiver$1;->this$0:Lcom/valups/cdcacm/AndroidArcReceiver;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver$1;->alreadyDetached:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 75
    const-string v0, "AndroidArcReceiver"

    const-string v1, "checkResponse"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    iget-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver$1;->alreadyDetached:Z

    if-nez v0, :cond_0

    .line 78
    const-string v0, "AndroidArcReceiver"

    const-string v1, "Go DEVICE_EVENT"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver$1;->alreadyDetached:Z

    .line 80
    iget-object v0, p0, Lcom/valups/cdcacm/AndroidArcReceiver$1;->this$0:Lcom/valups/cdcacm/AndroidArcReceiver;

    const/16 v1, 0x3ed

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/cdcacm/AndroidArcReceiver;->pushEvent(III)I

    .line 82
    :cond_0
    return-void
.end method
