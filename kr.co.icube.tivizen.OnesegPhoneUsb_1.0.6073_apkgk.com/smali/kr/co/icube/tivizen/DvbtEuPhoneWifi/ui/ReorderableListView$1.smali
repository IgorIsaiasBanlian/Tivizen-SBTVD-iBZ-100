.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;
.super Landroid/os/Handler;
.source "ReorderableListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    .line 44
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    const/4 v6, 0x0

    .line 48
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 50
    iget v4, p1, Landroid/os/Message;->what:I

    packed-switch v4, :pswitch_data_0

    .line 95
    :cond_0
    :goto_0
    return-void

    .line 53
    :pswitch_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v4, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 54
    .local v2, "v":Landroid/view/View;
    if-eqz v2, :cond_0

    .line 55
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    .line 57
    .local v0, "i":I
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v3, v4

    .line 59
    .local v3, "y":F
    const/4 v4, 0x0

    cmpg-float v4, v3, v4

    if-gez v4, :cond_1

    .line 60
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v4, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setDragIndex(I)V

    .line 61
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v4, v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelectionFromTop(II)V

    .line 62
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)J

    move-result-wide v4

    invoke-virtual {p0, v6, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 63
    :cond_1
    if-lez v0, :cond_0

    .line 64
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setDragIndex(I)V

    .line 65
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {v4, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelectionFromTop(II)V

    .line 66
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)J

    move-result-wide v4

    invoke-virtual {p0, v6, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 73
    .end local v0    # "i":I
    .end local v2    # "v":Landroid/view/View;
    .end local v3    # "y":F
    :pswitch_1
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildCount()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 74
    .restart local v2    # "v":Landroid/view/View;
    if-eqz v2, :cond_0

    .line 75
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    .line 76
    .restart local v0    # "i":I
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getCount()I

    move-result v4

    if-ge v0, v4, :cond_0

    .line 78
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getLastVisiblePosition()I

    move-result v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildByRealIndex(I)Landroid/view/View;

    move-result-object v1

    .line 79
    .local v1, "lastChild":Landroid/view/View;
    if-eqz v1, :cond_2

    .line 81
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getCount()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 82
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setDragIndex(I)V

    .line 83
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v6

    invoke-virtual {v4, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelectionFromTop(II)V

    .line 89
    :cond_2
    :goto_1
    const/4 v4, 0x1

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)J

    move-result-wide v6

    invoke-virtual {p0, v4, v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->sendEmptyMessageDelayed(IJ)Z

    goto/16 :goto_0

    .line 85
    :cond_3
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v5

    invoke-virtual {v4, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setSelectionFromTop(II)V

    goto :goto_1

    .line 50
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
