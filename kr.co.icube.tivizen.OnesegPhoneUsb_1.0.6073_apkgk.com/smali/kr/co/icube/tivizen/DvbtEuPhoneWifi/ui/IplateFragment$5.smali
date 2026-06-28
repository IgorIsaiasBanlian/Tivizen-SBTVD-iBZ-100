.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;
.super Ljava/lang/Object;
.source "IplateFragment.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    .line 238
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 251
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->handleOnProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 252
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 246
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->handleOnStartTrackingTouch(Landroid/widget/SeekBar;)V

    .line 247
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 241
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->handleOnStopTrackingTouch(Landroid/widget/SeekBar;)V

    .line 242
    return-void
.end method
