.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;
.super Landroid/widget/AdapterView;
.source "HorizontalListView.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/AdapterView",
        "<",
        "Landroid/widget/ListAdapter;",
        ">;"
    }
.end annotation


# instance fields
.field protected mAdapter:Landroid/widget/ListAdapter;

.field public mAlwaysOverrideTouch:Z

.field protected mCurrentX:I

.field private mDataChanged:Z

.field private mDataObserver:Landroid/database/DataSetObserver;

.field private mDisplayOffset:I

.field private mGesture:Landroid/view/GestureDetector;

.field private mLeftViewIndex:I

.field private mMaxX:I

.field protected mNextX:I

.field private mOnGesture:Landroid/view/GestureDetector$OnGestureListener;

.field private mOnItemClicked:Landroid/widget/AdapterView$OnItemClickListener;

.field private mOnItemLongClicked:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private mOnItemSelected:Landroid/widget/AdapterView$OnItemSelectedListener;

.field private mRemovedViewQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mRightViewIndex:I

.field protected mScroller:Landroid/widget/Scroller;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v1, 0x0

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/widget/AdapterView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 15
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAlwaysOverrideTouch:Z

    .line 17
    const/4 v0, -0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    .line 18
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    .line 21
    const v0, 0x7fffffff

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    .line 22
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    .line 25
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRemovedViewQueue:Ljava/util/Queue;

    .line 29
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataChanged:Z

    .line 62
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataObserver:Landroid/database/DataSetObserver;

    .line 278
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$2;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnGesture:Landroid/view/GestureDetector$OnGestureListener;

    .line 33
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->initView()V

    .line 34
    return-void
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;Z)V
    .locals 0

    .prologue
    .line 29
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataChanged:Z

    return-void
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V
    .locals 0

    .prologue
    .line 103
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->reset()V

    return-void
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)Landroid/widget/AdapterView$OnItemClickListener;
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnItemClicked:Landroid/widget/AdapterView$OnItemClickListener;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)I
    .locals 1

    .prologue
    .line 17
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    return v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)Landroid/widget/AdapterView$OnItemSelectedListener;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnItemSelected:Landroid/widget/AdapterView$OnItemSelectedListener;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)Landroid/widget/AdapterView$OnItemLongClickListener;
    .locals 1

    .prologue
    .line 28
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnItemLongClicked:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-object v0
.end method

.method private addAndMeasureChild(Landroid/view/View;I)V
    .locals 4
    .param p1, "child"    # Landroid/view/View;
    .param p2, "viewPos"    # I

    .prologue
    const/4 v1, -0x1

    const/high16 v3, -0x80000000

    .line 115
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 116
    .local v0, "params":Landroid/view/ViewGroup$LayoutParams;
    if-nez v0, :cond_0

    .line 117
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    .end local v0    # "params":Landroid/view/ViewGroup$LayoutParams;
    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 120
    .restart local v0    # "params":Landroid/view/ViewGroup$LayoutParams;
    :cond_0
    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->addViewInLayout(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)Z

    .line 121
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getWidth()I

    move-result v1

    invoke-static {v1, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getHeight()I

    move-result v2

    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/view/View;->measure(II)V

    .line 122
    return-void
.end method

.method private fillList(I)V
    .locals 3
    .param p1, "dx"    # I

    .prologue
    .line 174
    const/4 v1, 0x0

    .line 175
    .local v1, "edge":I
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 176
    .local v0, "child":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v1

    .line 179
    :cond_0
    invoke-direct {p0, v1, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->fillListRight(II)V

    .line 181
    const/4 v1, 0x0

    .line 182
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 183
    if-eqz v0, :cond_1

    .line 184
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 186
    :cond_1
    invoke-direct {p0, v1, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->fillListLeft(II)V

    .line 188
    return-void
.end method

.method private fillListLeft(II)V
    .locals 4
    .param p1, "leftEdge"    # I
    .param p2, "dx"    # I

    .prologue
    .line 210
    :goto_0
    add-int v1, p1, p2

    if-lez v1, :cond_0

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    if-gez v1, :cond_1

    .line 217
    :cond_0
    return-void

    .line 211
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRemovedViewQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-interface {v2, v3, v1, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 212
    .local v0, "child":Landroid/view/View;
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->addAndMeasureChild(Landroid/view/View;I)V

    .line 213
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    sub-int/2addr p1, v1

    .line 214
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    .line 215
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    goto :goto_0
.end method

.method private fillListRight(II)V
    .locals 4
    .param p1, "rightEdge"    # I
    .param p2, "dx"    # I

    .prologue
    .line 191
    :goto_0
    add-int v1, p1, p2

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v2}, Landroid/widget/ListAdapter;->getCount()I

    move-result v2

    if-lt v1, v2, :cond_1

    .line 207
    :cond_0
    return-void

    .line 193
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRemovedViewQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-interface {v2, v3, v1, p0}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 194
    .local v0, "child":Landroid/view/View;
    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->addAndMeasureChild(Landroid/view/View;I)V

    .line 195
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    add-int/2addr p1, v1

    .line 197
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    invoke-interface {v2}, Landroid/widget/ListAdapter;->getCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_2

    .line 198
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mCurrentX:I

    add-int/2addr v1, p1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    .line 201
    :cond_2
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    if-gez v1, :cond_3

    .line 202
    const/4 v1, 0x0

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    .line 204
    :cond_3
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    goto :goto_0
.end method

.method private declared-synchronized initView()V
    .locals 3

    .prologue
    .line 37
    monitor-enter p0

    const/4 v0, -0x1

    :try_start_0
    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    .line 38
    const/4 v0, 0x0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    .line 39
    const/4 v0, 0x0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    .line 40
    const/4 v0, 0x0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mCurrentX:I

    .line 41
    const/4 v0, 0x0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    .line 42
    const v0, 0x7fffffff

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    .line 43
    new-instance v0, Landroid/widget/Scroller;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    .line 44
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnGesture:Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mGesture:Landroid/view/GestureDetector;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    monitor-exit p0

    return-void

    .line 37
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private positionItems(I)V
    .locals 7
    .param p1, "dx"    # I

    .prologue
    .line 240
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildCount()I

    move-result v4

    if-lez v4, :cond_0

    .line 241
    iget v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    add-int/2addr v4, p1

    iput v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    .line 242
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    .line 243
    .local v3, "left":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildCount()I

    move-result v4

    if-lt v2, v4, :cond_1

    .line 250
    .end local v2    # "i":I
    .end local v3    # "left":I
    :cond_0
    return-void

    .line 244
    .restart local v2    # "i":I
    .restart local v3    # "left":I
    :cond_1
    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 245
    .local v0, "child":Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    .line 246
    .local v1, "childWidth":I
    const/4 v4, 0x0

    add-int v5, v3, v1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/view/View;->layout(IIII)V

    .line 247
    add-int/2addr v3, v1

    .line 243
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private removeNonVisibleItems(I)V
    .locals 4
    .param p1, "dx"    # I

    .prologue
    const/4 v3, 0x0

    .line 220
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 221
    .local v0, "child":Landroid/view/View;
    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v1, p1

    if-lez v1, :cond_2

    .line 230
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 231
    :goto_1
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 237
    :cond_1
    return-void

    .line 222
    :cond_2
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDisplayOffset:I

    .line 223
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRemovedViewQueue:Ljava/util/Queue;

    invoke-interface {v1, v0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 224
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->removeViewInLayout(Landroid/view/View;)V

    .line 225
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mLeftViewIndex:I

    .line 226
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    .line 232
    :cond_3
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRemovedViewQueue:Ljava/util/Queue;

    invoke-interface {v1, v0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 233
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->removeViewInLayout(Landroid/view/View;)V

    .line 234
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mRightViewIndex:I

    .line 235
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_1
.end method

.method private declared-synchronized reset()V
    .locals 1

    .prologue
    .line 104
    monitor-enter p0

    :try_start_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->initView()V

    .line 105
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->removeAllViewsInLayout()V

    .line 106
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    monitor-exit p0

    return-void

    .line 104
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "ev"    # Landroid/view/MotionEvent;

    .prologue
    .line 259
    invoke-super {p0, p1}, Landroid/widget/AdapterView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 260
    .local v0, "handled":Z
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mGesture:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 261
    return v0
.end method

.method public bridge synthetic getAdapter()Landroid/widget/Adapter;
    .locals 1

    .prologue
    .line 1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    return-object v0
.end method

.method public getAdapter()Landroid/widget/ListAdapter;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    return-object v0
.end method

.method public getSelectedView()Landroid/view/View;
    .locals 1

    .prologue
    .line 90
    const/4 v0, 0x0

    return-object v0
.end method

.method protected onDown(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 274
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 275
    return v1
.end method

.method protected onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 9
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .prologue
    .line 265
    monitor-enter p0

    .line 266
    :try_start_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    const/4 v2, 0x0

    neg-float v3, p3

    float-to-int v3, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 265
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 268
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->requestLayout()V

    .line 270
    const/4 v0, 0x1

    return v0

    .line 265
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method protected declared-synchronized onLayout(ZIIII)V
    .locals 5
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .prologue
    .line 126
    monitor-enter p0

    :try_start_0
    invoke-super/range {p0 .. p5}, Landroid/widget/AdapterView;->onLayout(ZIIII)V

    .line 128
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    .line 171
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 132
    :cond_1
    :try_start_1
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataChanged:Z

    if-eqz v3, :cond_2

    .line 133
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mCurrentX:I

    .line 134
    .local v1, "oldCurrentX":I
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->initView()V

    .line 135
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->removeAllViewsInLayout()V

    .line 136
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    .line 137
    const/4 v3, 0x0

    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataChanged:Z

    .line 140
    .end local v1    # "oldCurrentX":I
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 141
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->getCurrX()I

    move-result v2

    .line 142
    .local v2, "scrollx":I
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    .line 145
    .end local v2    # "scrollx":I
    :cond_3
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    if-gtz v3, :cond_4

    .line 146
    const/4 v3, 0x0

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    .line 147
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 149
    :cond_4
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    iget v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    if-lt v3, v4, :cond_5

    .line 150
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mMaxX:I

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    .line 151
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 154
    :cond_5
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mCurrentX:I

    iget v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    sub-int v0, v3, v4

    .line 156
    .local v0, "dx":I
    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->removeNonVisibleItems(I)V

    .line 157
    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->fillList(I)V

    .line 158
    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->positionItems(I)V

    .line 160
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mCurrentX:I

    .line 162
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v3}, Landroid/widget/Scroller;->isFinished()Z

    move-result v3

    if-nez v3, :cond_0

    .line 163
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$3;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 126
    .end local v0    # "dx":I
    :catchall_0
    move-exception v3

    monitor-exit p0

    throw v3
.end method

.method public declared-synchronized scrollTo(I)V
    .locals 5
    .param p1, "x"    # I

    .prologue
    .line 253
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mScroller:Landroid/widget/Scroller;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    const/4 v2, 0x0

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mNextX:I

    sub-int v3, p1, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Scroller;->startScroll(IIII)V

    .line 254
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    monitor-exit p0

    return-void

    .line 253
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Landroid/widget/ListAdapter;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
    .locals 2
    .param p1, "adapter"    # Landroid/widget/ListAdapter;

    .prologue
    .line 95
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    if-eqz v0, :cond_0

    .line 96
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 98
    :cond_0
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mAdapter:Landroid/widget/ListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mDataObserver:Landroid/database/DataSetObserver;

    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 100
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->reset()V

    .line 101
    return-void
.end method

.method public setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
    .locals 0

    .prologue
    .line 54
    .local p1, "listener":Landroid/widget/AdapterView$OnItemClickListener;, "Landroid/widget/AdapterView$OnItemClickListener;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnItemClicked:Landroid/widget/AdapterView$OnItemClickListener;

    .line 55
    return-void
.end method

.method public setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V
    .locals 0

    .prologue
    .line 59
    .local p1, "listener":Landroid/widget/AdapterView$OnItemLongClickListener;, "Landroid/widget/AdapterView$OnItemLongClickListener;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnItemLongClicked:Landroid/widget/AdapterView$OnItemLongClickListener;

    .line 60
    return-void
.end method

.method public setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    .locals 0

    .prologue
    .line 49
    .local p1, "listener":Landroid/widget/AdapterView$OnItemSelectedListener;, "Landroid/widget/AdapterView$OnItemSelectedListener;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->mOnItemSelected:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 50
    return-void
.end method

.method public setSelection(I)V
    .locals 0
    .param p1, "position"    # I

    .prologue
    .line 112
    return-void
.end method
