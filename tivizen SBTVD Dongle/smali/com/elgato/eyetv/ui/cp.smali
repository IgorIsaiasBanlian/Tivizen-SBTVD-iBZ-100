.class public Lcom/elgato/eyetv/ui/cp;
.super Lcom/elgato/eyetv/ui/ag;


# instance fields
.field protected final N:Lcom/elgato/eyetv/r;

.field private S:Landroid/widget/ImageView;

.field private T:Landroid/widget/TextView;

.field private U:Landroid/widget/TextView;

.field private V:Landroid/widget/TextView;

.field private W:Landroid/widget/Button;

.field private X:Landroid/widget/Button;

.field private Y:Landroid/widget/TextView;

.field private Z:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/n;->frag_preview:I

    sget v1, Lcom/elgato/eyetv/m;->fragment_of_popup:I

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/ag;-><init>(II)V

    invoke-static {}, Lcom/elgato/eyetv/e;->m()Lcom/elgato/eyetv/r;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    return-void
.end method


# virtual methods
.method protected J()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cp;->B()V

    return-void
.end method

.method protected K()V
    .locals 0

    return-void
.end method

.method a(DLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x0

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->T:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/o;->duration_template:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/cp;->b(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    if-eqz p4, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->U:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    double-to-int v0, p1

    div-int/lit8 v0, v0, 0x3c

    div-int/lit8 v1, v0, 0x3c

    rem-int/lit8 v0, v0, 0x3c

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cp;->T:Landroid/widget/TextView;

    sget v3, Lcom/elgato/eyetv/o;->time_format:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/cp;->b(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v6

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method protected b(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, -0x5

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/cp;->a(II)V

    return-void
.end method

.method public c(Landroid/view/View;)V
    .locals 2

    const-string v0, "RecordingInfoFragment"

    const-string v1, "onRemovePressed"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d(Landroid/view/View;)V
    .locals 2

    const-string v0, "RecordingInfoFragment"

    const-string v1, "onPlayPressed"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public w()V
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->a(Ljava/lang/String;)V

    sget v0, Lcom/elgato/eyetv/o;->caption_recordings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->f(I)V

    sget v0, Lcom/elgato/eyetv/o;->dummy:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->h(I)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/cp;->f(Z)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/cp;->g(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->Q:Landroid/widget/Button;

    sget v1, Lcom/elgato/eyetv/l;->share_button_icon:I

    invoke-virtual {v0, v2, v2, v1, v2}, Landroid/widget/Button;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    sget v0, Lcom/elgato/eyetv/m;->preview_playbutton:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->S:Landroid/widget/ImageView;

    sget v0, Lcom/elgato/eyetv/m;->duration:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->T:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->startTime:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->U:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->recordingTitle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->V:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->remove:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->W:Landroid/widget/Button;

    sget v0, Lcom/elgato/eyetv/m;->play_now:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->X:Landroid/widget/Button;

    sget v0, Lcom/elgato/eyetv/m;->episodeTitle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->Y:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->description:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/cp;->Z:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->S:Landroid/widget/ImageView;

    new-instance v1, Lcom/elgato/eyetv/ui/cq;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cq;-><init>(Lcom/elgato/eyetv/ui/cp;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->W:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/cr;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cr;-><init>(Lcom/elgato/eyetv/ui/cp;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->X:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/cs;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cs;-><init>(Lcom/elgato/eyetv/ui/cp;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->f()Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cp;->O:Lcom/elgato/eyetv/d/c;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v3}, Lcom/elgato/eyetv/r;->h()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/elgato/eyetv/d/c;->a(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v3}, Lcom/elgato/eyetv/r;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/elgato/eyetv/ui/cp;->a(DLjava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->V:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v1}, Lcom/elgato/eyetv/r;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->Y:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v1}, Lcom/elgato/eyetv/r;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cp;->Z:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cp;->N:Lcom/elgato/eyetv/r;

    invoke-virtual {v1}, Lcom/elgato/eyetv/r;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget v0, Lcom/elgato/eyetv/m;->popup:I

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cp;->Q:Landroid/widget/Button;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/cp;->a(ILandroid/view/View;)V

    const-class v0, Lcom/elgato/eyetv/ui/az;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cp;->c(Ljava/lang/Class;)V

    return-void
.end method
