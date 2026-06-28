.class public Lcom/valups/brengine/channellist/T1ChannelListRetriever;
.super Ljava/lang/Object;
.source "T1ChannelListRetriever.java"


# static fields
.field public static final BROADCAST_ATSC_MH:I = 0x3

.field public static final BROADCAST_CMMB:I = 0x5

.field public static final BROADCAST_DAB:I = 0x6

.field public static final BROADCAST_DVBT:I = 0x1

.field public static final BROADCAST_ISDBT:I = 0x2

.field public static final BROADCAST_TDMB:I = 0x4


# instance fields
.field public channelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/channellist/T1ChannelInfo;",
            ">;"
        }
    .end annotation
.end field

.field public count:I

.field public key:I

.field public read:I

.field public remain:I

.field public standard:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->channelList:Ljava/util/List;

    .line 30
    return-void
.end method


# virtual methods
.method public addChannelInfo(Lcom/valups/brengine/channellist/T1ChannelInfo;)Z
    .locals 3
    .param p1, "info"    # Lcom/valups/brengine/channellist/T1ChannelInfo;

    .prologue
    .line 34
    const-string v0, "T1"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addChannel : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->channelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getChannelInfo(I)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 1
    .param p1, "idx"    # I

    .prologue
    .line 44
    iget-object v0, p0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->channelList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    return-object v0
.end method

.method public getChannelList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/channellist/T1ChannelInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 40
    iget-object v0, p0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->channelList:Ljava/util/List;

    return-object v0
.end method
