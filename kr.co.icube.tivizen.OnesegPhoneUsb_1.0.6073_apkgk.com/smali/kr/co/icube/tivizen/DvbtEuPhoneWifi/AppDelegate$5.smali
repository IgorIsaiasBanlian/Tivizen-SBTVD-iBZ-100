.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$5;
.super Ljava/lang/Object;
.source "AppDelegate.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->sortBySeqNo(Ljava/util/List;I)V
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 928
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

    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$5;->compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)I

    move-result v0

    return v0
.end method

.method public compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)I
    .locals 2
    .param p1, "lhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .param p2, "rhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .prologue
    .line 931
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v0

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v1

    iget v1, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-le v0, v1, :cond_0

    .line 932
    const/4 v0, 0x1

    .line 937
    :goto_0
    return v0

    .line 934
    :cond_0
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v0

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v1

    iget v1, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-ge v0, v1, :cond_1

    .line 935
    const/4 v0, -0x1

    goto :goto_0

    .line 937
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
