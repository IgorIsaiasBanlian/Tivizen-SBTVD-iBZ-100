.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "TivizenService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    .line 85
    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 13
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .prologue
    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 101
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager$LayoutParams;

    .line 102
    .local v4, "videoViewContainerParams":Landroid/view/WindowManager$LayoutParams;
    iget v6, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 103
    .local v6, "width":I
    iget v3, v4, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 105
    .local v3, "height":I
    int-to-float v7, v6

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v8

    mul-float/2addr v7, v8

    float-to-double v8, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v6, v8

    .line 106
    int-to-float v7, v6

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)F

    move-result v8

    mul-float/2addr v7, v8

    float-to-int v3, v7

    .line 108
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    iget-object v7, v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v7}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 109
    .local v0, "display":Landroid/view/Display;
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 110
    .local v1, "displaySize":Landroid/graphics/Point;
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0xd

    if-lt v7, v8, :cond_3

    .line 111
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 117
    :goto_0
    iget v7, v1, Landroid/graphics/Point;->x:I

    if-lt v7, v6, :cond_0

    iget v7, v1, Landroid/graphics/Point;->y:I

    if-ge v7, v3, :cond_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    cmpg-float v7, v7, v8

    if-gez v7, :cond_2

    .line 121
    :cond_1
    iput v6, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 122
    iput v3, v4, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 126
    :cond_2
    :try_start_0
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 127
    .local v5, "videoViewParams":Landroid/widget/FrameLayout$LayoutParams;
    iget v7, v4, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v7, v5, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 128
    iget v7, v4, Landroid/view/WindowManager$LayoutParams;->height:I

    iput v7, v5, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 129
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)Landroid/widget/FrameLayout;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    iget-object v7, v7, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)Landroid/widget/FrameLayout;

    move-result-object v8

    invoke-interface {v7, v8, v4}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 138
    .end local v5    # "videoViewParams":Landroid/widget/FrameLayout$LayoutParams;
    :goto_1
    return v12

    .line 114
    :cond_3
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v7

    iput v7, v1, Landroid/graphics/Point;->x:I

    .line 115
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v7

    iput v7, v1, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 132
    :catch_0
    move-exception v2

    .line 135
    .local v2, "e":Ljava/lang/Exception;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$4()Ljava/lang/String;

    move-result-object v7

    const-string v8, "[%s] e=%s"

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Object;

    new-instance v10, Ljava/lang/Throwable;

    invoke-direct {v10}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v10}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v10

    aget-object v10, v10, v11

    invoke-virtual {v10}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v11

    aput-object v2, v9, v12

    invoke-static {v7, v8, v9}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 2
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .prologue
    .line 90
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;Z)V

    .line 91
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    move-result v0

    return v0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0
    .param p1, "detector"    # Landroid/view/ScaleGestureDetector;

    .prologue
    .line 96
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    .line 97
    return-void
.end method
