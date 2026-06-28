.class Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;
.super Ljava/lang/Object;
.source "MGOneSegBrzPlayerCallbacks.java"

# interfaces
.implements Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;


# static fields
.field static final TAG:Ljava/lang/String; = "MGOneSegBrzPlayerCallbacks"


# instance fields
.field private _hgt:I

.field private _wdt:I

.field private _xRatio:I

.field private _yRatio:I

.field private epgCount:I

.field private lastEpgCount:I

.field updateEpg:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;

    invoke-direct {v0, p0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;-><init>(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)V

    iput-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->updateEpg:Ljava/lang/Runnable;

    .line 68
    iput v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->epgCount:I

    .line 69
    iput v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->lastEpgCount:I

    .line 70
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->updateEpg:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 71
    return-void
.end method

.method private Sleep(J)V
    .locals 1
    .param p1, "sleepInterval"    # J

    .prologue
    .line 37
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    :goto_0
    return-void

    .line 38
    :catch_0
    move-exception v0

    .line 40
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method static synthetic access$0(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;J)V
    .locals 1

    .prologue
    .line 35
    invoke-direct {p0, p1, p2}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->Sleep(J)V

    return-void
.end method

.method static synthetic access$1(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)I
    .locals 1

    .prologue
    .line 27
    iget v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->epgCount:I

    return v0
.end method

.method static synthetic access$2(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)I
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->lastEpgCount:I

    return v0
.end method

.method static synthetic access$3()V
    .locals 0

    .prologue
    .line 19
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyEpgReady()V

    return-void
.end method

.method static synthetic access$4(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;I)V
    .locals 0

    .prologue
    .line 27
    iput p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->epgCount:I

    return-void
.end method

.method static synthetic access$5(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;I)V
    .locals 0

    .prologue
    .line 28
    iput p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->lastEpgCount:I

    return-void
.end method

.method private arrayToString([B)Ljava/lang/String;
    .locals 2
    .param p1, "array"    # [B

    .prologue
    .line 78
    if-eqz p1, :cond_0

    const/4 v0, 0x0

    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->arrayToString([BII)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private arrayToString([BII)Ljava/lang/String;
    .locals 1
    .param p1, "array"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 74
    invoke-static {p1, p2, p3}, Lcom/mediagram/demuxplayer/ARIBString;->aribToUtf([BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private clearCaption()V
    .locals 0

    .prologue
    .line 83
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyClearCaption()V

    .line 84
    return-void
.end method

.method private static native notifyAudioStartStreaming()V
.end method

.method private static native notifyAudioStopStreaming()V
.end method

.method private static native notifyBufferingUpdate(I)V
.end method

.method private static native notifyCaptionShowByte(J[BII)V
.end method

.method private static native notifyClearCaption()V
.end method

.method private static native notifyEpgReady()V
.end method

.method private static native notifyError(I)V
.end method

.method private static native notifyServiceNameByte([BII)V
.end method

.method private static native notifyVideoSizeChanged(II)V
.end method

.method private static native notifyVideoStartStreaming()V
.end method

.method private static native notifyVideoStopStreaming()V
.end method


# virtual methods
.method public onAudioStartStreaming()V
    .locals 0

    .prologue
    .line 115
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyAudioStartStreaming()V

    .line 116
    return-void
.end method

.method public onAudioStopStreaming()V
    .locals 0

    .prologue
    .line 120
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyAudioStopStreaming()V

    .line 121
    return-void
.end method

.method public onBufferingUpdate(I)V
    .locals 0
    .param p1, "param"    # I

    .prologue
    .line 158
    invoke-static {p1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyBufferingUpdate(I)V

    .line 159
    return-void
.end method

.method public onCaptionShow(J[B)V
    .locals 3
    .param p1, "pts"    # J
    .param p3, "encodedCaption"    # [B

    .prologue
    const/4 v2, 0x0

    .line 94
    aget-byte v0, p3, v2

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    .line 95
    invoke-direct {p0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->clearCaption()V

    .line 96
    const/4 v0, 0x1

    array-length v1, p3

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, p2, p3, v0, v1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyCaptionShowByte(J[BII)V

    .line 101
    :goto_0
    return-void

    .line 98
    :cond_0
    array-length v0, p3

    invoke-static {p1, p2, p3, v2, v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyCaptionShowByte(J[BII)V

    goto :goto_0
.end method

.method public onEPGReady()V
    .locals 1

    .prologue
    .line 173
    iget v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->epgCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->epgCount:I

    .line 175
    return-void
.end method

.method public onError(I)V
    .locals 0
    .param p1, "param"    # I

    .prologue
    .line 162
    invoke-static {p1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyError(I)V

    .line 163
    return-void
.end method

.method public onNetworkName([B)V
    .locals 0
    .param p1, "networkName"    # [B

    .prologue
    .line 187
    return-void
.end method

.method public onServiceName([BI)V
    .locals 1
    .param p1, "serviceName"    # [B
    .param p2, "remoteKeyID"    # I

    .prologue
    .line 180
    array-length v0, p1

    invoke-static {p1, v0, p2}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyServiceNameByte([BII)V

    .line 181
    return-void
.end method

.method public onSurfaceChanged()V
    .locals 0

    .prologue
    .line 167
    return-void
.end method

.method public onTimeLooped()V
    .locals 0

    .prologue
    .line 170
    return-void
.end method

.method public onVideoAspectRatioChanged(I)V
    .locals 5
    .param p1, "param"    # I

    .prologue
    const v4, 0xffff

    .line 124
    shr-int/lit8 v3, p1, 0x10

    and-int v1, v3, v4

    .line 125
    .local v1, "xx":I
    shr-int/lit8 v3, p1, 0x0

    and-int v2, v3, v4

    .line 127
    .local v2, "yy":I
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_xRatio:I

    if-ne v1, v3, :cond_0

    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_yRatio:I

    if-eq v2, v3, :cond_1

    :cond_0
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_wdt:I

    if-eqz v3, :cond_1

    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    if-eqz v3, :cond_1

    .line 128
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_wdt:I

    mul-int/2addr v3, v2

    div-int v0, v3, v1

    .line 129
    .local v0, "corrector":I
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    if-gt v0, v3, :cond_2

    .line 130
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_wdt:I

    invoke-static {v3, v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyVideoSizeChanged(II)V

    .line 136
    .end local v0    # "corrector":I
    :cond_1
    :goto_0
    iput v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_xRatio:I

    .line 137
    iput v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_yRatio:I

    .line 138
    return-void

    .line 132
    .restart local v0    # "corrector":I
    :cond_2
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    mul-int/2addr v3, v1

    div-int v0, v3, v2

    .line 133
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    invoke-static {v0, v3}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyVideoSizeChanged(II)V

    goto :goto_0
.end method

.method public onVideoSizeChanged(I)V
    .locals 5
    .param p1, "param"    # I

    .prologue
    const v4, 0xffff

    .line 141
    shr-int/lit8 v3, p1, 0x10

    and-int v1, v3, v4

    .line 142
    .local v1, "xx":I
    shr-int/lit8 v3, p1, 0x0

    and-int v2, v3, v4

    .line 144
    .local v2, "yy":I
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_wdt:I

    if-ne v1, v3, :cond_0

    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    if-eq v2, v3, :cond_1

    :cond_0
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_xRatio:I

    if-eqz v3, :cond_1

    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_yRatio:I

    if-eqz v3, :cond_1

    .line 145
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_yRatio:I

    mul-int/2addr v3, v1

    iget v4, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_xRatio:I

    div-int v0, v3, v4

    .line 146
    .local v0, "corrector":I
    if-gt v0, v2, :cond_2

    .line 147
    invoke-static {v1, v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyVideoSizeChanged(II)V

    .line 153
    .end local v0    # "corrector":I
    :cond_1
    :goto_0
    iput v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_wdt:I

    .line 154
    iput v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    .line 155
    return-void

    .line 149
    .restart local v0    # "corrector":I
    :cond_2
    iget v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_xRatio:I

    mul-int/2addr v3, v2

    iget v4, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_yRatio:I

    div-int v0, v3, v4

    .line 150
    invoke-static {v0, v2}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyVideoSizeChanged(II)V

    goto :goto_0
.end method

.method public onVideoStartStreaming()V
    .locals 0

    .prologue
    .line 105
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyVideoStartStreaming()V

    .line 106
    return-void
.end method

.method public onVideoStopStreaming()V
    .locals 0

    .prologue
    .line 110
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->notifyVideoStopStreaming()V

    .line 111
    return-void
.end method

.method public reset()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 87
    iput v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_wdt:I

    .line 88
    iput v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_hgt:I

    .line 89
    iput v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_xRatio:I

    .line 90
    iput v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->_yRatio:I

    .line 91
    return-void
.end method
