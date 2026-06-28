.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;
.super Ljava/lang/Object;
.source "IplateFragment.java"

# interfaces
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleOnProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 173
    return-void
.end method

.method public handleOnStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 167
    return-void
.end method

.method public handleOnStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 162
    return-void
.end method

.method public handlePausePlayButton()V
    .locals 0

    .prologue
    .line 157
    return-void
.end method

.method public handleRecordingButton()V
    .locals 0

    .prologue
    .line 148
    return-void
.end method

.method public handleStartPlayButton()V
    .locals 0

    .prologue
    .line 152
    return-void
.end method

.method public setEnableRecordButton(Z)V
    .locals 1
    .param p1, "enable"    # Z

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 99
    return-void
.end method

.method public setEndTime(Ljava/lang/CharSequence;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    return-void
.end method

.method public setFilePlayMax(I)V
    .locals 1
    .param p1, "max"    # I

    .prologue
    .line 53
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 54
    return-void
.end method

.method public setFilePlayProgress(I)V
    .locals 1
    .param p1, "progress"    # I

    .prologue
    .line 48
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 49
    return-void
.end method

.method public setIplateAirMax(I)V
    .locals 1
    .param p1, "max"    # I

    .prologue
    .line 138
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 139
    return-void
.end method

.method public setIplateAirProgress(I)V
    .locals 1
    .param p1, "progress"    # I

    .prologue
    .line 143
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 144
    return-void
.end method

.method public setIplateChannelName(Ljava/lang/CharSequence;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 123
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    return-void
.end method

.method public setIplateProgramName(Ljava/lang/CharSequence;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 128
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    return-void
.end method

.method public setIplateSynopsis(Ljava/lang/CharSequence;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 133
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    return-void
.end method

.method public setRecordingStart()V
    .locals 3

    .prologue
    .line 63
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "icon_stop_selector"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 64
    return-void
.end method

.method public setRecordingStop()V
    .locals 3

    .prologue
    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "icon_rec_selector"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 59
    return-void
.end method

.method public setStartTime(Ljava/lang/CharSequence;)V
    .locals 1
    .param p1, "text"    # Ljava/lang/CharSequence;

    .prologue
    .line 113
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    return-void
.end method

.method public setVisibilityPauseButton(I)V
    .locals 1
    .param p1, "visibility"    # I

    .prologue
    .line 108
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 109
    return-void
.end method

.method public setVisibilityPlayButton(I)V
    .locals 1
    .param p1, "visibility"    # I

    .prologue
    .line 103
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 104
    return-void
.end method

.method public showAirModeControllers()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 81
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 83
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 84
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 85
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 86
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 87
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 88
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 90
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 92
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "00:00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 93
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "00:00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    return-void
.end method

.method public showFileModeControllers()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 68
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 69
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 71
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 72
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 73
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 74
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 75
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/IplateFragment;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 76
    return-void
.end method
