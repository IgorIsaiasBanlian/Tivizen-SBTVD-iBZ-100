.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40$1;
.super Ljava/lang/Object;
.source "MoviePlayerFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40$1;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;

    .line 2660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 2664
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40$1;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$79(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Ljava/util/TimerTask;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2668
    :goto_0
    return-void

    .line 2667
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40$1;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerScreenUIUpdater()V

    goto :goto_0
.end method
