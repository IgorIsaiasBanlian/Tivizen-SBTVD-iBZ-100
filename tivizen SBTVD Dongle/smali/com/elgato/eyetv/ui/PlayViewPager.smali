.class public Lcom/elgato/eyetv/ui/PlayViewPager;
.super Landroid/support/v4/view/ViewPager;


# instance fields
.field private a:I

.field private b:Lcom/elgato/eyetv/ui/bm;

.field private c:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

.field private d:Lcom/elgato/eyetv/ui/bs;

.field private e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->a:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->e:I

    new-instance v0, Lcom/elgato/eyetv/ui/br;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/ui/br;-><init>(Lcom/elgato/eyetv/ui/PlayViewPager;)V

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ai;)V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/PlayViewPager;)I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->e:I

    return v0
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/PlayViewPager;I)I
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->a:I

    return p1
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/PlayViewPager;I)I
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->e:I

    return p1
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->c:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    return-object v0
.end method

.method static synthetic c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->d:Lcom/elgato/eyetv/ui/bs;

    return-object v0
.end method

.method static synthetic d(Lcom/elgato/eyetv/ui/PlayViewPager;)I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->a:I

    return v0
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/bm;Lcom/elgato/eyetv/ui/PlayViewActivityPager;Lcom/elgato/eyetv/ui/bs;)V
    .locals 1

    iput-object p1, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->b:Lcom/elgato/eyetv/ui/bm;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->c:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iput-object p3, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->d:Lcom/elgato/eyetv/ui/bs;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->d:Lcom/elgato/eyetv/ui/bs;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->setAdapter(Landroid/support/v4/view/k;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewPager;->b:Lcom/elgato/eyetv/ui/bm;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/bm;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/support/v4/view/ViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
