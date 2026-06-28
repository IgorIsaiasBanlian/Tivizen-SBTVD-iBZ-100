.class Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;
.super Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;
.source "GLES20VideoRenderer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediagram/demuxplayer/GLES20VideoRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GLES20VYUVVideoFrame"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

.field yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;


# direct methods
.method constructor <init>(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;Lcom/mediagram/demuxplayer/YUVReaderOwner;)V
    .locals 0
    .param p2, "yo"    # Lcom/mediagram/demuxplayer/YUVReaderOwner;

    .prologue
    .line 67
    iput-object p1, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

    invoke-direct {p0, p1}, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;-><init>(Lcom/mediagram/demuxplayer/MgGLYUVShader;)V

    iput-object p2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    return-void
.end method


# virtual methods
.method getAspectH()F
    .locals 3

    .prologue
    .line 74
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

    invoke-static {v2}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->access$1(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;)F

    move-result v0

    .local v0, "h":F
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v1

    .local v1, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/YUVReader;->getAspectH()F

    move-result v0

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return v0
.end method

.method getAspectW()F
    .locals 3

    .prologue
    .line 73
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

    invoke-static {v2}, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->access$0(Lcom/mediagram/demuxplayer/GLES20VideoRenderer;)F

    move-result v1

    .local v1, "w":F
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->getAspectW()F

    move-result v1

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return v1
.end method

.method getSerial()I
    .locals 3

    .prologue
    .line 68
    const/4 v1, 0x0

    .local v1, "serial":I
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->getSerial()I

    move-result v1

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return v1
.end method

.method getSurfaceHeight()I
    .locals 1

    .prologue
    .line 72
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

    iget v0, v0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceHeight:I

    return v0
.end method

.method getSurfaceWidth()I
    .locals 1

    .prologue
    .line 71
    iget-object v0, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->this$0:Lcom/mediagram/demuxplayer/GLES20VideoRenderer;

    iget v0, v0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer;->surfaceWidth:I

    return v0
.end method

.method getUBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    .prologue
    .line 76
    const/4 v1, 0x0

    .local v1, "u":Ljava/nio/ByteBuffer;
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->getUBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return-object v1
.end method

.method getVBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    .prologue
    .line 77
    const/4 v1, 0x0

    .local v1, "v":Ljava/nio/ByteBuffer;
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->getVBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return-object v1
.end method

.method getVideoHeight()I
    .locals 3

    .prologue
    .line 70
    const/4 v0, 0x0

    .local v0, "height":I
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v1

    .local v1, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/YUVReader;->getHeight()I

    move-result v0

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return v0
.end method

.method getVideoWidth()I
    .locals 3

    .prologue
    .line 69
    const/4 v1, 0x0

    .local v1, "width":I
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return v1
.end method

.method getYBuffer()Ljava/nio/ByteBuffer;
    .locals 3

    .prologue
    .line 75
    const/4 v1, 0x0

    .local v1, "y":Ljava/nio/ByteBuffer;
    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->acquire()Lcom/mediagram/demuxplayer/YUVReader;

    move-result-object v0

    .local v0, "reader":Lcom/mediagram/demuxplayer/YUVReader;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/YUVReader;->getYBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/mediagram/demuxplayer/GLES20VideoRenderer$GLES20VYUVVideoFrame;->yuvOwner:Lcom/mediagram/demuxplayer/YUVReaderOwner;

    invoke-interface {v2}, Lcom/mediagram/demuxplayer/YUVReaderOwner;->release()V

    :cond_0
    return-object v1
.end method
