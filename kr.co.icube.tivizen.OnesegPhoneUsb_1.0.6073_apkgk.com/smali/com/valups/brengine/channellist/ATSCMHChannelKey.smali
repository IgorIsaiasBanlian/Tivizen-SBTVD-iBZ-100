.class public Lcom/valups/brengine/channellist/ATSCMHChannelKey;
.super Lcom/valups/brengine/channellist/T1ChannelKey;
.source "ATSCMHChannelKey.java"


# instance fields
.field public bandwidth:I

.field public ensembleService:I

.field public frequency:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Lcom/valups/brengine/channellist/T1ChannelKey;-><init>()V

    return-void
.end method

.method public static createATSCMHChannelKey(III)Lcom/valups/brengine/channellist/ATSCMHChannelKey;
    .locals 1
    .param p0, "frequency"    # I
    .param p1, "bandwidth"    # I
    .param p2, "ensembleService"    # I

    .prologue
    .line 11
    new-instance v0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/ATSCMHChannelKey;-><init>()V

    .line 12
    .local v0, "key":Lcom/valups/brengine/channellist/ATSCMHChannelKey;
    iput p0, v0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;->frequency:I

    .line 13
    iput p1, v0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;->bandwidth:I

    .line 14
    iput p2, v0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;->ensembleService:I

    .line 15
    return-object v0
.end method


# virtual methods
.method public toTuneString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "standard=atsc-mh; frequency="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;->frequency:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; bandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;->bandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; ensembleService="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/valups/brengine/channellist/ATSCMHChannelKey;->ensembleService:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
