.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;
.super Ljava/lang/Object;
.source "MoviePlayerFragment.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;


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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleOnProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 340
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0, p1, p2, p3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/widget/SeekBar;IZ)V

    .line 341
    return-void
.end method

.method public handleOnStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 335
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/widget/SeekBar;)V

    .line 336
    return-void
.end method

.method public handleOnStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 331
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/widget/SeekBar;)V

    .line 332
    return-void
.end method

.method public handlePausePlayButton()V
    .locals 1

    .prologue
    .line 327
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    .line 328
    return-void
.end method

.method public handleRecordingButton()V
    .locals 1

    .prologue
    .line 319
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    .line 320
    return-void
.end method

.method public handleStartPlayButton()V
    .locals 1

    .prologue
    .line 323
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    .line 324
    return-void
.end method

.method public setEnableRecordButton(Z)V
    .locals 0
    .param p1, "enable"    # Z

    .prologue
    .line 289
    return-void
.end method

.method public setEndTime(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 301
    return-void
.end method

.method public setFilePlayMax(I)V
    .locals 0
    .param p1, "max"    # I

    .prologue
    .line 274
    return-void
.end method

.method public setFilePlayProgress(I)V
    .locals 0
    .param p1, "progress"    # I

    .prologue
    .line 271
    return-void
.end method

.method public setIplateAirMax(I)V
    .locals 0
    .param p1, "max"    # I

    .prologue
    .line 313
    return-void
.end method

.method public setIplateAirProgress(I)V
    .locals 0
    .param p1, "progress"    # I

    .prologue
    .line 316
    return-void
.end method

.method public setIplateChannelName(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 304
    return-void
.end method

.method public setIplateProgramName(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 307
    return-void
.end method

.method public setIplateSynopsis(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 310
    return-void
.end method

.method public setRecordingStart()V
    .locals 0

    .prologue
    .line 280
    return-void
.end method

.method public setRecordingStop()V
    .locals 0

    .prologue
    .line 277
    return-void
.end method

.method public setStartTime(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 298
    return-void
.end method

.method public setVisibilityPauseButton(I)V
    .locals 0
    .param p1, "visibility"    # I

    .prologue
    .line 295
    return-void
.end method

.method public setVisibilityPlayButton(I)V
    .locals 0
    .param p1, "visibility"    # I

    .prologue
    .line 292
    return-void
.end method

.method public showAirModeControllers()V
    .locals 0

    .prologue
    .line 286
    return-void
.end method

.method public showFileModeControllers()V
    .locals 0

    .prologue
    .line 283
    return-void
.end method
