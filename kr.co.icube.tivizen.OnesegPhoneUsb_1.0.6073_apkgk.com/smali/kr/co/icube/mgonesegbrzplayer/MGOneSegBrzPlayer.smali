.class public Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;
.super Ljava/lang/Object;
.source "MGOneSegBrzPlayer.java"


# static fields
.field static final TAG:Ljava/lang/String; = "MGOneSegBrzPlayer"


# instance fields
.field audio:I

.field blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

.field callback:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

.field paused:Z

.field player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

.field savedCtx:Landroid/content/Context;

.field savedFrequency:I

.field savedParent:Landroid/view/ViewGroup;

.field started:Z

.field storagePath:Ljava/lang/String;

.field waitCreate:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedCtx:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedParent:Landroid/view/ViewGroup;

    .line 33
    new-instance v0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-direct {v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;-><init>()V

    iput-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->callback:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    .line 34
    iput-boolean v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    .line 35
    iput-boolean v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    .line 36
    iput v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->audio:I

    .line 37
    iput-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    .line 38
    iput-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    .line 39
    const/4 v0, 0x1

    invoke-static {v1, v1, v0}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->configure(ZZZ)V

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "/__playerchInfo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->setStoragePath(Ljava/lang/String;)I

    .line 44
    return-void
.end method

.method private native ndkSaveSnapshotToFile(ILjava/lang/String;)I
.end method


# virtual methods
.method public Destroy()V
    .locals 0

    .prologue
    .line 47
    invoke-virtual {p0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->stop()V

    .line 48
    return-void
.end method

.method public flushData()V
    .locals 0

    .prologue
    .line 152
    invoke-static {}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->updateEPG()V

    .line 153
    return-void
.end method

.method public getAirTime()J
    .locals 2

    .prologue
    .line 143
    invoke-static {}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->getAirTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getStoragePath()Ljava/lang/String;
    .locals 1

    .prologue
    .line 140
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->storagePath:Ljava/lang/String;

    return-object v0
.end method

.method public pause()V
    .locals 1

    .prologue
    .line 96
    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->pause()V

    .line 98
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    .line 99
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    .line 101
    :cond_0
    return-void
.end method

.method public restart()V
    .locals 1

    .prologue
    .line 110
    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    if-eqz v0, :cond_0

    .line 111
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->resume()V

    .line 112
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->restart()V

    .line 113
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    .line 116
    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    .prologue
    .line 103
    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    if-eqz v0, :cond_0

    .line 104
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->resume()V

    .line 105
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    .line 106
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    .line 108
    :cond_0
    return-void
.end method

.method public saveSnapShotToFile(ILjava/lang/String;)I
    .locals 1
    .param p1, "Scale"    # I
    .param p2, "imagePath"    # Ljava/lang/String;

    .prologue
    .line 157
    invoke-direct {p0, p1, p2}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->ndkSaveSnapshotToFile(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public selectAudio(I)V
    .locals 1
    .param p1, "whichAudio"    # I

    .prologue
    .line 146
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    if-eqz v0, :cond_0

    .line 147
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0, p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->selectAudio(I)V

    .line 149
    :cond_0
    iput p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->audio:I

    .line 150
    return-void
.end method

.method public setStoragePath(Ljava/lang/String;)I
    .locals 2
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 128
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 129
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 130
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    .line 131
    const-string v1, ""

    iput-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->storagePath:Ljava/lang/String;

    .line 132
    const/4 v1, -0x1

    .line 137
    :goto_0
    return v1

    .line 136
    :cond_0
    iput-object p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->storagePath:Ljava/lang/String;

    .line 137
    invoke-static {p1}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->setStoragePath(Ljava/lang/String;)I

    move-result v1

    goto :goto_0
.end method

.method public start()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, -0x1

    const/4 v4, 0x0

    .line 57
    iget-boolean v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    if-nez v1, :cond_0

    .line 58
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->callback:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-virtual {v1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->reset()V

    .line 59
    new-instance v1, Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    iget-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedCtx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    .line 60
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    iget-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->callback:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-virtual {v1, v2}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->setCallbacks(Lcom/mediagram/demuxplayer/MediagramNativePlayerCallbacks;)V

    .line 61
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedParent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 63
    new-instance v1, Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    iget-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedCtx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    .line 65
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 69
    .local v0, "lParam":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    invoke-virtual {v1, v4}, Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;->setBackgroundColor(I)V

    .line 70
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    invoke-virtual {v1, v0}, Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedParent:Landroid/view/ViewGroup;

    iget-object v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v1}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->init()V

    .line 74
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    iget v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->audio:I

    invoke-virtual {v1, v2}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->selectAudio(I)V

    .line 75
    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    const-wide/16 v2, 0x0

    move v5, v4

    invoke-virtual/range {v1 .. v6}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->play(DIII)I

    .line 76
    iget v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedFrequency:I

    invoke-static {v1}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->tune(I)V

    .line 78
    iput-boolean v7, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->waitCreate:Z

    .line 79
    iput-boolean v7, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    .line 80
    iput-boolean v4, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    .line 82
    .end local v0    # "lParam":Landroid/widget/FrameLayout$LayoutParams;
    :cond_0
    return-void
.end method

.method public stop()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 85
    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    if-eqz v0, :cond_1

    .line 86
    :cond_0
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->close()V

    .line 87
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 88
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedParent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 89
    iput-object v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    .line 90
    iput-object v3, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->blocker:Lkr/co/icube/mgonesegbrzplayer/TouchBlockingLayout;

    .line 91
    iput-boolean v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    .line 92
    iput-boolean v2, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    .line 94
    :cond_1
    return-void
.end method

.method public tune(I)V
    .locals 1
    .param p1, "frequency"    # I

    .prologue
    .line 51
    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->started:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->paused:Z

    if-eqz v0, :cond_1

    .line 52
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->stop()V

    .line 54
    :cond_1
    iput p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->savedFrequency:I

    .line 55
    return-void
.end method

.method public writeTS([BII)I
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    if-eqz v0, :cond_1

    .line 119
    iget-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->waitCreate:Z

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->waitForPlayerCreated()V

    .line 121
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->waitCreate:Z

    .line 123
    :cond_0
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayer;->player:Lcom/mediagram/demuxplayer/MediagramNativePlayer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->writeTS([BII)I

    move-result v0

    .line 125
    :goto_0
    return v0

    :cond_1
    const/4 v0, -0x1

    goto :goto_0
.end method
