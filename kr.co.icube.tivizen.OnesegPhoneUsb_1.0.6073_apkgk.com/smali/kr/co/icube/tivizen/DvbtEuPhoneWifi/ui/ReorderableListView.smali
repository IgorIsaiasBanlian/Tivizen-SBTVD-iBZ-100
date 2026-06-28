.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;
.super Landroid/widget/ListView;
.source "ReorderableListView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;
    }
.end annotation


# static fields
.field private static final UID_SCROLL_DOWN:I = 0x1

.field private static final UID_SCROLL_UP:I


# instance fields
.field private animY:I

.field private animating:Z

.field private animationDuration:J

.field private continousScrollDelay:J

.field private drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

.field private dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

.field private dragY:I

.field private drawHollowOnDragging:Z

.field private handler:Landroid/os/Handler;

.field private sensitiveSize:I

.field private startScrollDelay:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 109
    invoke-direct {p0, p1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 22
    const-wide/16 v0, 0x190

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animationDuration:J

    .line 29
    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    .line 30
    const-wide/16 v0, 0x12c

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->continousScrollDelay:J

    .line 36
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    .line 38
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    .line 44
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    .line 110
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->init()V

    .line 111
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 104
    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 22
    const-wide/16 v0, 0x190

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animationDuration:J

    .line 29
    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    .line 30
    const-wide/16 v0, 0x12c

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->continousScrollDelay:J

    .line 36
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    .line 38
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    .line 44
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    .line 105
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->init()V

    .line 106
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 99
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 22
    const-wide/16 v0, 0x190

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animationDuration:J

    .line 29
    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    .line 30
    const-wide/16 v0, 0x12c

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->continousScrollDelay:J

    .line 36
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    .line 38
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    .line 44
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    .line 100
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->init()V

    .line 101
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)J
    .locals 2

    .prologue
    .line 30
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->continousScrollDelay:J

    return-wide v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;I)V
    .locals 0

    .prologue
    .line 24
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animY:I

    return-void
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;Z)V
    .locals 0

    .prologue
    .line 21
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    return-void
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;
    .locals 1

    .prologue
    .line 36
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V
    .locals 0

    .prologue
    .line 159
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->showAllChildren()V

    return-void
.end method

.method private init()V
    .locals 1

    .prologue
    .line 114
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->convertDipToPx(F)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->sensitiveSize:I

    .line 115
    return-void
.end method

.method private showAllChildren()V
    .locals 3

    .prologue
    .line 160
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildCount()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 163
    return-void

    .line 161
    :cond_0
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 160
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method


# virtual methods
.method public convertDipToPx(F)F
    .locals 2
    .param p1, "dp"    # F

    .prologue
    .line 284
    const/4 v0, 0x1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    const/4 v3, 0x0

    .line 120
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget-boolean v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    if-eqz v2, :cond_1

    .line 121
    :cond_0
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildCount()I

    move-result v2

    if-lt v0, v2, :cond_4

    .line 127
    .end local v0    # "i":I
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/ListView;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 129
    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget-boolean v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    if-eqz v2, :cond_3

    .line 131
    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildByRealIndex(I)Landroid/view/View;

    move-result-object v1

    .line 132
    .local v1, "v":Landroid/view/View;
    if-eqz v1, :cond_3

    .line 133
    const/4 v4, 0x0

    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    if-nez v2, :cond_6

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v2, v5

    :goto_1
    int-to-float v2, v2

    invoke-virtual {p1, v4, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 134
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {p1, v3, v3, v2, v4}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 136
    invoke-virtual {v1, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 139
    .end local v1    # "v":Landroid/view/View;
    :cond_3
    return-void

    .line 122
    .restart local v0    # "i":I
    :cond_4
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 123
    .restart local v1    # "v":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v2

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget v4, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    if-eq v2, v4, :cond_5

    move v2, v3

    :goto_2
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 121
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 123
    :cond_5
    const/4 v2, 0x4

    goto :goto_2

    .line 133
    .end local v0    # "i":I
    :cond_6
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animY:I

    goto :goto_1
.end method

.method public getChildAtCoord(FFLandroid/view/ViewGroup;)Landroid/view/View;
    .locals 3
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "vg"    # Landroid/view/ViewGroup;

    .prologue
    .line 288
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 295
    const/4 v1, 0x0

    :cond_0
    return-object v1

    .line 289
    :cond_1
    invoke-virtual {p3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 290
    .local v1, "v":Landroid/view/View;
    invoke-virtual {p0, p1, p2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->isPointInsideView(FFLandroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 288
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getChildByRealIndex(I)Landroid/view/View;
    .locals 3
    .param p1, "index"    # I

    .prologue
    .line 142
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildCount()I

    move-result v2

    if-lt v0, v2, :cond_1

    .line 148
    const/4 v1, 0x0

    :cond_0
    return-object v1

    .line 143
    :cond_1
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 144
    .local v1, "v":Landroid/view/View;
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v2

    if-eq v2, p1, :cond_0

    .line 142
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getContinousScrollDelay()J
    .locals 2

    .prologue
    .line 342
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->continousScrollDelay:J

    return-wide v0
.end method

.method public getDragY()I
    .locals 1

    .prologue
    .line 366
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    return v0
.end method

.method public getDraggingIndex()I
    .locals 1

    .prologue
    .line 156
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    return v0
.end method

.method public getSensitiveSize()I
    .locals 1

    .prologue
    .line 350
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->sensitiveSize:I

    return v0
.end method

.method public getStartScrollDelay()J
    .locals 2

    .prologue
    .line 334
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    return-wide v0
.end method

.method public isAnimating()Z
    .locals 1

    .prologue
    .line 400
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    return v0
.end method

.method public isDragging()Z
    .locals 1

    .prologue
    .line 152
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget-boolean v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    return v0
.end method

.method public isDrawHollowOnDragging()Z
    .locals 1

    .prologue
    .line 358
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    return v0
.end method

.method public isPointInsideView(FFLandroid/view/View;)Z
    .locals 6
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "v"    # Landroid/view/View;

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 300
    const/4 v5, 0x2

    new-array v0, v5, [I

    .line 301
    .local v0, "l":[I
    invoke-virtual {p3, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 303
    aget v1, v0, v4

    .line 304
    .local v1, "vx":I
    aget v2, v0, v3

    .line 306
    .local v2, "vy":I
    int-to-float v5, v1

    cmpl-float v5, p1, v5

    if-lez v5, :cond_0

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v5, v1

    int-to-float v5, v5

    cmpg-float v5, p1, v5

    if-gez v5, :cond_0

    int-to-float v5, v2

    cmpl-float v5, p2, v5

    if-lez v5, :cond_0

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v5, v2

    int-to-float v5, v5

    cmpg-float v5, p2, v5

    if-gez v5, :cond_0

    :goto_0
    return v3

    :cond_0
    move v3, v4

    goto :goto_0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x1

    .line 168
    iget-boolean v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    if-eqz v9, :cond_0

    .line 280
    :goto_0
    return v7

    .line 171
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v9

    packed-switch v9, :pswitch_data_0

    .line 280
    :cond_1
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/ListView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v7

    goto :goto_0

    .line 175
    :pswitch_0
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget-boolean v8, v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    if-eqz v8, :cond_1

    goto :goto_0

    .line 183
    :pswitch_1
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget-boolean v9, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    if-eqz v9, :cond_1

    .line 185
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iput-boolean v8, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    .line 186
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget v9, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    invoke-virtual {p0, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildByRealIndex(I)Landroid/view/View;

    move-result-object v5

    .line 187
    .local v5, "v":Landroid/view/View;
    if-nez v5, :cond_4

    move v6, v7

    .line 189
    .local v6, "weird":Z
    :goto_2
    if-nez v6, :cond_2

    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    if-eqz v9, :cond_3

    iget-boolean v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    if-nez v9, :cond_3

    .line 190
    :cond_2
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->showAllChildren()V

    .line 191
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    iget-object v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget v10, v10, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    invoke-interface {v9, v10, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;->onDragStateChanged(IZ)V

    .line 193
    :cond_3
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    invoke-virtual {v9, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 194
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    invoke-virtual {v9, v7}, Landroid/os/Handler;->removeMessages(I)V

    .line 196
    if-nez v6, :cond_1

    .line 201
    iget-boolean v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    if-nez v9, :cond_5

    .line 203
    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .end local v6    # "weird":Z
    :cond_4
    move v6, v8

    .line 187
    goto :goto_2

    .line 207
    .restart local v6    # "weird":Z
    :cond_5
    iput-boolean v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animating:Z

    .line 209
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v4

    .line 210
    .local v4, "to":I
    iget v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v9

    div-int/lit8 v9, v9, 0x2

    sub-int v1, v8, v9

    .line 211
    .local v1, "from":I
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;

    invoke-direct {v0, p0, v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;II)V

    .line 212
    .local v0, "anim":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;

    invoke-direct {v8, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;)V

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 237
    iget-wide v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->animationDuration:J

    invoke-virtual {v0, v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;->setDuration(J)V

    .line 239
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    .line 247
    .end local v0    # "anim":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$MoveItemAnimation;
    .end local v1    # "from":I
    .end local v4    # "to":I
    .end local v5    # "v":Landroid/view/View;
    .end local v6    # "weird":Z
    :pswitch_2
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget-boolean v9, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    if-eqz v9, :cond_1

    .line 251
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v9

    float-to-int v9, v9

    iput v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    .line 253
    iget v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    iget v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->sensitiveSize:I

    if-ge v9, v10, :cond_7

    .line 254
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    invoke-virtual {v9, v8}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v9

    if-nez v9, :cond_6

    .line 255
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    iget-wide v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    invoke-virtual {v9, v8, v10, v11}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 273
    :cond_6
    :goto_3
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->invalidate()V

    goto/16 :goto_0

    .line 257
    :cond_7
    iget v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getHeight()I

    move-result v10

    iget v11, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->sensitiveSize:I

    sub-int/2addr v10, v11

    if-le v9, v10, :cond_8

    .line 258
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    invoke-virtual {v8, v7}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v8

    if-nez v8, :cond_6

    .line 259
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    iget-wide v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    invoke-virtual {v8, v7, v10, v11}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_3

    .line 263
    :cond_8
    iget-object v9, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    invoke-virtual {v9, v8}, Landroid/os/Handler;->removeMessages(I)V

    .line 264
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->handler:Landroid/os/Handler;

    invoke-virtual {v8, v7}, Landroid/os/Handler;->removeMessages(I)V

    .line 266
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v9

    invoke-virtual {p0, v8, v9, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getChildAtCoord(FFLandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 267
    .local v2, "s":Landroid/view/View;
    if-eqz v2, :cond_6

    .line 268
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    .line 269
    .local v3, "target":I
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->setDragIndex(I)V

    goto :goto_3

    .line 171
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public setContinousScrollDelay(J)V
    .locals 1
    .param p1, "continousScrollDelay"    # J

    .prologue
    .line 346
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->continousScrollDelay:J

    .line 347
    return-void
.end method

.method public setDragIndex(I)V
    .locals 2
    .param p1, "target"    # I

    .prologue
    .line 327
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iget v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    invoke-interface {v0, v1, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;->onOrderChanged(II)V

    .line 330
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iput p1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    .line 331
    return-void
.end method

.method public setDragStateChangedListener(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;)V
    .locals 0
    .param p1, "dragStateChangedListener"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    .prologue
    .line 315
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    .line 316
    return-void
.end method

.method public setDragY(I)V
    .locals 0
    .param p1, "dragY"    # I

    .prologue
    .line 370
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragY:I

    .line 371
    return-void
.end method

.method public setDrawHollowOnDragging(Z)V
    .locals 0
    .param p1, "drawHollowOnDragging"    # Z

    .prologue
    .line 362
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drawHollowOnDragging:Z

    .line 363
    return-void
.end method

.method public setSensitiveSize(I)V
    .locals 0
    .param p1, "sensitiveSize"    # I

    .prologue
    .line 354
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->sensitiveSize:I

    .line 355
    return-void
.end method

.method public setStartScrollDelay(J)V
    .locals 1
    .param p1, "startScrollDelay"    # J

    .prologue
    .line 338
    iput-wide p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->startScrollDelay:J

    .line 339
    return-void
.end method

.method public startDragging(I)V
    .locals 2
    .param p1, "index"    # I

    .prologue
    const/4 v1, 0x1

    .line 319
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iput-boolean v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->dragging:Z

    .line 320
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->drag:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;

    iput p1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragSession;->index:I

    .line 322
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    if-eqz v0, :cond_0

    .line 323
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->dragStateChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;

    invoke-interface {v0, p1, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView$DragStateChangedListener;->onDragStateChanged(IZ)V

    .line 324
    :cond_0
    return-void
.end method
