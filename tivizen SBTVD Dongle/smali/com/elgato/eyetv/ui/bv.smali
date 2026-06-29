.class public Lcom/elgato/eyetv/ui/bv;
.super Lcom/elgato/eyetv/ui/bg;

# interfaces
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field private d:I

.field private e:Landroid/media/AudioManager;

.field private f:F

.field private g:Landroid/widget/SeekBar;

.field private h:Landroid/widget/Button;

.field private i:Landroid/widget/ImageButton;

.field private j:Landroid/widget/ImageButton;

.field private k:Lcom/elgato/eyetv/ui/cz;

.field private l:Lcom/elgato/eyetv/ui/ee;

.field private m:Lcom/elgato/eyetv/ui/dg;

.field private n:Lcom/elgato/eyetv/ui/dy;

.field private o:Lcom/elgato/eyetv/ui/dg;

.field private p:Landroid/widget/ImageButton;

.field private q:Landroid/widget/ImageButton;

.field private r:Landroid/widget/ImageButton;

.field private s:Landroid/widget/Button;

.field private final t:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V
    .locals 4

    const/4 v3, 0x3

    sget v0, Lcom/elgato/eyetv/m;->titlebar_playview:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3}, Lcom/elgato/eyetv/ui/bg;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    iput v3, p0, Lcom/elgato/eyetv/ui/bv;->d:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->e:Landroid/media/AudioManager;

    const/4 v0, 0x0

    iput v0, p0, Lcom/elgato/eyetv/ui/bv;->f:F

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->e:Landroid/media/AudioManager;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->e:Landroid/media/AudioManager;

    iget v1, p0, Lcom/elgato/eyetv/ui/bv;->d:I

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/elgato/eyetv/ui/bv;->f:F

    sget v0, Lcom/elgato/eyetv/m;->btn_channel:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->h:Landroid/widget/Button;

    sget v0, Lcom/elgato/eyetv/m;->btn_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->p:Landroid/widget/ImageButton;

    sget v0, Lcom/elgato/eyetv/m;->btn_sound_vol:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    sget v0, Lcom/elgato/eyetv/m;->btn_scale:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->r:Landroid/widget/ImageButton;

    new-instance v0, Lcom/elgato/eyetv/ui/dy;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bv;->h:Landroid/widget/Button;

    invoke-direct {v0, v1, v2, p0}, Lcom/elgato/eyetv/ui/dy;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->n:Lcom/elgato/eyetv/ui/dy;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->h:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/bw;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bw;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget v0, Lcom/elgato/eyetv/m;->btn_channel_next:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->i:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->i:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/bz;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bz;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget v0, Lcom/elgato/eyetv/m;->btn_channel_prev:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->j:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->j:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/ca;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/ca;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/elgato/eyetv/ui/cz;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bv;->r:Landroid/widget/ImageButton;

    invoke-direct {v0, v1, v2, p0}, Lcom/elgato/eyetv/ui/cz;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->k:Lcom/elgato/eyetv/ui/cz;

    new-instance v0, Lcom/elgato/eyetv/ui/ee;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    invoke-direct {v0, v1, v2, p0}, Lcom/elgato/eyetv/ui/ee;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->l:Lcom/elgato/eyetv/ui/ee;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->l:Lcom/elgato/eyetv/ui/ee;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/ee;->d()Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->volbar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setImageLevel(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    new-instance v1, Lcom/elgato/eyetv/ui/cb;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cb;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    new-instance v0, Lcom/elgato/eyetv/ui/dg;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bv;->p:Landroid/widget/ImageButton;

    invoke-direct {v0, v1, v2, p0}, Lcom/elgato/eyetv/ui/dg;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->m:Lcom/elgato/eyetv/ui/dg;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->p:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/cc;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cc;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/cd;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cd;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->r:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/ce;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/ce;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->n:Lcom/elgato/eyetv/ui/dy;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s()Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/cf;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/cf;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/dy;->a(Ljava/util/List;Lcom/elgato/eyetv/ui/dx;)V

    sget v0, Lcom/elgato/eyetv/m;->btn_left:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/elgato/eyetv/ui/cg;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cg;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    sget v0, Lcom/elgato/eyetv/m;->btn_debug:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->s:Landroid/widget/Button;

    new-instance v0, Lcom/elgato/eyetv/ui/dg;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bv;->s:Landroid/widget/Button;

    invoke-direct {v0, v1, v2, p0}, Lcom/elgato/eyetv/ui/dg;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bv;->o:Lcom/elgato/eyetv/ui/dg;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->s:Landroid/widget/Button;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->s:Landroid/widget/Button;

    sget-boolean v0, Lcom/elgato/eyetv/a;->m:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->h()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->s:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/bx;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/bx;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void

    :cond_2
    const/16 v0, 0x8

    goto :goto_0
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/bv;I)I
    .locals 1

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/bv;->d(I)I

    move-result v0

    return v0
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/dy;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->n:Lcom/elgato/eyetv/ui/dy;

    return-object v0
.end method

.method private a(ILcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/m;

    if-eq v0, p2, :cond_0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v2, Lcom/elgato/eyetv/l;->dummy:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(I)V

    goto :goto_0

    :cond_0
    check-cast v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v2, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private a(IZ)V
    .locals 6

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->m:Lcom/elgato/eyetv/ui/dg;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v5, 0x0

    move v1, p1

    move-object v3, p0

    move v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/elgato/eyetv/ui/dg;->a(ILjava/util/List;Lcom/elgato/eyetv/ui/dx;ZZ)V

    return-void
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/bv;)I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/bv;->d:I

    return v0
.end method

.method private b(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 1

    check-cast p1, Lcom/elgato/eyetv/ui/controls/ah;

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/ah;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Lcom/elgato/eyetv/ui/controls/ah;->c(Z)V

    return-void

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method static synthetic c(Lcom/elgato/eyetv/ui/bv;)Landroid/widget/SeekBar;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    return-object v0
.end method

.method private d(I)I
    .locals 2

    int-to-float v0, p1

    iget v1, p0, Lcom/elgato/eyetv/ui/bv;->f:F

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method static synthetic d(Lcom/elgato/eyetv/ui/bv;)Landroid/media/AudioManager;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->e:Landroid/media/AudioManager;

    return-object v0
.end method

.method private e(I)I
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->e:Landroid/media/AudioManager;

    iget v2, p0, Lcom/elgato/eyetv/ui/bv;->d:I

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/elgato/eyetv/ui/bv;->f:F

    div-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method static synthetic e(Lcom/elgato/eyetv/ui/bv;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->g()V

    return-void
.end method

.method static synthetic f(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/dg;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->m:Lcom/elgato/eyetv/ui/dg;

    return-object v0
.end method

.method private f()V
    .locals 6

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->k:Lcom/elgato/eyetv/ui/cz;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/cz;->h()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->s()[I

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bv;->k:Lcom/elgato/eyetv/ui/cz;

    aget v3, v1, v0

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/bv;->c(I)I

    move-result v3

    aget v4, v1, v0

    iget-object v5, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/cz;->a(IILcom/elgato/eyetv/a/a;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic g(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/ee;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->l:Lcom/elgato/eyetv/ui/ee;

    return-object v0
.end method

.method private g()V
    .locals 4

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->m:Lcom/elgato/eyetv/ui/dg;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dg;->b()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    sget v1, Lcom/elgato/eyetv/o;->settings_playview_caption_audio:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->i()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Lcom/elgato/eyetv/o;->settings_playview_caption_audio:I

    invoke-direct {p0, v0, v3}, Lcom/elgato/eyetv/ui/bv;->a(IZ)V

    sget-boolean v0, Lcom/elgato/eyetv/a;->h:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    sget v1, Lcom/elgato/eyetv/o;->settings_playview_caption_subtitle:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->j()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Lcom/elgato/eyetv/o;->settings_playview_caption_subtitle:I

    invoke-direct {p0, v0, v3}, Lcom/elgato/eyetv/ui/bv;->a(IZ)V

    :cond_0
    sget-boolean v0, Lcom/elgato/eyetv/a;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    sget v1, Lcom/elgato/eyetv/o;->settings_playview_caption_teletext:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->k()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Lcom/elgato/eyetv/o;->settings_playview_caption_teletext:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/bv;->a(IZ)V

    :cond_1
    sget-boolean v0, Lcom/elgato/eyetv/a;->j:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->t:Ljava/util/HashMap;

    sget v1, Lcom/elgato/eyetv/o;->settings_playview_caption_share:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->l()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Lcom/elgato/eyetv/o;->settings_playview_caption_share:I

    invoke-direct {p0, v0, v3}, Lcom/elgato/eyetv/ui/bv;->a(IZ)V

    :cond_2
    return-void
.end method

.method private h()V
    .locals 7

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->o:Lcom/elgato/eyetv/ui/dg;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dg;->b()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x1

    const-string v6, "Update Configuration"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x2

    const-string v6, "Init Processor"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x3

    const-string v6, "Init Ts Player"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x4

    const-string v6, "Set Pids And Sid"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x5

    const-string v6, "Tune Channel"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x6

    const-string v6, "Tune Sync"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x7

    const-string v6, "Start Streaming"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x8

    const-string v6, "Start Playback"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0x9

    const-string v6, "Stop Playback"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0xa

    const-string v6, "Stop Streaming"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0xb

    const-string v6, "Release Ts Player"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0xc

    const-string v6, "Release Processor"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ac;

    sget v3, Lcom/elgato/eyetv/n;->listitem_tiled_debug:I

    const-wide/16 v4, 0xd

    const-string v6, "Reset OpenGL"

    invoke-direct {v0, v3, v4, v5, v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Lcom/elgato/eyetv/ui/by;

    invoke-direct {v3, p0}, Lcom/elgato/eyetv/ui/by;-><init>(Lcom/elgato/eyetv/ui/bv;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->o:Lcom/elgato/eyetv/ui/dg;

    const/4 v5, 0x1

    move v4, v1

    invoke-virtual/range {v0 .. v5}, Lcom/elgato/eyetv/ui/dg;->a(ILjava/util/List;Lcom/elgato/eyetv/ui/dx;ZZ)V

    return-void
.end method

.method static synthetic h(Lcom/elgato/eyetv/ui/bv;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bv;->f()V

    return-void
.end method

.method static synthetic i(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/cz;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->k:Lcom/elgato/eyetv/ui/cz;

    return-object v0
.end method

.method private i()Ljava/util/List;
    .locals 10

    const/4 v4, 0x0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->u()I

    move-result v8

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->t()[I

    move-result-object v9

    if-eqz v9, :cond_1

    move v6, v4

    :goto_0
    array-length v0, v9

    if-ge v6, v0, :cond_1

    aget v0, v9, v6

    invoke-static {v0}, Lcom/elgato/eyetv/d/h;->a(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v1, 0x1

    if-ne v8, v6, :cond_0

    sget v5, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    :goto_1
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/ac;->a(Ljava/lang/Object;)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_0

    :cond_0
    move v5, v4

    goto :goto_1

    :cond_1
    return-object v7
.end method

.method static synthetic j(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/dg;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->o:Lcom/elgato/eyetv/ui/dg;

    return-object v0
.end method

.method private j()Ljava/util/List;
    .locals 10

    const-wide/16 v1, 0x2

    const/4 v6, -0x1

    const/4 v4, 0x0

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->w()I

    move-result v8

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->v()[I

    move-result-object v9

    if-eqz v9, :cond_0

    array-length v0, v9

    if-lez v0, :cond_0

    if-ne v8, v6, :cond_1

    :cond_0
    const/4 v0, 0x1

    move v5, v0

    :goto_0
    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    sget v3, Lcom/elgato/eyetv/o;->option_off:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v5, :cond_2

    sget v5, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    :goto_1
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/elgato/eyetv/ui/controls/ac;->a(Ljava/lang/Object;)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v9, :cond_4

    move v6, v4

    :goto_2
    array-length v0, v9

    if-ge v6, v0, :cond_4

    aget v0, v9, v6

    invoke-static {v0}, Lcom/elgato/eyetv/d/h;->a(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v3

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    if-ne v8, v6, :cond_3

    sget v5, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    :goto_3
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/elgato/eyetv/ui/controls/ac;->a(Ljava/lang/Object;)V

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_2

    :cond_1
    move v5, v4

    goto :goto_0

    :cond_2
    move v5, v4

    goto :goto_1

    :cond_3
    move v5, v4

    goto :goto_3

    :cond_4
    return-object v7
.end method

.method private k()Ljava/util/List;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ah;

    const-wide/16 v2, 0x3

    sget v4, Lcom/elgato/eyetv/o;->settings_playview_caption_teletext:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ah;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private l()Ljava/util/List;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ah;

    const-wide/16 v2, 0x4

    sget v4, Lcom/elgato/eyetv/o;->device_print:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/bv;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ah;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->h:Landroid/widget/Button;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/a;->c()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->m:Lcom/elgato/eyetv/ui/dg;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dg;->g()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void

    :pswitch_0
    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/a/a;->b(I)V

    sget v0, Lcom/elgato/eyetv/o;->settings_playview_caption_audio:I

    invoke-direct {p0, v0, p1}, Lcom/elgato/eyetv/ui/bv;->a(ILcom/elgato/eyetv/ui/controls/m;)V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/elgato/eyetv/a/a;->d(I)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/a/a;->c(I)V

    sget v0, Lcom/elgato/eyetv/o;->settings_playview_caption_subtitle:I

    invoke-direct {p0, v0, p1}, Lcom/elgato/eyetv/ui/bv;->a(ILcom/elgato/eyetv/ui/controls/m;)V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/bv;->b(Lcom/elgato/eyetv/ui/controls/m;)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/bv;->b(Lcom/elgato/eyetv/ui/controls/m;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public a(Z)V
    .locals 7

    const-wide/high16 v5, 0x3fd0000000000000L    # 0.25

    const-wide v3, 0x3fa999999999999aL    # 0.05

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->isPressed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->e:Landroid/media/AudioManager;

    iget v2, p0, Lcom/elgato/eyetv/ui/bv;->d:I

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/elgato/eyetv/ui/bv;->e(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->g:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    float-to-double v1, v0

    cmpg-double v1, v1, v3

    if-gtz v1, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageLevel(I)V

    :goto_0
    return-void

    :cond_1
    float-to-double v1, v0

    cmpl-double v1, v1, v3

    if-lez v1, :cond_2

    float-to-double v1, v0

    cmpg-double v1, v1, v5

    if-gtz v1, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageLevel(I)V

    goto :goto_0

    :cond_2
    float-to-double v1, v0

    cmpl-double v1, v1, v5

    if-lez v1, :cond_3

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageLevel(I)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->q:Landroid/widget/ImageButton;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageLevel(I)V

    goto :goto_0
.end method

.method c(I)I
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->a:Lcom/elgato/eyetv/portablelib/swig/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/c;->a()I

    move-result v0

    if-ne p1, v0, :cond_0

    sget v0, Lcom/elgato/eyetv/l;->zoom_black_bars:I

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->b:Lcom/elgato/eyetv/portablelib/swig/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/c;->a()I

    move-result v0

    if-ne p1, v0, :cond_1

    sget v0, Lcom/elgato/eyetv/l;->zoom_no_bars:I

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->c:Lcom/elgato/eyetv/portablelib/swig/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/c;->a()I

    move-result v0

    if-ne p1, v0, :cond_2

    sget v0, Lcom/elgato/eyetv/l;->zoom_x1:I

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->d:Lcom/elgato/eyetv/portablelib/swig/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/c;->a()I

    move-result v0

    if-ne p1, v0, :cond_3

    sget v0, Lcom/elgato/eyetv/l;->zoom_x15:I

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->e:Lcom/elgato/eyetv/portablelib/swig/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/c;->a()I

    move-result v0

    if-ne p1, v0, :cond_4

    sget v0, Lcom/elgato/eyetv/l;->zoom_x2:I

    goto :goto_0

    :cond_4
    sget v0, Lcom/elgato/eyetv/l;->zoom_black_bars:I

    goto :goto_0
.end method

.method public d()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->c:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->r()I

    move-result v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bv;->r:Landroid/widget/ImageButton;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bv;->c(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    return-void
.end method

.method public e()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->k:Lcom/elgato/eyetv/ui/cz;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/cz;->g()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->l:Lcom/elgato/eyetv/ui/ee;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/ee;->g()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->m:Lcom/elgato/eyetv/ui/dg;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dg;->g()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->n:Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dy;->g()V

    return-void
.end method

.method public onDismiss()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void
.end method
