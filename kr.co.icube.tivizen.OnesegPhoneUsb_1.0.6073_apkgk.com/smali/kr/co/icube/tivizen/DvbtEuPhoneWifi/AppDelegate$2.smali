.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$2;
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 854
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

    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$2;->compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)I

    move-result v0

    return v0
.end method

.method public compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)I
    .locals 2
    .param p1, "lhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .param p2, "rhs"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .prologue
    .line 857
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v0

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v1

    iget v1, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    if-le v0, v1, :cond_0

    .line 858
    const/4 v0, 0x1

    .line 864
    :goto_0
    return v0

    .line 860
    :cond_0
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v0

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v1

    iget v1, v1, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    if-ge v0, v1, :cond_1

    .line 861
    const/4 v0, -0x1

    goto :goto_0

    .line 864
    :cond_1
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    goto :goto_0
.end method
