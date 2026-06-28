.class Lkr/co/icube/baristar/listview/BNBaseAdapter$1;
.super Ljava/lang/Object;
.source "BNBaseAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/baristar/listview/BNBaseAdapter;->reloadData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;


# direct methods
.method constructor <init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter$1;->this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 146
    iget-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter$1;->this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;

    invoke-virtual {v0}, Lkr/co/icube/baristar/listview/BNBaseAdapter;->notifyDataSetChanged()V

    .line 147
    return-void
.end method
