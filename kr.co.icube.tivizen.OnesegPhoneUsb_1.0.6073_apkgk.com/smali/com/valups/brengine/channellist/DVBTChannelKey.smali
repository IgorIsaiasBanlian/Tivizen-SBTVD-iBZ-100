.class public Lcom/valups/brengine/channellist/DVBTChannelKey;
.super Lcom/valups/brengine/channellist/T1ChannelKey;
.source "DVBTChannelKey.java"


# instance fields
.field public bandwidth:I

.field public frequency:I

.field public programNumber:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Lcom/valups/brengine/channellist/T1ChannelKey;-><init>()V

    return-void
.end method

.method public static createDVBTChannelKey(III)Lcom/valups/brengine/channellist/DVBTChannelKey;
    .locals 1
    .param p0, "frequency"    # I
    .param p1, "bandwidth"    # I
    .param p2, "programNumber"    # I

    .prologue
    .line 11
    new-instance v0, Lcom/valups/brengine/channellist/DVBTChannelKey;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/DVBTChannelKey;-><init>()V

    .line 12
    .local v0, "key":Lcom/valups/brengine/channellist/DVBTChannelKey;
    iput p0, v0, Lcom/valups/brengine/channellist/DVBTChannelKey;->frequency:I

    .line 13
    iput p1, v0, Lcom/valups/brengine/channellist/DVBTChannelKey;->bandwidth:I

    .line 14
    iput p2, v0, Lcom/valups/brengine/channellist/DVBTChannelKey;->programNumber:I

    .line 15
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 25
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DVBTChannelKey [frequency="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/valups/brengine/channellist/DVBTChannelKey;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 26
    iget v1, p0, Lcom/valups/brengine/channellist/DVBTChannelKey;->bandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", programNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/valups/brengine/channellist/DVBTChannelKey;->programNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toTuneString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "frequency="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/valups/brengine/channellist/DVBTChannelKey;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; bandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/valups/brengine/channellist/DVBTChannelKey;->bandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; programNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/valups/brengine/channellist/DVBTChannelKey;->programNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
