.class public Lcom/elgato/eyetv/ui/dc;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field S:Ljava/util/ArrayList;

.field protected T:Lcom/elgato/eyetv/a/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_stdlist:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dc;->T:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/e;->a(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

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

    goto :goto_0

    :cond_1
    return-void
.end method

.method public w()V
    .locals 7

    const/4 v4, 0x0

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dc;->T:Lcom/elgato/eyetv/a/a;

    sget v0, Lcom/elgato/eyetv/o;->caption_sleep_timer:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dc;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dc;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dc;->f(Z)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dc;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dc;->N:Lcom/elgato/eyetv/ui/dw;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

    iget-object v6, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v1, 0x5

    sget v3, Lcom/elgato/eyetv/o;->sleep_timer_5_minutes:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/dc;->b(I)Ljava/lang/String;

    move-result-object v3

    move v5, v4

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v1, 0xa

    sget v3, Lcom/elgato/eyetv/o;->sleep_timer_10_minutes:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/dc;->b(I)Ljava/lang/String;

    move-result-object v3

    move v5, v4

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v1, 0x1e

    sget v3, Lcom/elgato/eyetv/o;->sleep_timer_30_minutes:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/dc;->b(I)Ljava/lang/String;

    move-result-object v3

    move v5, v4

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v6, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v1, -0x1

    sget v3, Lcom/elgato/eyetv/o;->sleep_timer_never:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/dc;->b(I)Ljava/lang/String;

    move-result-object v3

    sget v5, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dc;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dc;->S:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method
