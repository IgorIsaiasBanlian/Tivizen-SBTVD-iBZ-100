.class public Lkr/co/icube/baristar/listview/BNBaseAdapter;
.super Landroid/widget/BaseAdapter;
.source "BNBaseAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;,
        Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;,
        Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/widget/BaseAdapter;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "BNBaseAdapter"


# instance fields
.field protected mArrayList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<TT;>;"
        }
    .end annotation
.end field

.field protected mButtonListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkr/co/icube/baristar/listview/BNBaseAdapter",
            "<TT;>.Button",
            "Listener;"
        }
    .end annotation
.end field

.field protected mContext:Landroid/content/Context;

.field protected mInflater:Landroid/view/LayoutInflater;

.field protected mLayout:I

.field protected onAccessoryViewClickListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

.field protected selectedPosition:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I

    .prologue
    .line 49
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    .line 28
    const/4 v0, -0x1

    iput v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->selectedPosition:I

    .line 31
    new-instance v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;

    invoke-direct {v0, p0, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;Landroid/widget/BaseAdapter;)V

    iput-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mButtonListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;

    .line 36
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->onAccessoryViewClickListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

    .line 51
    iput-object p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mContext:Landroid/content/Context;

    .line 52
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mContext:Landroid/content/Context;

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 54
    iput p2, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mLayout:I

    .line 55
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "layout"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 59
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    .local p3, "arrayList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    invoke-direct {p0, p1, p2}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 60
    iput-object p3, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    .line 61
    return-void
.end method


# virtual methods
.method public accesoryButtonClicked(I)V
    .locals 0
    .param p1, "position"    # I

    .prologue
    .line 138
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    return-void
.end method

.method public changeArrayList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 74
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<TT;>;"
    iput-object p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    .line 75
    return-void
.end method

.method public getCount()I
    .locals 2

    .prologue
    .line 79
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    iget-object v1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    monitor-enter v1

    .line 80
    :try_start_0
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    monitor-exit v1

    return v0

    .line 79
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 2
    .param p1, "position"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .prologue
    .line 86
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    iget-object v1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    monitor-enter v1

    .line 87
    :try_start_0
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    monitor-exit v1

    return-object v0

    .line 86
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 93
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    int-to-long v0, p1

    return-wide v0
.end method

.method public getList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<TT;>;"
        }
    .end annotation

    .prologue
    .line 184
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    return-object v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 115
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    if-nez p2, :cond_0

    .line 117
    iget-object v1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v2, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mLayout:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 118
    new-instance v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 125
    .local v0, "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>.ViewHolder;"
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 132
    :goto_0
    return-object p2

    .line 129
    .end local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>.ViewHolder;"
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    .restart local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>.ViewHolder;"
    goto :goto_0
.end method

.method public reloadData()V
    .locals 2

    .prologue
    .line 142
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lkr/co/icube/baristar/listview/BNBaseAdapter$1;

    invoke-direct {v1, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$1;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 149
    return-void
.end method

.method public setArrayList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<TT;>;)V"
        }
    .end annotation

    .prologue
    .line 67
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    .local p1, "arrayList":Ljava/util/List;, "Ljava/util/List<TT;>;"
    iget-object v1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    monitor-enter v1

    .line 68
    :try_start_0
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 69
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 67
    monitor-exit v1

    .line 71
    return-void

    .line 67
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setOnAccessoryViewClickListener(Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;)V
    .locals 0

    .prologue
    .line 45
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    .local p1, "listener":Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;, "Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;"
    iput-object p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->onAccessoryViewClickListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

    .line 46
    return-void
.end method

.method public setSelectedPosition(I)V
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 98
    .local p0, "this":Lkr/co/icube/baristar/listview/BNBaseAdapter;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<TT;>;"
    iget v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->selectedPosition:I

    if-eq v0, p1, :cond_0

    .line 104
    iput p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter;->selectedPosition:I

    .line 105
    invoke-virtual {p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter;->reloadData()V

    .line 107
    :cond_0
    return-void
.end method
