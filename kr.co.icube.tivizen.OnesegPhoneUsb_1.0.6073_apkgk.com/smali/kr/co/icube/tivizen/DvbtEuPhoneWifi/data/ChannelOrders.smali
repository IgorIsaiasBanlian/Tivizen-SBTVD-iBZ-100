.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;
.super Ljava/lang/Object;
.source "ChannelOrders.java"


# static fields
.field private static final KEY_RADIO_ORDER:Ljava/lang/String; = "radio_orders"

.field private static final KEY_TV_ORDER:Ljava/lang/String; = "tv_orders"

.field private static final PREF_NAME:Ljava/lang/String; = "channel_order"

.field public static final TYPE_RADIO:I = 0x1

.field public static final TYPE_TV:I


# instance fields
.field private context:Landroid/content/Context;

.field public radioOrders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public tvOrders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->tvOrders:Ljava/util/List;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->radioOrders:Ljava/util/List;

    .line 24
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->context:Landroid/content/Context;

    .line 26
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->init()V

    .line 27
    return-void
.end method


# virtual methods
.method public convertTypeToKeyString(I)Ljava/lang/String;
    .locals 1
    .param p1, "type"    # I

    .prologue
    .line 45
    packed-switch p1, :pswitch_data_0

    .line 52
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 47
    :pswitch_0
    const-string v0, "tv_orders"

    goto :goto_0

    .line 49
    :pswitch_1
    const-string v0, "radio_orders"

    goto :goto_0

    .line 45
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public init()V
    .locals 2

    .prologue
    .line 30
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->tvOrders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 31
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->radioOrders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 33
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->loadOrderList(I)Ljava/util/List;

    move-result-object v0

    .line 34
    .local v0, "l":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v0, :cond_0

    .line 35
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->tvOrders:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 38
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->loadOrderList(I)Ljava/util/List;

    move-result-object v0

    .line 39
    if-eqz v0, :cond_1

    .line 40
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->radioOrders:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 42
    :cond_1
    return-void
.end method

.method public loadOrderList(I)Ljava/util/List;
    .locals 7
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 57
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->context:Landroid/content/Context;

    const-string v5, "channel_order"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 58
    .local v2, "prefs":Landroid/content/SharedPreferences;
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->convertTypeToKeyString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 59
    .local v1, "orders":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 60
    const-string v3, "\\|"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 61
    .local v0, "l":[Ljava/lang/String;
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 64
    .end local v0    # "l":[Ljava/lang/String;
    :cond_0
    return-object v3
.end method

.method public saveOrderList(ILjava/util/List;)V
    .locals 1
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 68
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->saveOrderList(ILjava/util/List;Z)V

    .line 69
    return-void
.end method

.method public saveOrderList(ILjava/util/List;Z)V
    .locals 8
    .param p1, "type"    # I
    .param p3, "changeCache"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    const/4 v7, 0x0

    .line 73
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->context:Landroid/content/Context;

    const-string v5, "channel_order"

    invoke-virtual {v4, v5, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 75
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 76
    .local v2, "sb":Ljava/lang/StringBuffer;
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 79
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 80
    .local v3, "x":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 81
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->convertTypeToKeyString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v3, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 84
    :cond_0
    if-eqz p3, :cond_1

    .line 85
    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->setCacheList(ILjava/util/List;)V

    .line 88
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 89
    return-void

    .line 76
    .end local v3    # "x":Ljava/lang/String;
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 77
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v6

    invoke-virtual {v6}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, "|"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0
.end method

.method public setCacheList(ILjava/util/List;)V
    .locals 4
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 92
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    packed-switch p1, :pswitch_data_0

    .line 104
    :cond_0
    return-void

    .line 94
    :pswitch_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->tvOrders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 95
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 96
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->tvOrders:Ljava/util/List;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 99
    .end local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :pswitch_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->radioOrders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 100
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 101
    .restart local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/ChannelOrders;->radioOrders:Ljava/util/List;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 92
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
