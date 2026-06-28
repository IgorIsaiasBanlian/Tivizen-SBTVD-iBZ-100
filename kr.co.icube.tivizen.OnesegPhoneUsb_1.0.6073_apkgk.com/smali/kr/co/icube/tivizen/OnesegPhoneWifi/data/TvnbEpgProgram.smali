.class public Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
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
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 20
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/epg/T1EventInfo;)V
    .locals 1
    .param p1, "eventInfo"    # Lcom/valups/brengine/epg/T1EventInfo;

    .prologue
    const/4 v0, 0x0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 24
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    .line 25
    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 26
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/epg/T1EventInfo;Z)V
    .locals 2
    .param p1, "eventInfo"    # Lcom/valups/brengine/epg/T1EventInfo;
    .param p2, "duplicated"    # Z

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 30
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    .line 31
    iput-boolean p2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 33
    if-eqz p2, :cond_0

    .line 35
    const-string v0, "EpgProgram"

    const-string v1, "@@ DUPE PROGRAM Created"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 37
    :cond_0
    return-void
.end method

.method private getDurationInSec()I
    .locals 2

    .prologue
    .line 119
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 121
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    const/4 v0, -0x1

    .line 125
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget v0, v0, Lcom/valups/brengine/epg/T1EventInfo;->duration:I

    goto :goto_0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 3

    .prologue
    .line 58
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 60
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    const/4 v0, 0x0

    .line 70
    :cond_0
    :goto_0
    return-object v0

    .line 64
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->programDescription:Ljava/lang/String;

    .line 65
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 67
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
    .line 130
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 132
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    const-wide/16 v0, -0x1

    .line 136
    :goto_0
    return-wide v0

    :cond_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getDurationInSec()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    goto :goto_0
.end method

.method public getEndTimeHHMMStr()Ljava/lang/String;
    .locals 6

    .prologue
    .line 108
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 110
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    const-string v0, ""

    .line 114
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getDurationInMilli()J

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
    .line 141
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 143
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    const-wide/16 v0, -0x1

    .line 147
    :goto_0
    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v0

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getDurationInMilli()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0
.end method

.method public getId()I
    .locals 3

    .prologue
    .line 209
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 211
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    const/4 v0, -0x1

    .line 221
    :cond_0
    :goto_0
    return v0

    .line 215
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->eventId:I

    .line 216
    .local v0, "res":I
    iget-boolean v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 218
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 41
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 43
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    const-string v0, ""

    .line 53
    :cond_0
    :goto_0
    return-object v0

    .line 47
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->programName:Ljava/lang/String;

    .line 48
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 50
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
    .line 75
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 77
    const-string v0, "EpgProgram"

    const-string v1, "@@ programInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    const/4 v0, 0x0

    .line 81
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v0, Lcom/valups/brengine/epg/T1EventInfo;->startTime:Ljava/util/Date;

    goto :goto_0
.end method

.method public getStartTimeHHMMStr()Ljava/lang/String;
    .locals 2

    .prologue
    .line 97
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 99
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    const-string v0, ""

    .line 103
    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/TvnbUtil;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getStartTimeInMilli()J
    .locals 2

    .prologue
    .line 86
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 88
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    const-wide/16 v0, -0x1

    .line 92
    :goto_0
    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    goto :goto_0
.end method

.method public isCurrentlyAirProgram(J)Z
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 171
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 173
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    const/4 v0, 0x0

    .line 185
    :goto_0
    return v0

    .line 179
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v2

    cmp-long v1, v2, p1

    if-gtz v1, :cond_1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    cmp-long v1, p1, v2

    if-gez v1, :cond_1

    .line 180
    const/4 v0, 0x1

    .line 181
    .local v0, "res":Z
    goto :goto_0

    .line 182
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
    .line 152
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 154
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    const/4 v0, 0x1

    .line 166
    :goto_0
    return v0

    .line 160
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    cmp-long v1, v2, p1

    if-gtz v1, :cond_1

    .line 161
    const/4 v0, 0x1

    .line 162
    .local v0, "res":Z
    goto :goto_0

    .line 163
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
    .line 190
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 192
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    const/4 v0, 0x0

    .line 204
    :goto_0
    return v0

    .line 198
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v2

    cmp-long v1, p1, v2

    if-gez v1, :cond_1

    .line 199
    const/4 v0, 0x1

    .line 200
    .local v0, "res":Z
    goto :goto_0

    .line 201
    .end local v0    # "res":Z
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "res":Z
    goto :goto_0
.end method
