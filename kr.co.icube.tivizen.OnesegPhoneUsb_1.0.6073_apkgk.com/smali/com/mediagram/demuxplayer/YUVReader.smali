.class public abstract Lcom/mediagram/demuxplayer/YUVReader;
.super Ljava/lang/Object;
.source "YUVReader.java"


# instance fields
.field protected mAspectH:F

.field protected mAspectW:F

.field protected mHeight:I

.field protected mSerial:I

.field protected mUBuffer:Ljava/nio/ByteBuffer;

.field protected mUData:[B

.field protected mVBuffer:Ljava/nio/ByteBuffer;

.field protected mVData:[B

.field protected mWidth:I

.field protected mYBuffer:Ljava/nio/ByteBuffer;

.field protected mYData:[B


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/high16 v0, 0x41800000    # 16.0f

    iput v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mAspectW:F

    .line 23
    const/high16 v0, 0x41100000    # 9.0f

    iput v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mAspectH:F

    .line 14
    return-void
.end method


# virtual methods
.method public getAspectH()F
    .locals 1

    .prologue
    .line 30
    iget v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mAspectH:F

    return v0
.end method

.method public getAspectW()F
    .locals 1

    .prologue
    .line 29
    iget v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mAspectW:F

    return v0
.end method

.method public getHeight()I
    .locals 1

    .prologue
    .line 32
    iget v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mHeight:I

    return v0
.end method

.method public getSerial()I
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mSerial:I

    return v0
.end method

.method public getUBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mUBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getVBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mVBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .prologue
    .line 31
    iget v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mWidth:I

    return v0
.end method

.method public getYBuffer()Ljava/nio/ByteBuffer;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/mediagram/demuxplayer/YUVReader;->mYBuffer:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method abstract read()Z
.end method

.method abstract readIf()Z
.end method
