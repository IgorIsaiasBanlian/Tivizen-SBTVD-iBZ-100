.class public interface abstract Lcom/m2coretech/isdbt/NativePlayer;
.super Ljava/lang/Object;
.source "NativePlayer.java"


# static fields
.field public static final VIDEO_MODE_FILL:I = 0x1

.field public static final VIDEO_MODE_FIT:I = 0x2

.field public static final VIDEO_MODE_NONE:I


# virtual methods
.method public abstract close()V
.end method

.method public abstract getVersion()Ljava/lang/String;
.end method

.method public abstract init()V
.end method

.method public abstract isPlaying()Z
.end method

.method public abstract open(Ljava/lang/String;)I
.end method

.method public abstract pause()V
.end method

.method public abstract play(DIII)I
.end method

.method public abstract resume()V
.end method

.method public abstract setVideoMode(I)I
.end method

.method public abstract writeTS([BII)I
.end method
