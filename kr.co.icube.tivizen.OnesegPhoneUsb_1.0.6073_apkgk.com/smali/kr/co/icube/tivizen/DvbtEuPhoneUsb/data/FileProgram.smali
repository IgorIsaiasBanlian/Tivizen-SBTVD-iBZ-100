.class public Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;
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
.method public constructor <init>(Ljava/lang/String;)V
    .locals 4
    .param p1, "filename"    # Ljava/lang/String;

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 26
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableObject;-><init>()V

    .line 31
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->logicalChannelNumber:I

    .line 40
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->channelName:Ljava/lang/String;

    .line 48
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->programName:Ljava/lang/String;

    .line 58
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->description:Ljava/lang/String;

    .line 66
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->audioOnly:Z

    .line 76
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->emptyEpg:Z

    .line 86
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    .line 104
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    .line 122
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->filename:Ljava/lang/String;

    .line 130
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordAtAirtimeMilli:J

    .line 143
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordDurationMilli:J

    .line 157
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->lastPlayPosition:J

    .line 167
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watched:Z

    .line 177
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watchCompleted:Z

    .line 194
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selected:Z

    .line 212
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->playing:Z

    .line 222
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->paused:Z

    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->currentVersion:Z

    .line 27
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->filename:Ljava/lang/String;

    .line 28
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->programName:Ljava/lang/String;

    .line 29
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbEpgProgram;)V
    .locals 4
    .param p1, "chInfo"    # Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;
    .param p2, "pgmInfo"    # Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbEpgProgram;

    .prologue
    const-wide/16 v2, 0x0

    const/4 v1, 0x0

    .line 12
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableObject;-><init>()V

    .line 31
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->logicalChannelNumber:I

    .line 40
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->channelName:Ljava/lang/String;

    .line 48
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->programName:Ljava/lang/String;

    .line 58
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->description:Ljava/lang/String;

    .line 66
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->audioOnly:Z

    .line 76
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->emptyEpg:Z

    .line 86
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    .line 104
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    .line 122
    const-string v0, " "

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->filename:Ljava/lang/String;

    .line 130
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordAtAirtimeMilli:J

    .line 143
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordDurationMilli:J

    .line 157
    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->lastPlayPosition:J

    .line 167
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watched:Z

    .line 177
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watchCompleted:Z

    .line 194
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selected:Z

    .line 212
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->playing:Z

    .line 222
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->paused:Z

    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->currentVersion:Z

    .line 13
    if-eqz p1, :cond_0

    .line 14
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->getLogicalChannelNumber()I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->logicalChannelNumber:I

    .line 15
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->channelName:Ljava/lang/String;

    .line 18
    :cond_0
    if-eqz p2, :cond_1

    .line 19
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->programName:Ljava/lang/String;

    .line 20
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbEpgProgram;->getDescription()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->description:Ljava/lang/String;

    .line 21
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    .line 22
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    .line 24
    :cond_1
    return-void
.end method


# virtual methods
.method public getChannelName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 43
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->channelName:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentVersion()Z
    .locals 1

    .prologue
    .line 239
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->currentVersion:Z

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .prologue
    .line 61
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getEpgEndTime()Ljava/util/Date;
    .locals 4

    .prologue
    .line 111
    new-instance v0, Ljava/util/Date;

    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getEpgEndTimeMilli()J
    .locals 2

    .prologue
    .line 107
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    return-wide v0
.end method

.method public getEpgStartTime()Ljava/util/Date;
    .locals 4

    .prologue
    .line 93
    new-instance v0, Ljava/util/Date;

    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    invoke-direct {v0, v2, v3}, Ljava/util/Date;-><init>(J)V

    return-object v0
.end method

.method public getEpgStartTimeMilli()J
    .locals 2

    .prologue
    .line 89
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    return-wide v0
.end method

.method public getFilename()Ljava/lang/String;
    .locals 1

    .prologue
    .line 125
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->filename:Ljava/lang/String;

    return-object v0
.end method

.method public getLastPlayPosition()J
    .locals 2

    .prologue
    .line 160
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->lastPlayPosition:J

    return-wide v0
.end method

.method public getLogicalChannelNumber()I
    .locals 1

    .prologue
    .line 34
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->logicalChannelNumber:I

    return v0
.end method

.method public getProgramName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 51
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->programName:Ljava/lang/String;

    return-object v0
.end method

.method public getRecordAtAirtimeMilli()J
    .locals 2

    .prologue
    .line 133
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordAtAirtimeMilli:J

    return-wide v0
.end method

.method public getRecordDurationHHMMStr()Ljava/lang/String;
    .locals 2

    .prologue
    .line 150
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordDurationMilli:J

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRecordDurationMilli()J
    .locals 2

    .prologue
    .line 146
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordDurationMilli:J

    return-wide v0
.end method

.method public isAudioOnly()Z
    .locals 1

    .prologue
    .line 69
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->audioOnly:Z

    return v0
.end method

.method public isEmptyEpg()Z
    .locals 1

    .prologue
    .line 79
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->emptyEpg:Z

    return v0
.end method

.method public isPaused()Z
    .locals 1

    .prologue
    .line 225
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->paused:Z

    return v0
.end method

.method public isPlaying()Z
    .locals 1

    .prologue
    .line 215
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->playing:Z

    return v0
.end method

.method public isSelected()Z
    .locals 1

    .prologue
    .line 197
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selected:Z

    return v0
.end method

.method public isWatchCompleted()Z
    .locals 1

    .prologue
    .line 180
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watchCompleted:Z

    return v0
.end method

.method public isWatched()Z
    .locals 1

    .prologue
    .line 170
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watched:Z

    return v0
.end method

.method public setCurrentVersion(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 235
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->currentVersion:Z

    .line 236
    return-void
.end method

.method public setEmptyEpg(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 83
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->emptyEpg:Z

    .line 84
    return-void
.end method

.method public setEpgEndTime(Ljava/util/Date;)V
    .locals 2
    .param p1, "val"    # Ljava/util/Date;

    .prologue
    .line 119
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    .line 120
    return-void
.end method

.method public setEpgEndTimeMilli(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 115
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgEndTimeMilli:J

    .line 116
    return-void
.end method

.method public setEpgStartTime(Ljava/util/Date;)V
    .locals 2
    .param p1, "val"    # Ljava/util/Date;

    .prologue
    .line 101
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    .line 102
    return-void
.end method

.method public setEpgStartTimeMilli(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 97
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->epgStartTimeMilli:J

    .line 98
    return-void
.end method

.method public setIsAudioOnly(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 73
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->audioOnly:Z

    .line 74
    return-void
.end method

.method public setLastPlayPosition(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 164
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->lastPlayPosition:J

    .line 165
    return-void
.end method

.method public setOnSelectionChanged(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;)V
    .locals 0
    .param p1, "selectedListner"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    .prologue
    .line 191
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    .line 192
    return-void
.end method

.method public setPaused(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 229
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->paused:Z

    .line 230
    return-void
.end method

.method public setPlaying(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 219
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->playing:Z

    .line 220
    return-void
.end method

.method public setProgramName(Ljava/lang/String;)V
    .locals 0
    .param p1, "val"    # Ljava/lang/String;

    .prologue
    .line 55
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->programName:Ljava/lang/String;

    .line 56
    return-void
.end method

.method public setRecordAtAirtimeMilli(J)V
    .locals 5
    .param p1, "val"    # J

    .prologue
    .line 137
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordAtAirtimeMilli:J

    .line 140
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

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->filename:Ljava/lang/String;

    .line 141
    return-void
.end method

.method public setRecordDurationMilli(J)V
    .locals 1
    .param p1, "val"    # J

    .prologue
    .line 154
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->recordDurationMilli:J

    .line 155
    return-void
.end method

.method public setSelected(Z)V
    .locals 2
    .param p1, "val"    # Z

    .prologue
    const/4 v1, 0x0

    .line 201
    if-eqz p1, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    if-eqz v0, :cond_0

    .line 202
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selectedListner:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;

    invoke-interface {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;->onSelected(Ljava/lang/Object;)V

    .line 204
    :cond_0
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selected:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    .line 205
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->playing:Z

    .line 206
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->paused:Z

    .line 209
    :cond_1
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->selected:Z

    .line 210
    return-void
.end method

.method public setWatchCompleted(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 184
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watchCompleted:Z

    .line 185
    return-void
.end method

.method public setWatched(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 174
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->watched:Z

    .line 175
    return-void
.end method
