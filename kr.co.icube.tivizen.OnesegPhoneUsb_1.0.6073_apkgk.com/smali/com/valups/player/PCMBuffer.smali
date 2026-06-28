.class Lcom/valups/player/PCMBuffer;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field m_nBufferSize:I

.field m_nDataLen:I

.field m_pData:[B


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "BufferSizeInBytes"    # I

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/valups/player/PCMBuffer;->m_nBufferSize:I

    .line 46
    iget v0, p0, Lcom/valups/player/PCMBuffer;->m_nBufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/valups/player/PCMBuffer;->m_pData:[B

    .line 47
    const/4 v0, 0x0

    iput v0, p0, Lcom/valups/player/PCMBuffer;->m_nDataLen:I

    .line 48
    return-void
.end method
