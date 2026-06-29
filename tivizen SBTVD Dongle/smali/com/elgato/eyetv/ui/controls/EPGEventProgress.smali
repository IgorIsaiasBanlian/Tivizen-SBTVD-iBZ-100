.class public Lcom/elgato/eyetv/ui/controls/EPGEventProgress;
.super Landroid/view/View;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field protected c:J

.field protected d:J

.field protected e:I

.field protected f:I

.field protected g:I

.field protected h:I

.field protected i:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    const-wide/16 v2, -0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->b:Ljava/lang/String;

    iput-wide v2, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->c:J

    iput-wide v2, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->d:J

    iput v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->e:I

    iput v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->f:I

    iput v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->g:I

    iput v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->h:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/elgato/eyetv/k;->playview_epg_panel_middle_top_bottom_text_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/k;->playview_epg_panel_middle_progressbar_width:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->e:I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/k;->playview_epg_panel_middle_progressbar_height:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->f:I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/k;->playview_epg_panel_middle_progressbar_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->g:I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/k;->playview_epg_panel_middle_progressbar_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->h:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/elgato/eyetv/portablelib/swig/d;J)V
    .locals 6

    const-wide/16 v1, -0x1

    if-eqz p2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - "

    invoke-static {p2, v1}, Lcom/elgato/eyetv/d/d;->a(Lcom/elgato/eyetv/portablelib/swig/d;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    invoke-static {p2}, Lcom/elgato/eyetv/d/d;->a(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->b:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/elgato/eyetv/portablelib/swig/d;->d()D

    move-result-wide v0

    double-to-long v0, v0

    invoke-virtual {p2}, Lcom/elgato/eyetv/portablelib/swig/d;->e()D

    move-result-wide v2

    double-to-long v2, v2

    sub-long v4, p3, v0

    iput-wide v4, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->d:J

    sub-long v0, v2, v0

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->c:J

    :goto_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->invalidate()V

    return-void

    :cond_0
    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->b:Ljava/lang/String;

    iput-wide v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->c:J

    iput-wide v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->d:J

    goto :goto_0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->b:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    iget-object v5, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->b:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v2, v3, v7, v4, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getHeight()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    sub-int v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    add-int v6, v2, v1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a:Ljava/lang/String;

    int-to-float v2, v7

    int-to-float v3, v6

    iget-object v4, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/2addr v7, v0

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->c:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->g:I

    add-int v8, v7, v0

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->d:J

    iget v2, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->e:I

    int-to-long v2, v2

    mul-long/2addr v0, v2

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->c:J

    div-long/2addr v0, v2

    long-to-int v0, v0

    add-int/2addr v0, v8

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->f:I

    sub-int/2addr v1, v2

    div-int/lit8 v9, v1, 0x2

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->f:I

    add-int v10, v9, v1

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v8, v9, v0, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->e:I

    add-int v11, v8, v0

    int-to-float v1, v8

    int-to-float v2, v9

    int-to-float v3, v11

    int-to-float v4, v9

    iget-object v5, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v8

    int-to-float v2, v10

    int-to-float v3, v11

    int-to-float v4, v10

    iget-object v5, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v8

    int-to-float v2, v9

    int-to-float v3, v8

    int-to-float v4, v10

    iget-object v5, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    int-to-float v1, v11

    int-to-float v2, v9

    int-to-float v3, v11

    int-to-float v4, v10

    iget-object v5, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->e:I

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->g:I

    add-int/2addr v0, v1

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->h:I

    add-int/2addr v0, v1

    add-int/2addr v0, v7

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->b:Ljava/lang/String;

    int-to-float v0, v0

    int-to-float v2, v6

    iget-object v3, p0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->i:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method
