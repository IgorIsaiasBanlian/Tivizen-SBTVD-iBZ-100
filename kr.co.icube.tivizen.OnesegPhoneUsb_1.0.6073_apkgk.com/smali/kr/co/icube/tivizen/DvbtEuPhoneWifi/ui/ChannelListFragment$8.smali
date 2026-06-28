.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;
.super Ljava/lang/Object;
.source "ChannelListFragment.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 332
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDragStateChanged(IZ)V
    .locals 2
    .param p1, "index"    # I
    .param p2, "dragging"    # Z

    .prologue
    .line 387
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getList()Ljava/util/List;

    move-result-object v0

    .line 388
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    iput-boolean p2, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->dragging:Z

    .line 389
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->notifyDataSetChanged()V

    .line 390
    return-void
.end method

.method public onOrderChanged(II)V
    .locals 12
    .param p1, "from"    # I
    .param p2, "to"    # I

    .prologue
    .line 336
    if-eq p1, p2, :cond_3

    .line 338
    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    move-result-object v10

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getList()Ljava/util/List;

    move-result-object v3

    .line 340
    .local v3, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v10

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannelListCheckIndex()I

    move-result v0

    .line 342
    .local v0, "i":I
    if-ltz v0, :cond_4

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    if-ge v0, v10, :cond_4

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-object v6, v10

    .line 344
    .local v6, "x":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :goto_0
    invoke-interface {v3, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 345
    .local v2, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-interface {v3, p2, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 347
    if-eqz v6, :cond_0

    .line 349
    invoke-interface {v3, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v9

    .local v9, "xi":I
    if-eq v9, v0, :cond_0

    .line 350
    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v10

    invoke-virtual {v10, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChannelListCheckIndex(I)V

    .line 354
    .end local v9    # "xi":I
    :cond_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    const/4 v11, 0x1

    if-le v10, v11, :cond_2

    .line 355
    const/4 v4, 0x0

    .line 357
    .local v4, "n":Z
    :cond_1
    const/4 v4, 0x0

    .line 358
    const/4 v1, 0x0

    .local v1, "idx":I
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    if-lt v1, v10, :cond_5

    .line 377
    if-nez v4, :cond_1

    .line 380
    .end local v1    # "idx":I
    .end local v4    # "n":Z
    :cond_2
    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$8;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;

    move-result-object v10

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->notifyDataSetChanged()V

    .line 382
    .end local v0    # "i":I
    .end local v2    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v3    # "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v6    # "x":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_3
    return-void

    .line 342
    .restart local v0    # "i":I
    .restart local v3    # "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    :cond_4
    const/4 v6, 0x0

    goto :goto_0

    .line 359
    .restart local v1    # "idx":I
    .restart local v2    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .restart local v4    # "n":Z
    .restart local v6    # "x":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_5
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 360
    .local v7, "x1":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    add-int/lit8 v10, v1, 0x1

    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 369
    .local v8, "x2":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    iget v10, v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    iget v11, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    if-le v10, v11, :cond_6

    .line 370
    iget v5, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    .line 371
    .local v5, "t":I
    iget v10, v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    iput v10, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    .line 372
    iput v5, v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    .line 373
    const/4 v4, 0x1

    .line 358
    .end local v5    # "t":I
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method
