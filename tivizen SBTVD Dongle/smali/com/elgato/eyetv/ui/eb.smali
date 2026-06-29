.class public Lcom/elgato/eyetv/ui/eb;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/SeekBar;

.field protected S:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_timeshift_buffer:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/eb;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/eb;->z()V

    return-void
.end method

.method private c(I)F
    .locals 3

    const/high16 v0, 0x40600000    # 3.5f

    int-to-float v1, p1

    const/high16 v2, 0x44800000    # 1024.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    div-float v0, v1, v0

    return v0
.end method

.method private z()V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/SeekBar;->getPosition()J

    move-result-wide v0

    long-to-int v0, v0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/eb;->c(I)F

    move-result v1

    const-string v2, "%.1f%n"

    new-array v3, v6, [Ljava/lang/Object;

    int-to-float v0, v0

    const/high16 v4, 0x44800000    # 1024.0f

    div-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "%.1f%n"

    new-array v3, v6, [Ljava/lang/Object;

    const/high16 v4, 0x42700000    # 60.0f

    div-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v5

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/elgato/eyetv/o;->timeshift_buffer_value:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/eb;->b(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v5

    aput-object v1, v3, v6

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/eb;->S:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public l()V
    .locals 4

    sget-object v0, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/eb;->d()Landroid/support/v4/app/g;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/SeekBar;->getPosition()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/c/h;->a(Landroid/content/Context;I)V

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->l()V

    return-void
.end method

.method public w()V
    .locals 3

    sget v0, Lcom/elgato/eyetv/o;->settings_app_timeshift_buffer:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/eb;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/eb;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/eb;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->timeshift_buffer_value:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/eb;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/eb;->S:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->timeshift_buffer_bar:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/eb;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/SeekBar;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    const-wide/16 v1, 0x7800

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/SeekBar;->setMinimum(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    const-wide/32 v1, 0x1f4000

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/SeekBar;->setMaximum(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    sget-object v1, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    invoke-virtual {v1}, Lcom/elgato/eyetv/c/h;->a()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/SeekBar;->setPosition(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/eb;->N:Lcom/elgato/eyetv/ui/SeekBar;

    new-instance v1, Lcom/elgato/eyetv/ui/ec;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/ec;-><init>(Lcom/elgato/eyetv/ui/eb;)V

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/eb;->z()V

    return-void
.end method
