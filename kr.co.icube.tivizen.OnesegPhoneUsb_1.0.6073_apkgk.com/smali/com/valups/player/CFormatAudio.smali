.class Lcom/valups/player/CFormatAudio;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field public m_nBitsPerSample:I

.field public m_nChannels:I

.field public m_nSampleRate:I

.field public m_nSamplesPerFrame:I


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput v0, p0, Lcom/valups/player/CFormatAudio;->m_nSampleRate:I

    .line 31
    iput v0, p0, Lcom/valups/player/CFormatAudio;->m_nChannels:I

    .line 32
    iput v0, p0, Lcom/valups/player/CFormatAudio;->m_nSamplesPerFrame:I

    .line 33
    iput v0, p0, Lcom/valups/player/CFormatAudio;->m_nBitsPerSample:I

    .line 34
    return-void
.end method
