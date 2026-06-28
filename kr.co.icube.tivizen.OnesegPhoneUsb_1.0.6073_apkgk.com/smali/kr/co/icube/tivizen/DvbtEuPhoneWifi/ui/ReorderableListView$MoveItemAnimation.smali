.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;
.super Landroid/view/animation/Animation;
.source "ReorderableListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MoveItemAnimation"
.end annotation


# instance fields
.field private from:I

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

.field private to:I


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;II)V
    .locals 0
    .param p2, "from"    # I
    .param p3, "to"    # I

    .prologue
    .line 378
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    .line 379
    iput p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->from:I

    .line 380
    iput p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->to:I

    .line 381
    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 5
    .param p1, "interpolatedTime"    # F
    .param p2, "t"    # Landroid/view/animation/Transformation;

    .prologue
    .line 386
    invoke-super {p0, p1, p2}, Landroid/view/animation/Animation;->applyTransformation(FLandroid/view/animation/Transformation;)V

    .line 388
    const v1, 0x3fcccccd    # 1.6f

    mul-float v0, p1, v1

    .line 390
    .local v0, "x":F
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    .line 391
    const/high16 v0, 0x3f800000    # 1.0f

    .line 394
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->from:I

    int-to-float v2, v2

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->to:I

    iget v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->from:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;I)V

    .line 395
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->invalidate()V

    .line 396
    return-void
.end method
