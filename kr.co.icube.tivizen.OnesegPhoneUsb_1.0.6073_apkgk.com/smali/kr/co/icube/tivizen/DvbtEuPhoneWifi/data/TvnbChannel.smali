.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
.super Ljava/lang/Object;
.source "TvnbChannel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    }
.end annotation


# instance fields
.field private channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

.field public dragging:Z

.field protected duplicated:Z

.field private epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

.field private isTempHidden:Z

.field private logicalChannelIndex:I

.field public orderTemp:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .line 27
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden:Z

    .line 40
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/channellist/T1ChannelInfo;)V
    .locals 2
    .param p1, "channelInfo"    # Lcom/valups/brengine/channellist/T1ChannelInfo;

    .prologue
    const/4 v1, 0x0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .line 27
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden:Z

    .line 55
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    .line 56
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    .line 57
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/channellist/T1ChannelInfo;Z)V
    .locals 2
    .param p1, "channelInfo"    # Lcom/valups/brengine/channellist/T1ChannelInfo;
    .param p2, "duplicated"    # Z

    .prologue
    const/4 v1, 0x0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .line 27
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden:Z

    .line 60
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    .line 61
    iput-boolean p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    .line 62
    return-void
.end method


# virtual methods
.method public clearEpgProgramList()V
    .locals 1

    .prologue
    .line 142
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->clear()V

    .line 143
    return-void
.end method

.method public getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    .locals 1

    .prologue
    .line 147
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    return-object v0
.end method

.method public getKey()Lcom/valups/brengine/channellist/T1ChannelKey;
    .locals 1

    .prologue
    .line 123
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 125
    const/4 v0, 0x0

    .line 128
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-object v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    goto :goto_0
.end method

.method public getLogicalChannelIndex()I
    .locals 1

    .prologue
    .line 90
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->logicalChannelIndex:I

    return v0
.end method

.method public getLogicalChannelNumber()I
    .locals 1

    .prologue
    .line 133
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 134
    const/4 v0, -0x1

    .line 137
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    goto :goto_0
.end method

.method public getName()Ljava/lang/String;
    .locals 3

    .prologue
    .line 65
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v1, :cond_1

    .line 66
    const-string v0, ""

    .line 72
    :cond_0
    :goto_0
    return-object v0

    .line 68
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-object v0, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 69
    .local v0, "str":Ljava/lang/String;
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    if-eqz v1, :cond_0

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DUPE ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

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
    .line 51
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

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
    .line 161
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    invoke-virtual {v0, p1, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->insertFrom(Ljava/util/List;Z)V

    .line 162
    return-void
.end method

.method public isAudioOnly()Z
    .locals 1

    .prologue
    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 79
    const/4 v0, 0x0

    .line 82
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-boolean v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    goto :goto_0
.end method

.method public isDuplicated()Z
    .locals 1

    .prologue
    .line 35
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    return v0
.end method

.method public isHdChannel()Z
    .locals 1

    .prologue
    .line 108
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 109
    const/4 v0, 0x0

    .line 111
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-boolean v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    goto :goto_0
.end method

.method public isHidden()Z
    .locals 1

    .prologue
    .line 94
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 95
    const/4 v0, 0x1

    .line 97
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iget-boolean v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    goto :goto_0
.end method

.method public isTempHidden()Z
    .locals 1

    .prologue
    .line 43
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden:Z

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
    .line 157
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->epgProgramList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->duplicated:Z

    invoke-virtual {v0, p1, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Ljava/util/List;Z)V

    .line 158
    return-void
.end method

.method public setHdChannel(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 119
    :goto_0
    return-void

    .line 118
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iput-boolean p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    goto :goto_0
.end method

.method public setHidden(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 101
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    if-nez v0, :cond_0

    .line 105
    :goto_0
    return-void

    .line 104
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->channelInfo:Lcom/valups/brengine/channellist/T1ChannelInfo;

    iput-boolean p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    goto :goto_0
.end method

.method public setIsTempHidden(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 47
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden:Z

    .line 48
    return-void
.end method

.method public setLogicalChannelIndex(I)V
    .locals 0
    .param p1, "logicalChannelIndex"    # I

    .prologue
    .line 86
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->logicalChannelIndex:I

    .line 87
    return-void
.end method
