.class public Lcom/elgato/eyetv/ui/ad;
.super Ljava/lang/Object;


# instance fields
.field protected a:Landroid/support/v4/app/k;


# direct methods
.method private constructor <init>(Landroid/support/v4/app/k;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    return-void
.end method

.method public static a(Landroid/support/v4/app/g;)Lcom/elgato/eyetv/ui/ad;
    .locals 2

    new-instance v0, Lcom/elgato/eyetv/ui/ad;

    invoke-virtual {p0}, Landroid/support/v4/app/g;->d()Landroid/support/v4/app/k;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/ui/ad;-><init>(Landroid/support/v4/app/k;)V

    return-object v0
.end method

.method public static a(Lcom/elgato/eyetv/ui/t;)Lcom/elgato/eyetv/ui/ad;
    .locals 2

    new-instance v0, Lcom/elgato/eyetv/ui/ad;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/t;->f()Landroid/support/v4/app/k;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/ui/ad;-><init>(Landroid/support/v4/app/k;)V

    return-object v0
.end method


# virtual methods
.method public a(I)Lcom/elgato/eyetv/ui/t;
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    invoke-virtual {v0, p1}, Landroid/support/v4/app/k;->a(I)Landroid/support/v4/app/Fragment;

    move-result-object v0

    instance-of v1, v0, Lcom/elgato/eyetv/ui/t;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/elgato/eyetv/ui/t;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public a()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    invoke-virtual {v0}, Landroid/support/v4/app/k;->c()V

    return-void
.end method

.method public a(ILcom/elgato/eyetv/ui/t;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ad;->b()Landroid/support/v4/app/u;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/support/v4/app/u;->a(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/u;

    const/16 v1, 0x1001

    invoke-virtual {v0, v1}, Landroid/support/v4/app/u;->a(I)Landroid/support/v4/app/u;

    invoke-virtual {v0}, Landroid/support/v4/app/u;->a()I

    return-void
.end method

.method public a(ILcom/elgato/eyetv/ui/t;Z)V
    .locals 5

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ad;->b()Landroid/support/v4/app/u;

    move-result-object v0

    if-eqz p3, :cond_0

    sget v1, Lcom/elgato/eyetv/i;->slideleftshow:I

    sget v2, Lcom/elgato/eyetv/i;->slidelefthide:I

    sget v3, Lcom/elgato/eyetv/i;->sliderightshow:I

    sget v4, Lcom/elgato/eyetv/i;->sliderighthide:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/support/v4/app/u;->a(IIII)Landroid/support/v4/app/u;

    :cond_0
    invoke-virtual {v0, p1, p2}, Landroid/support/v4/app/u;->a(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/u;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/app/u;->a(Ljava/lang/String;)Landroid/support/v4/app/u;

    invoke-virtual {v0}, Landroid/support/v4/app/u;->a()I

    return-void
.end method

.method public b()Landroid/support/v4/app/u;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    invoke-virtual {v0}, Landroid/support/v4/app/k;->a()Landroid/support/v4/app/u;

    move-result-object v0

    return-object v0
.end method

.method public b(I)V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ad;->c()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ad;->b()Landroid/support/v4/app/u;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    invoke-virtual {v2, p1}, Landroid/support/v4/app/k;->a(I)Landroid/support/v4/app/Fragment;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v4/app/u;->a(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/u;

    invoke-virtual {v1}, Landroid/support/v4/app/u;->a()I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ad;->a()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(ILcom/elgato/eyetv/ui/t;)V
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ad;->b()Landroid/support/v4/app/u;

    move-result-object v0

    invoke-static {p2}, Lcom/elgato/eyetv/d/o;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/support/v4/app/u;->b(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/u;

    invoke-virtual {v0}, Landroid/support/v4/app/u;->a()I

    return-void
.end method

.method public c()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    invoke-virtual {v0}, Landroid/support/v4/app/k;->d()I

    move-result v0

    return v0
.end method

.method public c(ILcom/elgato/eyetv/ui/t;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Lcom/elgato/eyetv/ui/ad;->a(ILcom/elgato/eyetv/ui/t;Z)V

    return-void
.end method

.method public d()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    invoke-virtual {v0}, Landroid/support/v4/app/k;->d()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ad;->a:Landroid/support/v4/app/k;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/k;->a(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method
