.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;
.super Ljava/lang/Object;
.source "FileProgramDescriptionFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "view"    # Landroid/view/View;

    .prologue
    const/4 v1, 0x1

    .line 100
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsEpgBack(Z)V

    .line 101
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    .line 102
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/FileProgramDescriptionFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 103
    return-void
.end method
