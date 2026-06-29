.class public Lcom/elgato/eyetv/ui/bt;
.super Lcom/elgato/eyetv/ui/bg;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Lcom/elgato/eyetv/ui/ay;


# instance fields
.field protected final d:Lcom/elgato/eyetv/ui/SeekBar;

.field protected final e:Lcom/elgato/eyetv/ui/LongPressButton;

.field protected final f:Lcom/elgato/eyetv/ui/LongPressButton;

.field protected final g:Landroid/widget/ToggleButton;

.field protected final h:Landroid/widget/ToggleButton;

.field protected i:Z

.field private j:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V
    .locals 2

    sget v0, Lcom/elgato/eyetv/m;->mediacontrol:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3}, Lcom/elgato/eyetv/ui/bg;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/bt;->i:Z

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bt;->j:Landroid/os/Handler;

    sget v0, Lcom/elgato/eyetv/m;->progress_media:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bt;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/SeekBar;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    sget v0, Lcom/elgato/eyetv/m;->record:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bt;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bt;->h:Landroid/widget/ToggleButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->h:Landroid/widget/ToggleButton;

    invoke-virtual {v0, p0}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget v0, Lcom/elgato/eyetv/m;->rewind:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bt;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/LongPressButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bt;->e:Lcom/elgato/eyetv/ui/LongPressButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->e:Lcom/elgato/eyetv/ui/LongPressButton;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/LongPressButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->e:Lcom/elgato/eyetv/ui/LongPressButton;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/LongPressButton;->setLongClickHandler(Lcom/elgato/eyetv/ui/ay;)V

    sget v0, Lcom/elgato/eyetv/m;->forward:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bt;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/LongPressButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bt;->f:Lcom/elgato/eyetv/ui/LongPressButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->f:Lcom/elgato/eyetv/ui/LongPressButton;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/LongPressButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->f:Lcom/elgato/eyetv/ui/LongPressButton;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/LongPressButton;->setLongClickHandler(Lcom/elgato/eyetv/ui/ay;)V

    sget v0, Lcom/elgato/eyetv/m;->play_and_pause:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bt;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bt;->g:Landroid/widget/ToggleButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->g:Landroid/widget/ToggleButton;

    invoke-virtual {v0, p0}, Landroid/widget/ToggleButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->g:Landroid/widget/ToggleButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setChecked(Z)V

    sget-boolean v0, Lcom/elgato/eyetv/a;->a:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bt;->b()V

    :cond_0
    sget-boolean v0, Lcom/elgato/eyetv/a;->e:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->h:Landroid/widget/ToggleButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ToggleButton;->setVisibility(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->forward:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->rewind:I

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->p()Z

    move-result v0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/bt;->i:Z

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->c:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v3, Lcom/elgato/eyetv/m;->forward:I

    if-ne v0, v3, :cond_2

    const/4 v0, 0x1

    :goto_0
    mul-int/lit8 v0, v0, 0x2

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    :cond_1
    return-void

    :cond_2
    const/4 v0, -0x1

    goto :goto_0
.end method

.method protected a(Lcom/elgato/eyetv/a/d;)V
    .locals 3

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/SeekBar;->isPressed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    iget-wide v1, p1, Lcom/elgato/eyetv/a/d;->a:J

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/SeekBar;->setMinimum(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    iget-wide v1, p1, Lcom/elgato/eyetv/a/d;->b:J

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/SeekBar;->setMaximum(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    iget-wide v1, p1, Lcom/elgato/eyetv/a/d;->c:J

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/SeekBar;->setPosition(J)V

    goto :goto_0
.end method

.method public b(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->forward:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->rewind:I

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/b;->a:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    iget-boolean v1, p0, Lcom/elgato/eyetv/ui/bt;->i:Z

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Z)V

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void
.end method

.method protected c(Landroid/view/View;)V
    .locals 2

    const-string v0, "PlayViewPlayerControl"

    const-string v1, "onStartRecord"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->n()Lcom/elgato/eyetv/a/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bt;->a(Lcom/elgato/eyetv/a/d;)V

    return-void
.end method

.method protected d(Landroid/view/View;)V
    .locals 2

    const-string v0, "PlayViewPlayerControl"

    const-string v1, "onStopRecord"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e()V
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bt;->f()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->j:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/ui/bu;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bu;-><init>(Lcom/elgato/eyetv/ui/bt;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public f()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->j:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->record:I

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->h:Landroid/widget/ToggleButton;

    invoke-virtual {v0}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/bt;->c(Landroid/view/View;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/bt;->d(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->rewind:I

    if-eq v0, v1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->forward:I

    if-ne v0, v1, :cond_5

    :cond_3
    iget-object v2, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->d:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->rewind:I

    if-ne v0, v1, :cond_4

    const-wide/16 v0, -0x1e

    :goto_1
    invoke-virtual {v2, v3, v0, v1}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/b;->a:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v1

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    goto :goto_0

    :cond_4
    const-wide/16 v0, 0x1e

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->play_and_pause:I

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->g:Landroid/widget/ToggleButton;

    invoke-virtual {v0}, Landroid/widget/ToggleButton;->isChecked()Z

    move-result v0

    if-nez v0, :cond_6

    const/4 v0, 0x1

    :goto_2
    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/a/a;->a(Z)V

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    goto :goto_2
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/b;->b:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/SeekBar;->getPosition()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->p()Z

    move-result v0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/bt;->i:Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/b;->b:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/SeekBar;->getPosition()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 6

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/b;->a:Lcom/elgato/eyetv/portablelib/swig/b;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/b;->a()I

    move-result v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bt;->d:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/SeekBar;->getPosition()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Lcom/elgato/eyetv/a/a;->a(IJ)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->c:Lcom/elgato/eyetv/a/a;

    iget-boolean v1, p0, Lcom/elgato/eyetv/ui/bt;->i:Z

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bt;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void
.end method
