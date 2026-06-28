.class public Lcom/valups/brengine/channellist/DABChannelKey;
.super Lcom/valups/brengine/channellist/T1ChannelKey;
.source "DABChannelKey.java"


# instance fields
.field public channelIndex:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Lcom/valups/brengine/channellist/T1ChannelKey;-><init>()V

    return-void
.end method

.method public static createDABChannelKey(I)Lcom/valups/brengine/channellist/DABChannelKey;
    .locals 1
    .param p0, "channelIndex"    # I

    .prologue
    .line 8
    new-instance v0, Lcom/valups/brengine/channellist/DABChannelKey;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/DABChannelKey;-><init>()V

    .line 9
    .local v0, "chKey":Lcom/valups/brengine/channellist/DABChannelKey;
    iput p0, v0, Lcom/valups/brengine/channellist/DABChannelKey;->channelIndex:I

    .line 10
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "standard=dab; "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/valups/brengine/channellist/DABChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toTuneString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "channel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/valups/brengine/channellist/DABChannelKey;->channelIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
