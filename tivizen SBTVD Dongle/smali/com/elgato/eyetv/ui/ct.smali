.class public Lcom/elgato/eyetv/ui/ct;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field private final S:Ljava/util/List;

.field private final T:Landroid/os/Handler;

.field private U:Lcom/elgato/eyetv/ui/dy;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_recordings:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ct;->T:Landroid/os/Handler;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ct;->z()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ct;->S:Ljava/util/List;

    return-void
.end method

.method private A()Ljava/util/List;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->a:Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v2

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->sort_data_newest_first:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/ct;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->b:Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v2

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->sort_data_oldest_first:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/ct;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->c:Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v2

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->sort_title_AZ:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/ct;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->d:Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v2

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->sort_title_ZA:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/ct;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->e:Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v2

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->sort_duration_shorttest_first:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/ct;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->f:Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v2

    int-to-long v2, v2

    sget v4, Lcom/elgato/eyetv/o;->sort_duration_longest_first:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/ct;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private B()V
    .locals 8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->S:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->S:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->N:Lcom/elgato/eyetv/ui/dw;

    sget v1, Lcom/elgato/eyetv/o;->no_recordings:I

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(I)V

    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->S:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/r;

    new-instance v3, Lcom/elgato/eyetv/ui/controls/z;

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->a()J

    move-result-wide v4

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->c()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/elgato/eyetv/ui/controls/z;-><init>(JLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Lcom/elgato/eyetv/ui/controls/z;->a(Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    goto :goto_0
.end method

.method private a(IDI)Lcom/elgato/eyetv/r;
    .locals 15

    new-instance v2, Lcom/elgato/eyetv/r;

    const/4 v3, 0x0

    move/from16 v0, p1

    int-to-long v4, v0

    const/4 v6, 0x0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Title "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v0, p1

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Duration - "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-wide/from16 v0, p2

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ": Date - "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move/from16 v0, p4

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    invoke-static/range {p2 .. p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    const/4 v11, 0x0

    new-instance v12, Lcom/elgato/eyetv/t;

    const/4 v13, 0x3

    const-string v14, "Moscow"

    invoke-direct {v12, v13, v14}, Lcom/elgato/eyetv/t;-><init>(ILjava/lang/String;)V

    const/4 v14, 0x0

    move/from16 v13, p4

    invoke-direct/range {v2 .. v14}, Lcom/elgato/eyetv/r;-><init>(Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Lcom/elgato/eyetv/t;ILjava/util/HashMap;)V

    return-object v2
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/ct;)Lcom/elgato/eyetv/ui/dy;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->U:Lcom/elgato/eyetv/ui/dy;

    return-object v0
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/ct;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->T:Landroid/os/Handler;

    return-object v0
.end method

.method private z()Ljava/util/List;
    .locals 6

    const v5, 0xf56f701

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    const v4, 0xfa68712

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x2

    const-wide v2, 0x40a7700000000000L    # 3000.0

    const v4, 0xf3fa701

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x3

    const-wide v2, 0x40b3d50000000000L    # 5077.0

    const v4, 0xf578cd0

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x4

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    invoke-direct {p0, v1, v2, v3, v5}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x5

    const-wide v2, 0x4090f80000000000L    # 1086.0

    const v4, 0xff679a0

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x6

    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    const v4, 0xffa4900

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x7

    const-wide v2, 0x4056800000000000L    # 90.0

    const v4, 0xf569354

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x8

    const-wide v2, 0x405b800000000000L    # 110.0

    const v4, 0xf396da9

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x9

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    const v4, 0xf389f90

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xa

    const-wide v2, 0x4051800000000000L    # 70.0

    const v4, 0xfadc380

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xb

    const-wide/high16 v2, 0x405e000000000000L    # 120.0

    const v4, 0xf10568e

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xc

    const-wide v2, 0x4097900000000000L    # 1508.0

    const v4, 0xf894fe0    # 1.354001E-29f

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xd

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    const v4, 0xfab478a

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xe

    const-wide v2, 0x407fb00000000000L    # 507.0

    const v4, 0xfa578ef

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xf

    const-wide v2, 0x408f400000000000L    # 1000.0

    const v4, 0xf00fffe

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/ct;->a(IDI)Lcom/elgato/eyetv/r;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/r;

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/r;)V

    const-class v0, Lcom/elgato/eyetv/ui/cp;

    const-class v1, Lcom/elgato/eyetv/ui/RecordingInfoFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/ct;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    :cond_0
    return-void
.end method

.method protected b(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->U:Lcom/elgato/eyetv/ui/dy;

    const/4 v1, 0x0

    const/4 v2, -0x5

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/dy;->a(II)V

    return-void
.end method

.method public w()V
    .locals 4

    const/4 v1, 0x1

    sget v0, Lcom/elgato/eyetv/o;->caption_recordings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ct;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->button_sort:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ct;->h(I)V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ct;->f(Z)V

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/ct;->g(Z)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ct;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ct;->N:Lcom/elgato/eyetv/ui/dw;

    new-instance v0, Lcom/elgato/eyetv/ui/dy;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ct;->d()Landroid/support/v4/app/g;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ct;->Q:Landroid/widget/Button;

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/ui/dy;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ct;->U:Lcom/elgato/eyetv/ui/dy;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ct;->U:Lcom/elgato/eyetv/ui/dy;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ct;->A()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/cv;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/elgato/eyetv/ui/cv;-><init>(Lcom/elgato/eyetv/ui/ct;Lcom/elgato/eyetv/ui/cu;)V

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/dy;->a(Ljava/util/List;Lcom/elgato/eyetv/ui/dx;)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ct;->B()V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
