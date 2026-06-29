.class public Lcom/elgato/eyetv/ui/EyeTVMain;
.super Lcom/elgato/eyetv/ui/p;

# interfaces
.implements Lcom/elgato/eyetv/ui/af;
.implements Lcom/elgato/eyetv/ui/dx;


# static fields
.field private static final m:I


# instance fields
.field private n:Landroid/widget/FrameLayout;

.field private o:Lcom/elgato/eyetv/ui/dw;

.field private p:Lcom/elgato/eyetv/ui/controls/ab;

.field private q:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/m;->fragment_panel:I

    sput v0, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/p;-><init>()V

    return-void
.end method

.method private b(J)Lcom/elgato/eyetv/ui/controls/ab;
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/ab;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/ab;->b()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-nez v2, :cond_0

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method


# virtual methods
.method a(J)V
    .locals 2

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/elgato/eyetv/e;->b(Z)V

    const-wide/16 v0, 0x0

    cmp-long v0, v0, p1

    if-nez v0, :cond_0

    const-wide/16 p1, 0x4

    :cond_0
    const-wide/16 v0, 0x3

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x5

    cmp-long v0, v0, p1

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/ui/EyeTVMain;->b(J)Lcom/elgato/eyetv/ui/controls/ab;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Lcom/elgato/eyetv/ui/controls/ab;)V

    :cond_1
    long-to-int v0, p1

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-nez v0, :cond_2

    const-class v0, Lcom/elgato/eyetv/ui/ax;

    const-class v1, Lcom/elgato/eyetv/ui/NoDeviceFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/elgato/eyetv/d/b;->a(Lcom/elgato/eyetv/a/a;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-class v0, Lcom/elgato/eyetv/ui/am;

    const-class v1, Lcom/elgato/eyetv/ui/LiveTvFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_3
    const-class v0, Lcom/elgato/eyetv/ui/cx;

    const-class v1, Lcom/elgato/eyetv/ui/SatelliteFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_1
    const-class v0, Lcom/elgato/eyetv/ui/ct;

    const-class v1, Lcom/elgato/eyetv/ui/RecordingsFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_2
    const-class v0, Lcom/elgato/eyetv/ui/GuideFragmentAct;

    invoke-static {p0, v0}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_3
    const-class v0, Lcom/elgato/eyetv/ui/dd;

    const-class v1, Lcom/elgato/eyetv/ui/SettingsFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_4
    const-class v0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-static {p0, v0}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/ui/t;->a(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method a(Lcom/elgato/eyetv/ui/controls/ab;)V
    .locals 3

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->p:Lcom/elgato/eyetv/ui/controls/ab;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->p:Lcom/elgato/eyetv/ui/controls/ab;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/ab;->c(Z)V

    :cond_0
    iput-object p1, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->p:Lcom/elgato/eyetv/ui/controls/ab;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->p:Lcom/elgato/eyetv/ui/controls/ab;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/ab;->c(Z)V

    sget-object v0, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/ab;->b()J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Lcom/elgato/eyetv/c/i;->a(Landroid/content/Context;J)V

    :cond_1
    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->p:Lcom/elgato/eyetv/ui/controls/ab;

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(J)V

    goto :goto_0
.end method

.method public a(Lcom/elgato/eyetv/ui/t;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/ad;->d()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->fragment_panel:I

    invoke-virtual {v0, v1, p1}, Lcom/elgato/eyetv/ui/ad;->b(ILcom/elgato/eyetv/ui/t;)V

    return-void
.end method

.method a(Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/t;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(Lcom/elgato/eyetv/ui/t;)V
    :try_end_0
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1

    :goto_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "EyeTVMain"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v1, "EyeTVMain"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, p2}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0
.end method

.method public b(Lcom/elgato/eyetv/ui/t;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1, p1}, Lcom/elgato/eyetv/ui/ad;->c(ILcom/elgato/eyetv/ui/t;)V

    return-void
.end method

.method public d(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/t;->h(Z)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    instance-of v1, v0, Lcom/elgato/eyetv/ui/ag;

    if-eqz v1, :cond_1

    check-cast v0, Lcom/elgato/eyetv/ui/ag;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/ag;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0

    :cond_1
    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method public e(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/t;->e(Z)V

    :cond_0
    return-void
.end method

.method public f(Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/t;->i(Z)V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->onCreate(Landroid/os/Bundle;)V

    sget v0, Lcom/elgato/eyetv/n;->main:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/EyeTVMain;->setContentView(I)V

    sget v0, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/EyeTVMain;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->n:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->n:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ab;

    const/4 v2, 0x1

    sget v3, Lcom/elgato/eyetv/o;->folder_live_tv:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/EyeTVMain;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/elgato/eyetv/l;->listicon_eyetv:I

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/controls/ab;-><init>(ILjava/lang/String;IZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/elgato/eyetv/a;->e:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ab;

    const/4 v2, 0x2

    sget v3, Lcom/elgato/eyetv/o;->folder_recordings:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/EyeTVMain;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/elgato/eyetv/l;->listicon_recordings:I

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/controls/ab;-><init>(ILjava/lang/String;IZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    sget-boolean v0, Lcom/elgato/eyetv/a;->d:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ab;

    const/4 v2, 0x3

    sget v3, Lcom/elgato/eyetv/o;->folder_guide:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/EyeTVMain;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/elgato/eyetv/l;->listicon_guide:I

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/controls/ab;-><init>(ILjava/lang/String;IZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ab;

    const/4 v2, 0x4

    sget v3, Lcom/elgato/eyetv/o;->folder_settings:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/EyeTVMain;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/elgato/eyetv/l;->listicon_settings:I

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v5

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/controls/ab;-><init>(ILjava/lang/String;IZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    new-instance v1, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Landroid/app/Activity;)V

    sget v2, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, p0, v1, v2, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->o:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->o:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/EyeTVMain;->q:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/elgato/eyetv/ui/controls/ab;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/dw;->a([Lcom/elgato/eyetv/ui/controls/m;)V

    const-string v0, "Main activity created"

    invoke-static {v0}, Lcom/elgato/eyetv/d/f;->a(Ljava/lang/String;)V

    return-void

    :cond_2
    const/16 v0, 0x8

    goto/16 :goto_0
.end method

.method protected onResume()V
    .locals 4

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onResume()V

    const-wide/16 v0, 0x5

    sget-object v2, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/c/i;->a()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x3

    sget-object v2, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/c/i;->a()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    sget-object v2, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/c/i;->a()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    const-wide/16 v1, 0x4

    invoke-virtual {v0, p0, v1, v2}, Lcom/elgato/eyetv/c/i;->a(Landroid/content/Context;J)V

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/EyeTVMain;->f()Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/ui/EyeTVMain;->m:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/ad;->a(I)Lcom/elgato/eyetv/ui/t;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c/i;->a()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/EyeTVMain;->a(J)V

    :cond_2
    return-void
.end method
