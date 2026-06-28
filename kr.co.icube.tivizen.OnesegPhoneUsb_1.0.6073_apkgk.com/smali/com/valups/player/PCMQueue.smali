.class Lcom/valups/player/PCMQueue;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field m_Queue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/player/PCMBuffer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/player/PCMQueue;->m_Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 51
    return-void
.end method


# virtual methods
.method Delete()Lcom/valups/player/PCMBuffer;
    .locals 1

    .prologue
    .line 60
    iget-object v0, p0, Lcom/valups/player/PCMQueue;->m_Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/valups/player/PCMQueue;->m_Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/player/PCMBuffer;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method Insert(Lcom/valups/player/PCMBuffer;)V
    .locals 1
    .param p1, "pb"    # Lcom/valups/player/PCMBuffer;

    .prologue
    .line 56
    iget-object v0, p0, Lcom/valups/player/PCMQueue;->m_Queue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 57
    return-void
.end method
