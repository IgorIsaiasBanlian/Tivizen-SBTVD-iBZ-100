.class final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;
.super Ljava/lang/Object;
.source "MoviePlayerFragment.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MoviePlayerGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;


# direct methods
.method private constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 2317
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;)V
    .locals 0

    .prologue
    .line 2317
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1
    .param p1, "arg0"    # Landroid/view/MotionEvent;

    .prologue
    .line 2381
    const/4 v0, 0x0

    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 5
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    .prologue
    const/4 v4, 0x0

    .line 2320
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$2()Ljava/lang/String;

    move-result-object v0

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

    .line 2323
    return v4
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "arg0"    # Landroid/view/MotionEvent;

    .prologue
    .line 2391
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1
    .param p1, "arg0"    # Landroid/view/MotionEvent;
    .param p2, "arg1"    # Landroid/view/MotionEvent;
    .param p3, "arg2"    # F
    .param p4, "arg3"    # F

    .prologue
    .line 2386
    const/4 v0, 0x0

    return v0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0
    .param p1, "arg0"    # Landroid/view/MotionEvent;

    .prologue
    .line 2395
    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, "arg0"    # Landroid/view/MotionEvent;

    .prologue
    const/16 v4, 0x8

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 2401
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$63(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 2439
    :cond_0
    :goto_0
    return v2

    .line 2405
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2407
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$64(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-ne v0, v4, :cond_2

    .line 2409
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showOSD()V

    .line 2410
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V

    .line 2411
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$65(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    goto :goto_0

    .line 2413
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$66(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    .line 2415
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideOSD()V

    .line 2416
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V

    goto :goto_0

    .line 2421
    :cond_3
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$49(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v0

    if-nez v0, :cond_4

    .line 2423
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2427
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$49(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v0

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setFullscreenPlayer(Z)V

    goto :goto_0

    .line 2431
    :cond_4
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$64(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-ne v0, v4, :cond_5

    .line 2432
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showOSDForAWhile()V

    goto :goto_0

    .line 2434
    :cond_5
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelShowingOSD()V

    goto :goto_0
.end method
