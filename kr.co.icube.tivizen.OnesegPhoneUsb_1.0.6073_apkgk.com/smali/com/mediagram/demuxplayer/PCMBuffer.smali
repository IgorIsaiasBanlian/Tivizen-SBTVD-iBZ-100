.class Lcom/mediagram/demuxplayer/PCMBuffer;
.super Ljava/lang/Object;
.source "AudioRenderer.java"


# instance fields
.field count:I

.field data:[S


# direct methods
.method constructor <init>(I)V
    .locals 1
    .param p1, "bufferSizeInBytes"    # I

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    div-int/lit8 v0, p1, 0x2

    new-array v0, v0, [S

    iput-object v0, p0, Lcom/mediagram/demuxplayer/PCMBuffer;->data:[S

    const/4 v0, 0x0

    iput v0, p0, Lcom/mediagram/demuxplayer/PCMBuffer;->count:I

    return-void
.end method
