.class public Lcom/valups/brengine/channellist/ISDBTChannelKey;
.super Lcom/valups/brengine/channellist/T1ChannelKey;
.source "ISDBTChannelKey.java"


# instance fields
.field public channelNumber:I

.field public frequency:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Lcom/valups/brengine/channellist/T1ChannelKey;-><init>()V

    return-void
.end method

.method public static createISDBTChannelKey(II)Lcom/valups/brengine/channellist/ISDBTChannelKey;
    .locals 1
    .param p0, "frequency"    # I
    .param p1, "channelNumber"    # I

    .prologue
    .line 10
    new-instance v0, Lcom/valups/brengine/channellist/ISDBTChannelKey;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/ISDBTChannelKey;-><init>()V

    .line 11
    .local v0, "key":Lcom/valups/brengine/channellist/ISDBTChannelKey;
    iput p0, v0, Lcom/valups/brengine/channellist/ISDBTChannelKey;->frequency:I

    .line 12
    iput p1, v0, Lcom/valups/brengine/channellist/ISDBTChannelKey;->channelNumber:I

    .line 13
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ISDBTChannelKey [frequency="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/valups/brengine/channellist/ISDBTChannelKey;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toTuneString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "frequency="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/valups/brengine/channellist/ISDBTChannelKey;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; channelNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/valups/brengine/channellist/ISDBTChannelKey;->channelNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
