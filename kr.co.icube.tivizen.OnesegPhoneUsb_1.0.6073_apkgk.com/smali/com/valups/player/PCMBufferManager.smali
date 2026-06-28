.class Lcom/valups/player/PCMBufferManager;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field m_FreeQueue:Lcom/valups/player/PCMQueue;

.field m_PlayQueue:Lcom/valups/player/PCMQueue;

.field m_nBufferSizeInBytes:I

.field m_nMaxQueueSize:I


# direct methods
.method constructor <init>(II)V
    .locals 4
    .param p1, "BufferSizeInBytes"    # I
    .param p2, "NumberOfQueue"    # I

    .prologue
    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput p1, p0, Lcom/valups/player/PCMBufferManager;->m_nBufferSizeInBytes:I

    .line 75
    iput p2, p0, Lcom/valups/player/PCMBufferManager;->m_nMaxQueueSize:I

    .line 77
    new-instance v1, Lcom/valups/player/PCMQueue;

    invoke-direct {v1}, Lcom/valups/player/PCMQueue;-><init>()V

    iput-object v1, p0, Lcom/valups/player/PCMBufferManager;->m_FreeQueue:Lcom/valups/player/PCMQueue;

    .line 78
    new-instance v1, Lcom/valups/player/PCMQueue;

    invoke-direct {v1}, Lcom/valups/player/PCMQueue;-><init>()V

    iput-object v1, p0, Lcom/valups/player/PCMBufferManager;->m_PlayQueue:Lcom/valups/player/PCMQueue;

    .line 80
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget v1, p0, Lcom/valups/player/PCMBufferManager;->m_nMaxQueueSize:I

    if-lt v0, v1, :cond_0

    .line 84
    return-void

    .line 82
    :cond_0
    iget-object v1, p0, Lcom/valups/player/PCMBufferManager;->m_FreeQueue:Lcom/valups/player/PCMQueue;

    new-instance v2, Lcom/valups/player/PCMBuffer;

    iget v3, p0, Lcom/valups/player/PCMBufferManager;->m_nBufferSizeInBytes:I

    invoke-direct {v2, v3}, Lcom/valups/player/PCMBuffer;-><init>(I)V

    invoke-virtual {v1, v2}, Lcom/valups/player/PCMQueue;->Insert(Lcom/valups/player/PCMBuffer;)V

    .line 80
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method Acquire()Lcom/valups/player/PCMBuffer;
    .locals 1

    .prologue
    .line 88
    iget-object v0, p0, Lcom/valups/player/PCMBufferManager;->m_FreeQueue:Lcom/valups/player/PCMQueue;

    invoke-virtual {v0}, Lcom/valups/player/PCMQueue;->Delete()Lcom/valups/player/PCMBuffer;

    move-result-object v0

    return-object v0
.end method

.method Clear()V
    .locals 1

    .prologue
    .line 105
    :goto_0
    invoke-virtual {p0}, Lcom/valups/player/PCMBufferManager;->GetFilled()Lcom/valups/player/PCMBuffer;

    move-result-object v0

    .local v0, "Buffer":Lcom/valups/player/PCMBuffer;
    if-nez v0, :cond_0

    .line 107
    return-void

    .line 106
    :cond_0
    invoke-virtual {p0, v0}, Lcom/valups/player/PCMBufferManager;->Release(Lcom/valups/player/PCMBuffer;)V

    goto :goto_0
.end method

.method Fill(Lcom/valups/player/PCMBuffer;)V
    .locals 1
    .param p1, "Buffer"    # Lcom/valups/player/PCMBuffer;

    .prologue
    .line 92
    iget-object v0, p0, Lcom/valups/player/PCMBufferManager;->m_PlayQueue:Lcom/valups/player/PCMQueue;

    invoke-virtual {v0, p1}, Lcom/valups/player/PCMQueue;->Insert(Lcom/valups/player/PCMBuffer;)V

    .line 93
    return-void
.end method

.method GetFilled()Lcom/valups/player/PCMBuffer;
    .locals 1

    .prologue
    .line 96
    iget-object v0, p0, Lcom/valups/player/PCMBufferManager;->m_PlayQueue:Lcom/valups/player/PCMQueue;

    invoke-virtual {v0}, Lcom/valups/player/PCMQueue;->Delete()Lcom/valups/player/PCMBuffer;

    move-result-object v0

    return-object v0
.end method

.method Release(Lcom/valups/player/PCMBuffer;)V
    .locals 1
    .param p1, "Buffer"    # Lcom/valups/player/PCMBuffer;

    .prologue
    .line 100
    iget-object v0, p0, Lcom/valups/player/PCMBufferManager;->m_FreeQueue:Lcom/valups/player/PCMQueue;

    invoke-virtual {v0, p1}, Lcom/valups/player/PCMQueue;->Insert(Lcom/valups/player/PCMBuffer;)V

    .line 101
    return-void
.end method
