.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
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
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 22
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/epg/T1EventInfo;)V
    .locals 1
    .param p1, "eventInfo"    # Lcom/valups/brengine/epg/T1EventInfo;

    .prologue
    const/4 v0, 0x0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 26
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    .line 27
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 28
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/epg/T1EventInfo;Z)V
    .locals 2
    .param p1, "eventInfo"    # Lcom/valups/brengine/epg/T1EventInfo;
    .param p2, "duplicated"    # Z

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 32
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    .line 33
    iput-boolean p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    .line 35
    if-eqz p2, :cond_0

    .line 37
    const-string v0, "EpgProgram"

    const-string v1, "@@ DUPE PROGRAM Created"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    :cond_0
    return-void
.end method

.method private getDurationInSec()I
    .locals 2

    .prologue
    .line 121
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 123
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    const/4 v0, -0x1

    .line 127
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget v0, v0, Lcom/valups/brengine/epg/T1EventInfo;->duration:I

    goto :goto_0
.end method


# virtual methods
.method public getDescription()Ljava/lang/String;
    .locals 3

    .prologue
    .line 60
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 62
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    const/4 v0, 0x0

    .line 72
    :cond_0
    :goto_0
    return-object v0

    .line 66
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->programDescription:Ljava/lang/String;

    .line 67
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 69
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
    .line 132
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 134
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    const-wide/16 v0, -0x1

    .line 138
    :goto_0
    return-wide v0

    :cond_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDurationInSec()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    goto :goto_0
.end method

.method public getEndTimeHHMMStr()Ljava/lang/String;
    .locals 6

    .prologue
    .line 110
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 112
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    const-string v0, ""

    .line 116
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDurationInMilli()J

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
    .line 143
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 145
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    const-wide/16 v0, -0x1

    .line 149
    :goto_0
    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v0

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDurationInMilli()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0
.end method

.method public getId()I
    .locals 3

    .prologue
    .line 221
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 223
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    const/4 v0, -0x1

    .line 233
    :cond_0
    :goto_0
    return v0

    .line 227
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->eventId:I

    .line 228
    .local v0, "res":I
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 230
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 43
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_1

    .line 45
    const-string v1, "EpgProgram"

    const-string v2, "@@ programInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    const-string v0, ""

    .line 55
    :cond_0
    :goto_0
    return-object v0

    .line 49
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v1, Lcom/valups/brengine/epg/T1EventInfo;->programName:Ljava/lang/String;

    .line 50
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->duplicated:Z

    if-eqz v1, :cond_0

    .line 52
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
    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 79
    const-string v0, "EpgProgram"

    const-string v1, "@@ programInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    const/4 v0, 0x0

    .line 83
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    iget-object v0, v0, Lcom/valups/brengine/epg/T1EventInfo;->startTime:Ljava/util/Date;

    goto :goto_0
.end method

.method public getStartTimeHHMMStr()Ljava/lang/String;
    .locals 2

    .prologue
    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 101
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    const-string v0, ""

    .line 105
    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/TvnbUtil;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getStartTimeInMilli()J
    .locals 2

    .prologue
    .line 88
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v0, :cond_0

    .line 90
    const-string v0, "EpgProgram"

    const-string v1, "eventInfo is null"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    const-wide/16 v0, -0x1

    .line 94
    :goto_0
    return-wide v0

    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    goto :goto_0
.end method

.method public isCurrentlyAirProgram(J)Z
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 183
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 185
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    const/4 v0, 0x0

    .line 197
    :goto_0
    return v0

    .line 191
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v2

    cmp-long v1, v2, p1

    if-gtz v1, :cond_1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    cmp-long v1, p1, v2

    if-gez v1, :cond_1

    .line 192
    const/4 v0, 0x1

    .line 193
    .local v0, "res":Z
    goto :goto_0

    .line 194
    .end local v0    # "res":Z
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "res":Z
    goto :goto_0
.end method

.method public isFinishedProgram(J)Z
    .locals 7
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 154
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v4, :cond_0

    .line 156
    const-string v4, "EpgProgram"

    const-string v5, "eventInfo is null"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    const/4 v2, 0x1

    .line 178
    :goto_0
    return v2

    .line 162
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    .line 164
    .local v0, "endTime":J
    cmp-long v4, v0, p1

    if-gtz v4, :cond_1

    .line 165
    const/4 v2, 0x1

    .line 170
    .local v2, "res":Z
    :goto_1
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "MMM dd,yyyy HH:mm:ss"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 178
    .local v3, "sdf":Ljava/text/SimpleDateFormat;
    goto :goto_0

    .line 167
    .end local v2    # "res":Z
    .end local v3    # "sdf":Ljava/text/SimpleDateFormat;
    :cond_1
    const/4 v2, 0x0

    .restart local v2    # "res":Z
    goto :goto_1
.end method

.method public isFutureScheduledProgram(J)Z
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    .line 202
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->eventInfo:Lcom/valups/brengine/epg/T1EventInfo;

    if-nez v1, :cond_0

    .line 204
    const-string v1, "EpgProgram"

    const-string v2, "eventInfo is null"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v0, 0x0

    .line 216
    :goto_0
    return v0

    .line 210
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v2

    cmp-long v1, p1, v2

    if-gez v1, :cond_1

    .line 211
    const/4 v0, 0x1

    .line 212
    .local v0, "res":Z
    goto :goto_0

    .line 213
    .end local v0    # "res":Z
    :cond_1
    const/4 v0, 0x0

    .restart local v0    # "res":Z
    goto :goto_0
.end method
