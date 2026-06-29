.class public Lcom/elgato/eyetv/ui/bh;
.super Lcom/elgato/eyetv/ui/bg;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final d:Landroid/widget/TextView;

.field final e:Lcom/elgato/eyetv/ui/controls/EPGEventProgress;

.field final f:Landroid/widget/TextView;

.field final g:Landroid/widget/TextView;

.field final h:Landroid/widget/ImageView;

.field final i:Landroid/widget/ImageView;

.field protected j:I

.field protected k:I

.field protected l:Lcom/elgato/eyetv/portablelib/a;

.field private m:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V
    .locals 3

    const/4 v1, 0x0

    sget v0, Lcom/elgato/eyetv/m;->epgpanel:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3}, Lcom/elgato/eyetv/ui/bg;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    iput v1, p0, Lcom/elgato/eyetv/ui/bh;->j:I

    iput v1, p0, Lcom/elgato/eyetv/ui/bh;->k:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->l:Lcom/elgato/eyetv/portablelib/a;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->m:Landroid/os/Handler;

    sget v0, Lcom/elgato/eyetv/m;->channel_number:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->d:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->channel_and_time_cur_event:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->e:Lcom/elgato/eyetv/ui/controls/EPGEventProgress;

    sget v0, Lcom/elgato/eyetv/m;->name_cur_event:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->f:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->next_event:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->g:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->battery_icon:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->h:Landroid/widget/ImageView;

    sget v0, Lcom/elgato/eyetv/m;->network_icon:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bh;->i:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/elgato/eyetv/k;->playview_epg_panel_right_battery_progress_left:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/bh;->j:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lcom/elgato/eyetv/k;->playview_epg_panel_right_battery_progress_width:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/elgato/eyetv/ui/bh;->k:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->ag:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/a/a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/bh;->a(Z)V

    return-void

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private a(Z)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->h:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_0
    const/4 v0, 0x4

    goto :goto_0
.end method


# virtual methods
.method public a(II)V
    .locals 9

    packed-switch p2, :pswitch_data_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/l;->tspt_battery:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/elgato/eyetv/l;->tspt_battery_full:I

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    new-instance v5, Landroid/graphics/Rect;

    iget v6, p0, Lcom/elgato/eyetv/ui/bh;->j:I

    const/4 v7, 0x0

    iget v8, p0, Lcom/elgato/eyetv/ui/bh;->k:I

    mul-int/2addr v8, p1

    div-int/lit16 v8, v8, 0x3e8

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-direct {v5, v6, v7, v8, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v3, v1, v5, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->h:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->h:Landroid/widget/ImageView;

    sget v1, Lcom/elgato/eyetv/l;->tspt_battery_loading:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->h:Landroid/widget/ImageView;

    sget v1, Lcom/elgato/eyetv/l;->tspt_battery_loading_full:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method protected a(JLcom/elgato/eyetv/portablelib/swig/d;Lcom/elgato/eyetv/portablelib/swig/d;)V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->l:Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/a;->f()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->f:Landroid/widget/TextView;

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Lcom/elgato/eyetv/portablelib/swig/d;->c()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->e:Lcom/elgato/eyetv/ui/controls/EPGEventProgress;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->l:Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p3, p1, p2}, Lcom/elgato/eyetv/ui/controls/EPGEventProgress;->a(Ljava/lang/String;Lcom/elgato/eyetv/portablelib/swig/d;J)V

    const-string v0, ""

    if-eqz p3, :cond_0

    if-eqz p4, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lcom/elgato/eyetv/o;->misc_next:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/bh;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": %s-%s - %s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p3}, Lcom/elgato/eyetv/d/d;->a(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-static {p4}, Lcom/elgato/eyetv/d/d;->a(Lcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x2

    invoke-virtual {p4}, Lcom/elgato/eyetv/portablelib/swig/d;->c()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->g:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    const-string v0, ""

    goto :goto_0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bh;->l:Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bh;->d()V

    return-void
.end method

.method public c(I)V
    .locals 2

    int-to-float v0, p1

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->i:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageLevel(I)V

    return-void
.end method

.method public d()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bh;->e()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bh;->f()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bh;->g()V

    return-void
.end method

.method protected e()V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->o()J

    move-result-wide v0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bh;->l:Lcom/elgato/eyetv/portablelib/a;

    invoke-virtual {v2, v3}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/portablelib/a;)Ljava/util/Vector;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/d;->a(JLjava/util/Vector;)Lcom/elgato/eyetv/portablelib/swig/d;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/elgato/eyetv/d/d;->a(JLjava/util/Vector;Lcom/elgato/eyetv/portablelib/swig/d;)Lcom/elgato/eyetv/portablelib/swig/d;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v3, v2}, Lcom/elgato/eyetv/ui/bh;->a(JLcom/elgato/eyetv/portablelib/swig/d;Lcom/elgato/eyetv/portablelib/swig/d;)V

    return-void
.end method

.method protected f()V
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    sget v1, Lcom/elgato/eyetv/portablelib/swig/m;->ag:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    sget v1, Lcom/elgato/eyetv/portablelib/swig/m;->ag:I

    invoke-virtual {v0, v1, v3}, Lcom/elgato/eyetv/a/a;->a(IZ)I

    move-result v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    sget v2, Lcom/elgato/eyetv/portablelib/swig/m;->ah:I

    invoke-virtual {v1, v2, v3}, Lcom/elgato/eyetv/a/a;->a(IZ)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/bh;->a(II)V

    :cond_0
    return-void
.end method

.method protected g()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    sget v1, Lcom/elgato/eyetv/portablelib/swig/m;->V:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->c:Lcom/elgato/eyetv/a/a;

    sget v1, Lcom/elgato/eyetv/portablelib/swig/m;->V:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(IZ)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bh;->c(I)V

    :cond_0
    return-void
.end method

.method public h()V
    .locals 4

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bh;->i()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->m:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/ui/bi;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bi;-><init>(Lcom/elgato/eyetv/ui/bh;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public i()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->m:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bh;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void
.end method
