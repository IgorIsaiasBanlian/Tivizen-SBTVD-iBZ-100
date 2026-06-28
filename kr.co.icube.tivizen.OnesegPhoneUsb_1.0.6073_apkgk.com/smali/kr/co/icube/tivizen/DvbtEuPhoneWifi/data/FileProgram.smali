.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
.super Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableObject;
.source "FileProgram.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x1678aed0c1651c84L


# instance fields
.field protected audioOnly:Z

.field protected channelName:Ljava/lang/String;

.field public currentVersion:Z

.field protected description:Ljava/lang/String;

.field protected emptyEpg:Z

.field protected epgEndTimeMilli:J

.field protected epgStartTimeMilli:J

.field protected filename:Ljava/lang/String;

.field protected lastPlayPosition:J

.field protected logicalChannelNumber:I

.field protected transient paused:Z

.field protected transient playing:Z

.field protected programName:Ljava/lang/String;

.field protected recordAtAirtimeMilli:J

.field protected recordDurationMilli:J

.field protected transient selected:Z

.field protected transient selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

.field protected watchCompleted:Z

.field protected watched:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZZZJJZZ)V
    .locals 4
    .param p1, "lcn"    # I
    .param p2, "fname"    # Ljava/lang/String;
    .param p3, "ch_name"    # Ljava/lang/String;
    .param p4, "pgm_name"    # Ljava/lang/String;
    .param p5, "desc"    # Ljava/lang/String;
    .param p6, "startTime"    # J
    .param p8, "endTime"    # J
    .param p10, "currentVer"    # Z
    .param p11, "audioPgm"    # Z
    .param p12, "isEpgEmpty"    # Z
    .param p13, "duration"    # J
    .param p15, "lastPos"    # J
    .param p17, "hasWatched"    # Z
    .param p18, "completed"    # Z

    .prologue
    .line 35
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableObject;-><init>()V

    .line 56
    const/4 v2, 0x0

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->logicalChannelNumber:I

    .line 65
    const-string v2, " "

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->channelName:Ljava/lang/String;

    .line 73
    const-string v2, " "

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 83
    const-string v2, " "

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->description:Ljava/lang/String;

    .line 91
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->audioOnly:Z

    .line 101
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->emptyEpg:Z

    .line 111
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 129
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 147
    const-string v2, " "

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    .line 155
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordAtAirtimeMilli:J

    .line 168
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    .line 182
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->lastPlayPosition:J

    .line 192
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watched:Z

    .line 202
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watchCompleted:Z

    .line 219
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selected:Z

    .line 237
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->playing:Z

    .line 247
    const/4 v2, 0x0

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->paused:Z

    .line 257
    const/4 v2, 0x1

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->currentVersion:Z

    .line 37
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->logicalChannelNumber:I

    .line 38
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->channelName:Ljava/lang/String;

    .line 41
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 42
    iput-object p5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->description:Ljava/lang/String;

    .line 43
    iput-wide p6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 44
    iput-wide p8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 45
    iput-boolean p10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->currentVersion:Z

    .line 47
    iput-boolean p11, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->audioOnly:Z

    .line 48
    move/from16 v0, p12

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->emptyEpg:Z

    .line 50
    move-wide/from16 v0, p13

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    .line 51
    move-wide/from16 v0, p15

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->lastPlayPosition:J

    .line 52
    move/from16 v0, p17

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watched:Z

    .line 53
    move/from16 v0, p18

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watchCompleted:Z

    .line 54
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 4
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 26
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableObject;-><init>()V

    .line 56
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->logicalChannelNumber:I

    .line 65
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->channelName:Ljava/lang/String;

    .line 73
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 83
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->description:Ljava/lang/String;

    .line 91
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->audioOnly:Z

    .line 101
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->emptyEpg:Z

    .line 111
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 129
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 147
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    .line 155
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordAtAirtimeMilli:J

    .line 168
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    .line 182
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->lastPlayPosition:J

    .line 192
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watched:Z

    .line 202
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watchCompleted:Z

    .line 219
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selected:Z

    .line 237
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->playing:Z

    .line 247
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->paused:Z

    .line 257
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->currentVersion:Z

    .line 27
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V
    .locals 4
    .param p1, "chInfo"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .param p2, "pgmInfo"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 12
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableObject;-><init>()V

    .line 56
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->logicalChannelNumber:I

    .line 65
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->channelName:Ljava/lang/String;

    .line 73
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 83
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->description:Ljava/lang/String;

    .line 91
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->audioOnly:Z

    .line 101
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->emptyEpg:Z

    .line 111
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 129
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 147
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    .line 155
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordAtAirtimeMilli:J

    .line 168
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    .line 182
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->lastPlayPosition:J

    .line 192
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watched:Z

    .line 202
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watchCompleted:Z

    .line 219
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selected:Z

    .line 237
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->playing:Z

    .line 247
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->paused:Z

    .line 257
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->currentVersion:Z

    .line 13
    if-eqz p1, :cond_0

    .line 14
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getLogicalChannelNumber()I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->logicalChannelNumber:I

    .line 15
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->channelName:Ljava/lang/String;

    .line 18
    :cond_0
    if-eqz p2, :cond_1

    .line 19
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 20
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDescription()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->description:Ljava/lang/String;

    .line 21
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 22
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 24
    :cond_1
    return-void
.end method


# virtual methods
.method public getChannelName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->channelName:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentVersion()Z
    .locals 1

    .prologue
    .line 264
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->currentVersion:Z

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getEpgEndTime()Ljava/util/Date;
    .locals 4

    .prologue
    .line 136
    new-instance v0, Ljava/util/Date;

    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getEpgEndTimeMilli()J
    .locals 2

    .prologue
    .line 132
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    return-wide v0
.end method

.method public getEpgStartTime()Ljava/util/Date;
    .locals 4

    .prologue
    .line 118
    new-instance v0, Ljava/util/Date;

    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getEpgStartTimeMilli()J
    .locals 2

    .prologue
    .line 114
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    return-wide v0
.end method

.method public getFilename()Ljava/lang/String;
    .locals 1

    .prologue
    .line 150
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public getLastPlayPosition()J
    .locals 2

    .prologue
    .line 185
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->lastPlayPosition:J

    return-wide v0
.end method

.method public getLogicalChannelNumber()I
    .locals 1

    .prologue
    .line 59
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->logicalChannelNumber:I

    return v0
.end method

.method public getProgramName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    return-object v0
.end method

.method public getRecordAtAirtimeMilli()J
    .locals 2

    .prologue
    .line 158
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordAtAirtimeMilli:J

    return-wide v0
.end method

.method public getRecordDurationHHMMStr()Ljava/lang/String;
    .locals 2

    .prologue
    .line 175
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRecordDurationMilli()J
    .locals 2

    .prologue
    .line 171
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    return-wide v0
.end method

.method public isAudioOnly()Z
    .locals 1

    .prologue
    .line 94
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->audioOnly:Z

    return v0
.end method

.method public isEmptyEpg()Z
    .locals 1

    .prologue
    .line 104
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->emptyEpg:Z

    return v0
.end method

.method public isPaused()Z
    .locals 1

    .prologue
    .line 250
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->paused:Z

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .prologue
    .line 240
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->playing:Z

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .prologue
    .line 222
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selected:Z

    return v0
.end method

.method public isWatchCompleted()Z
    .locals 1

    .prologue
    .line 205
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watchCompleted:Z

    return v0
.end method

.method public isWatched()Z
    .locals 1

    .prologue
    .line 195
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watched:Z

    return v0
.end method

.method public setCurrentVersion(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 260
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->currentVersion:Z

    .line 261
    return-void
.end method

.method public setEmptyEpg(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 108
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->emptyEpg:Z

    .line 109
    return-void
.end method

.method public setEpgEndTime(Ljava/util/Date;)V
    .locals 2
    .param p1, "val"    # Ljava/util/Date;

    .prologue
    .line 144
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 145
    return-void
.end method

.method public setEpgEndTimeMilli(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 140
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgEndTimeMilli:J

    .line 141
    return-void
.end method

.method public setEpgStartTime(Ljava/util/Date;)V
    .locals 2
    .param p1, "val"    # Ljava/util/Date;

    .prologue
    .line 126
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 127
    return-void
.end method

.method public setEpgStartTimeMilli(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 122
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->epgStartTimeMilli:J

    .line 123
    return-void
.end method

.method public setIsAudioOnly(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 98
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->audioOnly:Z

    .line 99
    return-void
.end method

.method public setLastPlayPosition(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 189
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->lastPlayPosition:J

    .line 190
    return-void
.end method

.method public setOnSelectionChanged(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;)V
    .locals 0
    .param p1, "selectedListner"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    .prologue
    .line 216
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    .line 217
    return-void
.end method

.method public setPaused(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 254
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->paused:Z

    .line 255
    return-void
.end method

.method public setPlaying(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 244
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->playing:Z

    .line 245
    return-void
.end method

.method public setProgramName(Ljava/lang/String;)V
    .locals 0
    .param p1, "val"    # Ljava/lang/String;

    .prologue
    .line 80
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->programName:Ljava/lang/String;

    .line 81
    return-void
.end method

.method public setRecordAtAirtimeMilli(J)V
    .locals 5
    .param p1, "val"    # J

    .prologue
    .line 162
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordAtAirtimeMilli:J

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".ts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->filename:Ljava/lang/String;

    .line 166
    return-void
.end method

.method public setRecordDurationMilli(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 179
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->recordDurationMilli:J

    .line 180
    return-void
.end method

.method public setSelected(Z)V
    .locals 2
    .param p1, "val"    # Z

    .prologue
    const/4 v1, 0x0

    .line 226
    if-eqz p1, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    if-eqz v0, :cond_0

    .line 227
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    invoke-interface {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;->onSelected(Ljava/lang/Object;)V

    .line 229
    :cond_0
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selected:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    .line 230
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->playing:Z

    .line 231
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->paused:Z

    .line 234
    :cond_1
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->selected:Z

    .line 235
    return-void
.end method

.method public setWatchCompleted(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 209
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watchCompleted:Z

    .line 210
    return-void
.end method

.method public setWatched(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 199
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->watched:Z

    .line 200
    return-void
.end method
