.class Lcom/valups/util/StreamBuffer$1;
.super Ljava/lang/Object;
.source "StreamBuffer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/util/StreamBuffer;-><init>(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/util/StreamBuffer;


# direct methods
.method constructor <init>(Lcom/valups/util/StreamBuffer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/util/StreamBuffer$1;->this$0:Lcom/valups/util/StreamBuffer;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 52
    const-string v0, "StreamBuffer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Statistics : overflow="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/valups/util/StreamBuffer$1;->this$0:Lcom/valups/util/StreamBuffer;

    invoke-static {v2}, Lcom/valups/util/StreamBuffer;->access$0(Lcom/valups/util/StreamBuffer;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", bufferChangeCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/valups/util/StreamBuffer$1;->this$0:Lcom/valups/util/StreamBuffer;

    invoke-static {v2}, Lcom/valups/util/StreamBuffer;->access$1(Lcom/valups/util/StreamBuffer;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 53
    const-string v2, ", bufferUsageBytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/valups/util/StreamBuffer$1;->this$0:Lcom/valups/util/StreamBuffer;

    invoke-static {v2}, Lcom/valups/util/StreamBuffer;->access$2(Lcom/valups/util/StreamBuffer;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 52
    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    return-void
.end method
