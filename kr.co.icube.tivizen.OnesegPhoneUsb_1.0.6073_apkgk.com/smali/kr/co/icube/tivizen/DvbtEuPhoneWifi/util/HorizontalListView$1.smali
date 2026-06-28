.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;
.super Landroid/database/DataSetObserver;
.source "HorizontalListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    .line 62
    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 3

    .prologue
    .line 66
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    monitor-enter v1

    .line 67
    :try_start_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;Z)V

    .line 66
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->invalidate()V

    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->requestLayout()V

    .line 71
    return-void

    .line 66
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public onInvalidated()V
    .locals 1

    .prologue
    .line 75
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V

    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->invalidate()V

    .line 77
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->requestLayout()V

    .line 78
    return-void
.end method
