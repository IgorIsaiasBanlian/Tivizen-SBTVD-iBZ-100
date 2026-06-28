.class public Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;
.super Ljava/lang/Object;
.source "TvnbEpgProgram.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "EpgProgram"


# instance fields
.field protected duplicated:Z

.field protected eventInfo:Lcom/valups/brengine/epg/T1EventInfo;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    .line 21
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/epg/T1EventInfo;)V
    .locals 1
    .param p1, "eventInfo"    # Lcom/valups/brengine/epg/T1EventInfo;

    .prologue
    const/4 v0, 0x0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    .line 25
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    .line 26
    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    .line 27
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/epg/T1EventInfo;Z)V
    .locals 2
    .param p1, "eventInfo"    # Lcom/valups/brengine/epg/T1EventInfo;
    .param p2, "duplicated"    # Z

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    .line 31
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    .line 32
    iput-boolean p2, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    .line 34
    if-eqz p2, :cond_0

    .line 36
    const-string v0, "EpgProgram"

    const-string v1, "@@ DUPE PROGRAM Created"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    :cond_0
    return-void
.end method

.method private getDurationInSec()I
    .locals 2

    .prologue
    .line 120
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 122
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    const/4 v0, -0x1

    .line 126
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget v0, v0, Lcom/valups/brengine/epg/T1EventInfo;->duration:I

    goto :goto_0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 3

    .prologue
    .line 59
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 61
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    const/4 v0, 0x0

    .line 71
    :cond_0
    :goto_0
    return-object v0

    .line 65
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->programDescription:Ljava/lang/String;

    .line 66
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DUPE ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") ABCDEFGHIJKLMNOPQRSTUVWXYZ"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getDurationInMilli()J
    .locals 2

    .prologue
    .line 131
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 133
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    const-wide/16 v0, -0x1

    .line 137
    :goto_0
    return-wide v0

    :cond_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getDurationInSec()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    goto :goto_0
.end method

.method public getEndTimeHHMMStr()Ljava/lang/String;
    .locals 6

    .prologue
    .line 109
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 111
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    const-string v0, ""

    .line 115
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getDurationInMilli()J

    move-result-wide v4

    add-long/2addr v2, v4

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/TvnbUtil;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getEndTimeInMilli()J
    .locals 4

    .prologue
    .line 142
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 144
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    const-wide/16 v0, -0x1

    .line 148
    :goto_0
    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v0

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getDurationInMilli()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0
.end method

.method public getId()I
    .locals 3

    .prologue
    .line 210
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 212
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    const/4 v0, -0x1

    .line 222
    :cond_0
    :goto_0
    return v0

    .line 216
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->eventId:I

    .line 217
    .local v0, "res":I
    iget-boolean v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 219
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 42
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 44
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    const-string v0, ""

    .line 54
    :cond_0
    :goto_0
    return-object v0

    .line 48
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->programName:Ljava/lang/String;

    .line 49
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 51
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DUPE ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") ABCDEFGHIJKLMNOPQRSTUVWXYZ"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getStartTime()Ljava/util/Date;
    .locals 2

    .prologue
    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 78
    const-string v0, "EpgProgram"

    const-string v1, "@@ programInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    const/4 v0, 0x0

    .line 82
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v0, Lcom/valups/brengine/epg/T1EventInfo;->startTime:Ljava/util/Date;

    goto :goto_0
.end method

.method public getStartTimeHHMMStr()Ljava/lang/String;
    .locals 2

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 100
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    const-string v0, ""

    .line 104
    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/TvnbUtil;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getStartTimeInMilli()J
    .locals 2

    .prologue
    .line 87
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 89
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const-wide/16 v0, -0x1

    .line 93
    :goto_0
    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    goto :goto_0
.end method

.method public isCurrentlyAirProgram(J)Z
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 172
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 174
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    const/4 v0, 0x0

    .line 186
    :goto_0
    return v0

    .line 180
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v2

    cmp-long v1, v2, p1

    if-gtz v1, :cond_1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    cmp-long v1, p1, v2

    if-gez v1, :cond_1

    .line 181
    const/4 v0, 0x1

    .line 182
    .local v0, "res":Z
    goto :goto_0

    .line 183
    .end local v0    # "res":Z
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "res":Z
    goto :goto_0
.end method

.method public isFinishedProgram(J)Z
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 153
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 155
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    const/4 v0, 0x1

    .line 167
    :goto_0
    return v0

    .line 161
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    cmp-long v1, v2, p1

    if-gtz v1, :cond_1

    .line 162
    const/4 v0, 0x1

    .line 163
    .local v0, "res":Z
    goto :goto_0

    .line 164
    .end local v0    # "res":Z
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "res":Z
    goto :goto_0
.end method

.method public isFutureScheduledProgram(J)Z
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 191
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 193
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    const/4 v0, 0x0

    .line 205
    :goto_0
    return v0

    .line 199
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v2

    cmp-long v1, p1, v2

    if-gez v1, :cond_1

    .line 200
    const/4 v0, 0x1

    .line 201
    .local v0, "res":Z
    goto :goto_0

    .line 202
    .end local v0    # "res":Z
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "res":Z
    goto :goto_0
.end method
