.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$3;
.super Ljava/lang/Object;
.source "AppDelegate.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 867
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    check-cast p2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$3;->compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)I

    move-result v0

    return v0
.end method

.method public compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)I
    .locals 4
    .param p1, "lhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .param p2, "rhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .prologue
    const/4 v1, 0x1

    const/4 v0, -0x1

    .line 870
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v2

    iget v2, v2, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-lez v2, :cond_1

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v2

    iget v2, v2, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-nez v2, :cond_1

    .line 882
    :cond_0
    :goto_0
    return v0

    .line 873
    :cond_1
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v2

    iget v2, v2, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-nez v2, :cond_2

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v2

    iget v2, v2, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-lez v2, :cond_2

    move v0, v1

    .line 874
    goto :goto_0

    .line 876
    :cond_2
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v2

    iget v2, v2, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v3

    iget v3, v3, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-le v2, v3, :cond_3

    move v0, v1

    .line 877
    goto :goto_0

    .line 879
    :cond_3
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v1

    iget v1, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v2

    iget v2, v2, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-lt v1, v2, :cond_0

    .line 882
    const/4 v0, 0x0

    goto :goto_0
.end method
