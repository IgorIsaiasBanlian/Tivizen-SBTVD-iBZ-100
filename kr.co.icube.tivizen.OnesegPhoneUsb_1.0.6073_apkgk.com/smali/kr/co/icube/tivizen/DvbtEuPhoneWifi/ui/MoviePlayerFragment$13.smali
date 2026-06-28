.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$13;
.super Ljava/lang/Object;
.source "MoviePlayerFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->registerUIActionHandler()V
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$13;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    .line 573
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 576
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$13;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 577
    .local v0, "am":Landroid/media/AudioManager;
    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    .line 578
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$13;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$65(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    .line 579
    return-void
.end method
