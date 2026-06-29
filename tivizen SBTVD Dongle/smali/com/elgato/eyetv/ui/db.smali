.class public Lcom/elgato/eyetv/ui/db;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field S:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_stdlist:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private a(Lcom/elgato/eyetv/a/a;Lcom/elgato/eyetv/a/a;)V
    .locals 6

    const/4 v4, 0x0

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v1, 0x0

    invoke-virtual {p2}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, p1}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/a/a;)Z

    move-result v5

    if-eqz v5, :cond_0

    sget v5, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    :goto_0
    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/ui/controls/ac;->a(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/db;->S:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    move v5, v4

    goto :goto_0
.end method

.method private z()V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/db;->S:Ljava/util/ArrayList;

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v2

    invoke-static {}, Lcom/elgato/eyetv/e;->c()Ljava/util/Vector;

    move-result-object v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v3, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/a/a;

    invoke-direct {p0, v2, v0}, Lcom/elgato/eyetv/ui/db;->a(Lcom/elgato/eyetv/a/a;Lcom/elgato/eyetv/a/a;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/db;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/db;->S:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/ui/db;->S:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/ac;

    if-eq v0, p1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(I)V

    goto :goto_0

    :cond_0
    sget v2, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(I)V

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/a/a;

    sget-object v2, Lcom/elgato/eyetv/c/a;->e:Lcom/elgato/eyetv/c/g;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/db;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/elgato/eyetv/c/g;->a(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/db;->d()Landroid/support/v4/app/g;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/elgato/eyetv/e;->a(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public e(Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/db;->h(Z)V

    return-void
.end method

.method public h(Z)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/db;->z()V

    return-void
.end method

.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/db;->z()V

    return-void
.end method

.method public w()V
    .locals 4

    sget v0, Lcom/elgato/eyetv/o;->caption_select_device:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/db;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/db;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/db;->f(Z)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/db;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/db;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/db;->z()V

    return-void
.end method
