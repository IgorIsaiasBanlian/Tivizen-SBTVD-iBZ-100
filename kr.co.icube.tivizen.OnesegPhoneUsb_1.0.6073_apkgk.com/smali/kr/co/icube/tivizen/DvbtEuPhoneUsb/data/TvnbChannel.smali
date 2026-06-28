.class public Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;
.super Ljava/lang/Object;
.source "TvnbChannel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;
    }
.end annotation


# instance fields
.field private channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

.field public dragging:Z

.field protected duplicated:Z

.field private epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

.field private isTempHidden:Z

.field private logicalChannelIndex:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    .line 27
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->isTempHidden:Z

    .line 39
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/channellist/T1ChannelInfo;)V
    .locals 2
    .param p1, "channelInfo"    # Lcom/valups/brengine/channellist/T1ChannelInfo;

    .prologue
    const/4 v1, 0x0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    .line 27
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->isTempHidden:Z

    .line 54
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    .line 55
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    .line 56
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/channellist/T1ChannelInfo;Z)V
    .locals 2
    .param p1, "channelInfo"    # Lcom/valups/brengine/channellist/T1ChannelInfo;
    .param p2, "duplicated"    # Z

    .prologue
    const/4 v1, 0x0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    .line 27
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->isTempHidden:Z

    .line 59
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    .line 60
    iput-boolean p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    .line 61
    return-void
.end method


# virtual methods
.method public clearEpgProgramList()V
    .locals 1

    .prologue
    .line 141
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;->clear()V

    .line 142
    return-void
.end method

.method public getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    return-object v0
.end method

.method public getKey()Lcom/valups/brengine/channellist/T1ChannelKey;
    .locals 1

    .prologue
    .line 122
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 124
    const/4 v0, 0x0

    .line 127
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-object v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    goto :goto_0
.end method

.method public getLogicalChannelIndex()I
    .locals 1

    .prologue
    .line 89
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->logicalChannelIndex:I

    return v0
.end method

.method public getLogicalChannelNumber()I
    .locals 1

    .prologue
    .line 132
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 133
    const/4 v0, -0x1

    .line 136
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 64
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v1, :cond_1

    .line 65
    const-string v0, ""

    .line 71
    :cond_0
    :goto_0
    return-object v0

    .line 67
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-object v0, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 68
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    if-eqz v1, :cond_0

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DUPE ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") abcd ABDC \uac00\ub098\ub2e4\ub77c \u79c1\u306f\u30ab\u30ca\u30c0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 1

    .prologue
    .line 50
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    return-object v0
.end method

.method public insertEpgProgramList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 160
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    invoke-virtual {v0, p1, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;->insertFrom(Ljava/util/List;Z)V

    .line 161
    return-void
.end method

.method public isAudioOnly()Z
    .locals 1

    .prologue
    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 78
    const/4 v0, 0x0

    .line 81
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-boolean v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    goto :goto_0
.end method

.method public isDuplicated()Z
    .locals 1

    .prologue
    .line 34
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    return v0
.end method

.method public isHdChannel()Z
    .locals 1

    .prologue
    .line 107
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 108
    const/4 v0, 0x0

    .line 110
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-boolean v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    goto :goto_0
.end method

.method public isHidden()Z
    .locals 1

    .prologue
    .line 93
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 94
    const/4 v0, 0x1

    .line 96
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-boolean v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    goto :goto_0
.end method

.method public isTempHidden()Z
    .locals 1

    .prologue
    .line 42
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->isTempHidden:Z

    return v0
.end method

.method public setEpgProgramList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 156
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;

    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->duplicated:Z

    invoke-virtual {v0, p1, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Ljava/util/List;Z)V

    .line 157
    return-void
.end method

.method public setHdChannel(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 114
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 118
    :goto_0
    return-void

    .line 117
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iput-boolean p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    goto :goto_0
.end method

.method public setHidden(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 100
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 104
    :goto_0
    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iput-boolean p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    goto :goto_0
.end method

.method public setIsTempHidden(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 46
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->isTempHidden:Z

    .line 47
    return-void
.end method

.method public setLogicalChannelIndex(I)V
    .locals 0
    .param p1, "logicalChannelIndex"    # I

    .prologue
    .line 85
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/TvnbChannel;->logicalChannelIndex:I

    .line 86
    return-void
.end method
