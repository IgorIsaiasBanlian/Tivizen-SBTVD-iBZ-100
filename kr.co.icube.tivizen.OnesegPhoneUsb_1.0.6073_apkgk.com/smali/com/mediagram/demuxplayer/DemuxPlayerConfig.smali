.class public Lcom/mediagram/demuxplayer/DemuxPlayerConfig;
.super Ljava/lang/Object;
.source "DemuxPlayerConfig.java"


# static fields
.field public static final ATSC:I = 0xcb

.field public static final DVBH:I = 0xc9

.field public static final DVBT:I = 0xca

.field public static final ISDBT_Apro_Brazil:I = 0x70

.field public static final ISDBT_Apro_Japan:I = 0x66

.field public static final ISDBT_Cpro_Brazil:I = 0x6f

.field public static final ISDBT_Cpro_Japan:I = 0x65

.field public static final USE_EnableMethodTracing:Z = false

.field public static USE_onVideoFrame:Z = false

.field public static final USE_yuv_frame:Z = true

.field public static final audioReaderThreadPriority:I = 0xa

.field public static final audioRendererThreadPriority:I = 0xa

.field public static debugAudioTrackBiggerBuffer:Z = false

.field public static debugDisableAudio:Z = false

.field public static debugDisableAudioTrack:Z = false

.field public static debugDisableDemux:Z = false

.field public static debugDisableNDKtexImage2D:Z = false

.field public static debugDisableVideo:Z = false

.field public static debugDisableVideoStartStop:Z = false

.field public static debugDoNothing:Z = false

.field public static debugLogAudioTrack:Z = false

.field public static debugLogCaptionEnabled:Z = false

.field public static debugLogEnabled:Z = false

.field public static deinterlace:I = 0x0

.field public static final floatPrecision:Ljava/lang/String; = "mediump"

.field private static loaded:Z = false

.field public static profile:I = 0x0

.field public static final tsConsumerThreadPriority:I = 0xa

.field public static useAudioRenderer:Z

.field public static final useFFmpegSharedLibrary:Z

.field public static writeTSqueues:Z


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 76
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->writeTSqueues:Z

    .line 77
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    .line 78
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->USE_onVideoFrame:Z

    .line 92
    const/16 v1, 0x65

    sput v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    .line 94
    sput v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->deinterlace:I

    .line 100
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->loaded:Z

    .line 103
    sget-object v1, Landroid/os/Build$VERSION;->SDK:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 104
    .local v0, "version":I
    const/16 v1, 0x9

    if-ge v0, v1, :cond_0

    .line 105
    sput-boolean v4, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    .line 106
    :cond_0
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "samsung"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xc

    if-lt v0, v1, :cond_1

    .line 107
    sput-boolean v4, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    .line 109
    :try_start_0
    const-string v1, "wilhelm"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 110
    const-string v1, "OpenSLES"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 111
    const/4 v1, 0x0

    sput-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    .line 114
    :cond_1
    :goto_0
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->load()V

    .line 116
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->JNIgetProfile()I

    move-result v1

    sput v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    .line 117
    sget v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    sparse-switch v1, :sswitch_data_0

    .line 124
    :goto_1
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->JNIUSEonVideoFrame()Z

    move-result v1

    sput-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->USE_onVideoFrame:Z

    .line 125
    sget-boolean v1, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->USE_onVideoFrame:Z

    if-eqz v1, :cond_2

    .line 127
    const-string v1, "DemuxPlayer"

    const-string v2, "RenderMode: RENDERMODE_WHEN_DIRTY (uses onVideoFrame)"

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    :goto_2
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogEnabled:Z

    .line 152
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogCaptionEnabled:Z

    .line 153
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugLogAudioTrack:Z

    .line 154
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    .line 155
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableDemux:Z

    .line 156
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableAudio:Z

    .line 157
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableVideo:Z

    .line 158
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableVideoStartStop:Z

    .line 159
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableNDKtexImage2D:Z

    .line 160
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableAudioTrack:Z

    .line 161
    sput-boolean v3, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugAudioTrackBiggerBuffer:Z

    return-void

    .line 121
    :sswitch_0
    sput v4, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->deinterlace:I

    goto :goto_1

    .line 129
    :cond_2
    const-string v1, "DemuxPlayer"

    const-string v2, "RenderMode: RENDERMODE_CONTINUOUSLY"

    invoke-static {v1, v2}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 112
    :catch_0
    move-exception v1

    goto :goto_0

    .line 117
    :sswitch_data_0
    .sparse-switch
        0x66 -> :sswitch_0
        0x70 -> :sswitch_0
        0xca -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native JNIUSEonVideoFrame()Z
.end method

.method public static native JNIgetProfile()I
.end method

.method public static native JNIhasNEON()Z
.end method

.method public static native JNIsetProfile(I)I
.end method

.method public static configure(ZZ)V
    .locals 1
    .param p0, "forUSBTuner"    # Z
    .param p1, "useOpenSL"    # Z

    .prologue
    .line 166
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->configure(ZZZ)V

    .line 167
    return-void
.end method

.method public static configure(ZZZ)V
    .locals 2
    .param p0, "forUSBTuner"    # Z
    .param p1, "useOpenSL"    # Z
    .param p2, "brazil"    # Z

    .prologue
    const/4 v0, 0x1

    .line 170
    if-eqz p0, :cond_0

    .line 171
    sput-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->writeTSqueues:Z

    .line 172
    :cond_0
    if-nez p1, :cond_1

    .line 173
    sput-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    .line 174
    :cond_1
    if-eqz p2, :cond_3

    .line 175
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    const/16 v1, 0x65

    if-ne v0, v1, :cond_4

    .line 176
    const/16 v0, 0x6f

    sput v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    .line 179
    :cond_2
    :goto_0
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    invoke-static {v0}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->JNIsetProfile(I)I

    .line 181
    :cond_3
    return-void

    .line 177
    :cond_4
    sget v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    const/16 v1, 0x66

    if-ne v0, v1, :cond_2

    .line 178
    const/16 v0, 0x70

    sput v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->profile:I

    goto :goto_0
.end method

.method public static hasNEON()Z
    .locals 1

    .prologue
    .line 186
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->JNIhasNEON()Z

    move-result v0

    return v0
.end method

.method public static isAudioEnabled()Z
    .locals 1

    .prologue
    .line 163
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableAudio:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isVideoEnabled()Z
    .locals 1

    .prologue
    .line 164
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDoNothing:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->debugDisableVideo:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static is_bravo()Z
    .locals 6

    .prologue
    .line 190
    const/4 v0, 0x0

    .line 191
    .local v0, "bravo":Z
    const/4 v2, 0x0

    .line 193
    .local v2, "r":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/cpuinfo"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    .end local v2    # "r":Ljava/io/BufferedReader;
    .local v3, "r":Ljava/io/BufferedReader;
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v1

    .local v1, "line":Ljava/lang/String;
    :goto_0
    if-nez v1, :cond_1

    .line 205
    :goto_1
    if-eqz v3, :cond_4

    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object v2, v3

    .line 207
    .end local v1    # "line":Ljava/lang/String;
    .end local v3    # "r":Ljava/io/BufferedReader;
    .restart local v2    # "r":Ljava/io/BufferedReader;
    :cond_0
    :goto_2
    return v0

    .line 196
    .end local v2    # "r":Ljava/io/BufferedReader;
    .restart local v1    # "line":Ljava/lang/String;
    .restart local v3    # "r":Ljava/io/BufferedReader;
    :cond_1
    :try_start_3
    const-string v4, "Hardware"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, ": bravo"

    invoke-virtual {v1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 197
    const/4 v0, 0x1

    .line 198
    goto :goto_1

    .line 194
    :cond_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-result-object v1

    goto :goto_0

    .line 203
    .end local v1    # "line":Ljava/lang/String;
    .end local v3    # "r":Ljava/io/BufferedReader;
    .restart local v2    # "r":Ljava/io/BufferedReader;
    :catch_0
    move-exception v4

    .line 205
    :goto_3
    if-eqz v2, :cond_0

    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_2

    :catch_1
    move-exception v4

    goto :goto_2

    .line 204
    :catchall_0
    move-exception v4

    .line 205
    :goto_4
    if-eqz v2, :cond_3

    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 206
    :cond_3
    :goto_5
    throw v4

    .line 205
    .end local v2    # "r":Ljava/io/BufferedReader;
    .restart local v1    # "line":Ljava/lang/String;
    .restart local v3    # "r":Ljava/io/BufferedReader;
    :catch_2
    move-exception v4

    move-object v2, v3

    .end local v3    # "r":Ljava/io/BufferedReader;
    .restart local v2    # "r":Ljava/io/BufferedReader;
    goto :goto_2

    .end local v1    # "line":Ljava/lang/String;
    :catch_3
    move-exception v5

    goto :goto_5

    .line 204
    .end local v2    # "r":Ljava/io/BufferedReader;
    .restart local v3    # "r":Ljava/io/BufferedReader;
    :catchall_1
    move-exception v4

    move-object v2, v3

    .end local v3    # "r":Ljava/io/BufferedReader;
    .restart local v2    # "r":Ljava/io/BufferedReader;
    goto :goto_4

    .line 203
    .end local v2    # "r":Ljava/io/BufferedReader;
    .restart local v3    # "r":Ljava/io/BufferedReader;
    :catch_4
    move-exception v4

    move-object v2, v3

    .end local v3    # "r":Ljava/io/BufferedReader;
    .restart local v2    # "r":Ljava/io/BufferedReader;
    goto :goto_3

    .end local v2    # "r":Ljava/io/BufferedReader;
    .restart local v1    # "line":Ljava/lang/String;
    .restart local v3    # "r":Ljava/io/BufferedReader;
    :cond_4
    move-object v2, v3

    .end local v3    # "r":Ljava/io/BufferedReader;
    .restart local v2    # "r":Ljava/io/BufferedReader;
    goto :goto_2
.end method

.method public static load()V
    .locals 2

    .prologue
    .line 132
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->loaded:Z

    if-eqz v0, :cond_0

    .line 149
    :goto_0
    return-void

    .line 134
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->loaded:Z

    .line 141
    const-string v0, "mgone_boot"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 142
    invoke-static {}, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->JNIhasNEON()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 143
    const-string v0, "DemuxPlayer"

    const-string v1, "NEON"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    const-string v0, "mgone_neon"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    .line 146
    :cond_1
    const-string v0, "DemuxPlayer"

    const-string v1, "no-NEON"

    invoke-static {v0, v1}, Lcom/mediagram/demuxplayer/Logger;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v0, "mgone"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static usesOpenSL()Z
    .locals 1

    .prologue
    .line 183
    sget-boolean v0, Lcom/mediagram/demuxplayer/DemuxPlayerConfig;->useAudioRenderer:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method
