.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$2;
.super Ljava/lang/Object;
.source "IplateFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->initLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    .line 217
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 220
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->handleRecordingButton()V

    .line 221
    return-void
.end method
