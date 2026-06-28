.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;
.super Ljava/lang/Object;
.source "MoviePlayerFragment.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 241
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 242
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->getVideoViewContainer()Landroid/view/ViewGroup;

    move-result-object v1

    .line 243
    .local v1, "multiWindowVideoViewContainer":Landroid/view/ViewGroup;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/FrameLayout;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 244
    .local v0, "currentViewGroup":Landroid/view/ViewGroup;
    if-ne v0, v1, :cond_1

    .line 245
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$2()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[%s]"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 248
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSize(II)V

    .line 249
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getAudioOnlyViewVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 250
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v2

    invoke-virtual {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->setAudioOnlyViewVisibility(I)V

    .line 264
    .end local v0    # "currentViewGroup":Landroid/view/ViewGroup;
    .end local v1    # "multiWindowVideoViewContainer":Landroid/view/ViewGroup;
    :goto_0
    return-void

    .line 253
    .restart local v0    # "currentViewGroup":Landroid/view/ViewGroup;
    .restart local v1    # "multiWindowVideoViewContainer":Landroid/view/ViewGroup;
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->setAudioOnlyViewVisibility(I)V

    goto :goto_0

    .line 257
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    move-result-object v3

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getWidth()I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    move-result-object v4

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSize(II)V

    goto :goto_0

    .line 261
    .end local v0    # "currentViewGroup":Landroid/view/ViewGroup;
    .end local v1    # "multiWindowVideoViewContainer":Landroid/view/ViewGroup;
    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    move-result-object v3

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getWidth()I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    move-result-object v4

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSize(II)V

    goto :goto_0
.end method
