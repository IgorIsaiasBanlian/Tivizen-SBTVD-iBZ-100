.class public abstract Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;
.super Ljava/lang/Object;
.source "MgGLYUVShader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediagram/demuxplayer/MgGLYUVShader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x404
    name = "YUVVideoFrame"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediagram/demuxplayer/MgGLYUVShader;


# direct methods
.method protected constructor <init>(Lcom/mediagram/demuxplayer/MgGLYUVShader;)V
    .locals 0

    .prologue
    .line 370
    iput-object p1, p0, Lcom/mediagram/demuxplayer/MgGLYUVShader$YUVVideoFrame;->this$0:Lcom/mediagram/demuxplayer/MgGLYUVShader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract getAspectH()F
.end method

.method abstract getAspectW()F
.end method

.method abstract getSerial()I
.end method

.method abstract getSurfaceHeight()I
.end method

.method abstract getSurfaceWidth()I
.end method

.method abstract getUBuffer()Ljava/nio/ByteBuffer;
.end method

.method abstract getVBuffer()Ljava/nio/ByteBuffer;
.end method

.method abstract getVideoHeight()I
.end method

.method abstract getVideoWidth()I
.end method

.method abstract getYBuffer()Ljava/nio/ByteBuffer;
.end method
