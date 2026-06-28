.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;
.super Ljava/lang/Object;
.source "MoviePlayerFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showTooShortFileDurationDlg(ZLjava/lang/Float;Ljava/lang/Integer;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

.field private final synthetic val$fromChannelEdit:Z

.field private final synthetic val$fromSelectCountry:Z

.field private final synthetic val$isStopMedia:Z

.field private final synthetic val$position:Ljava/lang/Integer;

.field private final synthetic val$velocityX:Ljava/lang/Float;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;ZLjava/lang/Integer;Ljava/lang/Float;ZZ)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iput-boolean p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$isStopMedia:Z

    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$position:Ljava/lang/Integer;

    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$velocityX:Ljava/lang/Float;

    iput-boolean p5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$fromChannelEdit:Z

    iput-boolean p6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$fromSelectCountry:Z

    .line 1023
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1027
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$76(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 1028
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$isStopMedia:Z

    if-eqz v0, :cond_0

    .line 1029
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$position:Ljava/lang/Integer;

    if-nez v0, :cond_2

    .line 1030
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$velocityX:Ljava/lang/Float;

    if-nez v0, :cond_1

    .line 1031
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$fromChannelEdit:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$fromSelectCountry:Z

    if-nez v0, :cond_0

    .line 1032
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$2()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Call engineStop(). ...3..."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1033
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineStop(Z)Z

    .line 1046
    :cond_0
    :goto_0
    return-void

    .line 1036
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$velocityX:Ljava/lang/Float;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$78(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Ljava/lang/Float;)V

    goto :goto_0

    .line 1039
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 1040
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$position:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startFilePlay(I)V

    goto :goto_0

    .line 1042
    :cond_3
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;->val$position:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startPlay(I)Z

    goto :goto_0
.end method
