.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;
.super Ljava/lang/Object;
.source "ReorderableListView.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->onTouchEvent(Landroid/view/MotionEvent;)Z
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 4
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    const/4 v3, 0x0

    .line 224
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;Z)V

    .line 226
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    move-result-object v2

    iget v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildByRealIndex(I)Landroid/view/View;

    move-result-object v0

    .line 227
    .local v0, "v":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 231
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 232
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    .line 233
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    move-result-object v2

    iget v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    invoke-interface {v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;->onDragStateChanged(IZ)V

    .line 235
    :cond_1
    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 220
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 2
    .param p1, "animation"    # Landroid/view/animation/Animation;

    .prologue
    .line 215
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;Z)V

    .line 216
    return-void
.end method
