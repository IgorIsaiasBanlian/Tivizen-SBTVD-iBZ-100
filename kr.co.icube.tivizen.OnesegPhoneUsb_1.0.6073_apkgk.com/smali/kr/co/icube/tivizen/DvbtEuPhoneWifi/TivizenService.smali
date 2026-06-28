.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;
.super Landroid/app/Service;
.source "TivizenService.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/GestureDetector$OnDoubleTapListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;
    }
.end annotation


# static fields
.field private static final ONGOING_NOTIFICATION_ID:I = 0x4d2

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private audioOnlyView:Landroid/widget/ImageView;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private prevX:F

.field private prevY:F

.field private scaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field private final tivizenServiceBinder:Landroid/os/IBinder;

.field private touchWrapper:Landroid/widget/FrameLayout;

.field private videoView:Landroid/widget/FrameLayout;

.field private videoViewContainer:Landroid/widget/FrameLayout;

.field private videoViewRatio:F

.field private wasDown:Z

.field windowManager:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 32
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    .line 33
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 29
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 43
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->tivizenServiceBinder:Landroid/os/IBinder;

    .line 51
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->wasDown:Z

    .line 29
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;Z)V
    .locals 0

    .prologue
    .line 51
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->wasDown:Z

    return-void
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 44
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)F
    .locals 1

    .prologue
    .line 50
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewRatio:F

    return v0
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 47
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$4()Ljava/lang/String;
    .locals 1

    .prologue
    .line 32
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public getVideoViewContainer()Landroid/view/ViewGroup;
    .locals 1

    .prologue
    .line 222
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public moveVideoViewToHomeScreen(Landroid/view/View;I)V
    .locals 11
    .param p1, "view"    # Landroid/view/View;
    .param p2, "targetWidth"    # I

    .prologue
    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 230
    move-object v3, p1

    check-cast v3, Landroid/widget/FrameLayout;

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoView:Landroid/widget/FrameLayout;

    .line 231
    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    .line 232
    const/16 v3, 0x7d3

    .line 233
    const/16 v4, 0xa8

    .line 234
    const/4 v5, -0x3

    .line 231
    invoke-direct {v2, v3, v4, v5}, Landroid/view/WindowManager$LayoutParams;-><init>(III)V

    .line 235
    .local v2, "params":Landroid/view/WindowManager$LayoutParams;
    const/16 v3, 0x11

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 237
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    if-nez v3, :cond_3

    .line 240
    :cond_0
    const/high16 v3, 0x3f100000    # 0.5625f

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewRatio:F

    .line 245
    :goto_0
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v4, "[%s] videoViewRatio=%f,width=%d,height=%d,targetWidth=%d"

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    aget-object v6, v6, v8

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v8

    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewRatio:F

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v5, v9

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v10

    const/4 v6, 0x3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 247
    if-gtz p2, :cond_1

    .line 248
    const/high16 v3, 0x43700000    # 240.0f

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    invoke-static {v9, v3, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v3

    float-to-int p2, v3

    .line 250
    :cond_1
    iput p2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 251
    int-to-float v3, p2

    iget v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewRatio:F

    mul-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 253
    :try_start_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    invoke-interface {v3, v4, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 256
    .local v0, "currentViewGroup":Landroid/view/ViewGroup;
    if-eqz v0, :cond_2

    .line 257
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 259
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 266
    .end local v0    # "currentViewGroup":Landroid/view/ViewGroup;
    :goto_1
    return-void

    .line 243
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float/2addr v3, v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewRatio:F

    goto/16 :goto_0

    .line 261
    :catch_0
    move-exception v1

    .line 264
    .local v1, "e":Ljava/lang/Exception;
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v4, "[%s] e=%s"

    new-array v5, v10, [Ljava/lang/Object;

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    aget-object v6, v6, v8

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v8

    aput-object v1, v5, v9

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public moveVideoViewToViewGroup(Landroid/view/View;Landroid/view/ViewGroup;I)V
    .locals 3
    .param p1, "view"    # Landroid/view/View;
    .param p2, "viewGroup"    # Landroid/view/ViewGroup;
    .param p3, "position"    # I

    .prologue
    .line 269
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 270
    .local v0, "currentViewGroup":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 271
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 273
    :cond_0
    invoke-virtual {p2, p1, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 275
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 276
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 5
    .param p1, "arg0"    # Landroid/content/Intent;

    .prologue
    const/4 v4, 0x0

    .line 208
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 209
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->tivizenServiceBinder:Landroid/os/IBinder;

    return-object v0
.end method

.method public onCreate()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, -0x1

    .line 58
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v3, "[%s]"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v7

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 61
    const-string v2, "window"

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    .line 62
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    .line 64
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    const/high16 v3, -0x1000000

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 66
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->audioOnlyView:Landroid/widget/ImageView;

    .line 67
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->audioOnlyView:Landroid/widget/ImageView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 68
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->audioOnlyView:Landroid/widget/ImageView;

    const-string v3, "video_radio"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 69
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 72
    .local v0, "audioOnlyViewParams":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->audioOnlyView:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->touchWrapper:Landroid/widget/FrameLayout;

    .line 75
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->touchWrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v2, p0}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 76
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 79
    .local v1, "touchWrapperParams":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->touchWrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    new-instance v2, Landroid/view/GestureDetector;

    invoke-direct {v2, p0, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->gestureDetector:Landroid/view/GestureDetector;

    .line 82
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v2, p0}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    .line 83
    new-instance v2, Landroid/view/ScaleGestureDetector;

    .line 85
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;

    invoke-direct {v3, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V

    invoke-direct {v2, p0, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    .line 83
    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 143
    return-void
.end method

.method public onDestroy()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 215
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    new-array v2, v5, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 217
    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->stopForeground(Z)V

    .line 218
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 7
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 319
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    new-array v3, v6, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 321
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 322
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v1, 0x34000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 323
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->startActivity(Landroid/content/Intent;)V

    .line 325
    return v6
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "arg0"    # Landroid/view/MotionEvent;

    .prologue
    .line 331
    const/4 v0, 0x0

    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v1, 0x1

    .line 280
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->wasDown:Z

    .line 281
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->prevX:F

    .line 282
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->prevY:F

    .line 284
    return v1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1
    .param p1, "arg0"    # Landroid/view/MotionEvent;
    .param p2, "arg1"    # Landroid/view/MotionEvent;
    .param p3, "arg2"    # F
    .param p4, "arg3"    # F

    .prologue
    .line 291
    const/4 v0, 0x0

    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 298
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "distanceX"    # F
    .param p4, "distanceY"    # F

    .prologue
    .line 303
    const/4 v0, 0x0

    return v0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 310
    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "arg0"    # Landroid/view/MotionEvent;

    .prologue
    .line 337
    const/4 v0, 0x0

    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "e"    # Landroid/view/MotionEvent;

    .prologue
    .line 314
    const/4 v0, 0x0

    return v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 11
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "flags"    # I
    .param p3, "startId"    # I

    .prologue
    const/4 v10, 0x0

    .line 147
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v6, "[%s]"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    new-instance v8, Ljava/lang/Throwable;

    invoke-direct {v8}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v8}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v8

    aget-object v8, v8, v10

    invoke-virtual {v8}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v10

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 150
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v5

    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v5, v6, :cond_0

    .line 151
    const-string v0, "launcher_icon_wifi"

    .line 164
    .local v0, "appIconName":Ljava/lang/String;
    const-string v0, "launcher_icon_brazil_wifi"

    .line 184
    :goto_0
    const-string v1, "app_name"

    .line 190
    .local v1, "app_name":Ljava/lang/String;
    new-instance v2, Landroid/app/Notification;

    .line 191
    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v5

    .line 192
    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v6

    .line 193
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 190
    invoke-direct {v2, v5, v6, v8, v9}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    .line 195
    .local v2, "notification":Landroid/app/Notification;
    new-instance v3, Landroid/content/Intent;

    const-class v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-direct {v3, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 196
    .local v3, "notificationIntent":Landroid/content/Intent;
    const/high16 v5, 0x34000000

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 197
    invoke-static {p0, v10, v3, v10}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 198
    .local v4, "pendingIntent":Landroid/app/PendingIntent;
    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    .line 199
    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->getText(I)Ljava/lang/CharSequence;

    move-result-object v6

    .line 198
    invoke-virtual {v2, p0, v5, v6, v4}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 200
    const/16 v5, 0x4d2

    invoke-virtual {p0, v5, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->startForeground(ILandroid/app/Notification;)V

    .line 202
    const/4 v5, 0x2

    return v5

    .line 168
    .end local v0    # "appIconName":Ljava/lang/String;
    .end local v1    # "app_name":Ljava/lang/String;
    .end local v2    # "notification":Landroid/app/Notification;
    .end local v3    # "notificationIntent":Landroid/content/Intent;
    .end local v4    # "pendingIntent":Landroid/app/PendingIntent;
    :cond_0
    const-string v0, "launcher_icon_usb"

    .line 181
    .restart local v0    # "appIconName":Ljava/lang/String;
    const-string v0, "launcher_icon_brazil_usb"

    goto :goto_0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 13
    .param p1, "v"    # Landroid/view/View;
    .param p2, "event"    # Landroid/view/MotionEvent;

    .prologue
    const/4 v12, 0x2

    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 342
    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v7, "[%s] event=%s"

    new-array v8, v12, [Ljava/lang/Object;

    new-instance v9, Ljava/lang/Throwable;

    invoke-direct {v9}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v9}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    aget-object v9, v9, v10

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v10

    aput-object p2, v8, v11

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 344
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v6, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 345
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v6, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 347
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    packed-switch v6, :pswitch_data_0

    .line 397
    :cond_0
    :goto_0
    return v11

    .line 350
    :pswitch_0
    iput-boolean v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->wasDown:Z

    goto :goto_0

    .line 356
    :pswitch_1
    :try_start_0
    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->wasDown:Z

    if-eqz v6, :cond_0

    .line 359
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    iget v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->prevX:F

    sub-float v0, v6, v7

    .line 360
    .local v0, "diffX":F
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    iget v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->prevY:F

    sub-float v1, v6, v7

    .line 362
    .local v1, "diffY":F
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    .line 363
    .local v2, "display":Landroid/view/Display;
    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3}, Landroid/graphics/Point;-><init>()V

    .line 364
    .local v3, "displaySize":Landroid/graphics/Point;
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0xd

    if-lt v6, v7, :cond_1

    .line 365
    invoke-virtual {v2, v3}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 374
    :goto_1
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/WindowManager$LayoutParams;

    .line 375
    .local v5, "params":Landroid/view/WindowManager$LayoutParams;
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    int-to-float v6, v6

    add-float/2addr v6, v0

    float-to-int v6, v6

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 377
    iget v6, v3, Landroid/graphics/Point;->x:I

    iget v7, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v6, v7

    int-to-double v6, v6

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    iget v7, v3, Landroid/graphics/Point;->x:I

    iget v8, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    sub-int/2addr v7, v8

    neg-int v7, v7

    div-int/lit8 v7, v7, 0x2

    iget v8, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 378
    iget v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    int-to-float v6, v6

    add-float/2addr v6, v1

    float-to-int v6, v6

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 379
    iget v6, v3, Landroid/graphics/Point;->y:I

    iget v7, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    iget v7, v3, Landroid/graphics/Point;->y:I

    iget v8, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v7, v8

    neg-int v7, v7

    div-int/lit8 v7, v7, 0x2

    iget v8, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 382
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->windowManager:Landroid/view/WindowManager;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->videoViewContainer:Landroid/widget/FrameLayout;

    invoke-interface {v6, v7, v5}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v6

    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->prevX:F

    .line 385
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v6

    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->prevY:F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 388
    .end local v0    # "diffX":F
    .end local v1    # "diffY":F
    .end local v2    # "display":Landroid/view/Display;
    .end local v3    # "displaySize":Landroid/graphics/Point;
    .end local v5    # "params":Landroid/view/WindowManager$LayoutParams;
    :catch_0
    move-exception v4

    .line 391
    .local v4, "e":Ljava/lang/Exception;
    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->TAG:Ljava/lang/String;

    const-string v7, "[%s] e=%s"

    new-array v8, v12, [Ljava/lang/Object;

    new-instance v9, Ljava/lang/Throwable;

    invoke-direct {v9}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v9}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    aget-object v9, v9, v10

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v10

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v11

    invoke-static {v6, v7, v8}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 368
    .end local v4    # "e":Ljava/lang/Exception;
    .restart local v0    # "diffX":F
    .restart local v1    # "diffY":F
    .restart local v2    # "display":Landroid/view/Display;
    .restart local v3    # "displaySize":Landroid/graphics/Point;
    :cond_1
    :try_start_1
    invoke-virtual {v2}, Landroid/view/Display;->getWidth()I

    move-result v6

    iput v6, v3, Landroid/graphics/Point;->x:I

    .line 369
    invoke-virtual {v2}, Landroid/view/Display;->getHeight()I

    move-result v6

    iput v6, v3, Landroid/graphics/Point;->y:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    .line 347
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setAudioOnlyViewVisibility(I)V
    .locals 1
    .param p1, "visibility"    # I

    .prologue
    .line 226
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->audioOnlyView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 227
    return-void
.end method
