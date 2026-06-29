.class public Lcom/elgato/eyetv/ui/SeekBar;
.super Landroid/widget/SeekBar;


# instance fields
.field protected a:J

.field protected b:J

.field protected c:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->b:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->c:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->b:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->c:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    const-wide/16 v0, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->b:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->c:J

    return-void
.end method


# virtual methods
.method public getMinimum()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    return-wide v0
.end method

.method public getPosition()J
    .locals 4

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/SeekBar;->getProgress()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public setMaximum(J)V
    .locals 2

    iput-wide p1, p0, Lcom/elgato/eyetv/ui/SeekBar;->b:J

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->b:J

    long-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SeekBar;->setMax(I)V

    return-void
.end method

.method public setMinimum(J)V
    .locals 0

    iput-wide p1, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    return-void
.end method

.method public setPosition(J)V
    .locals 4

    iput-wide p1, p0, Lcom/elgato/eyetv/ui/SeekBar;->c:J

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->b:J

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SeekBar;->setMax(I)V

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/SeekBar;->c:J

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/SeekBar;->a:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SeekBar;->setProgress(I)V

    return-void
.end method
