.class public Lcom/elgato/eyetv/ui/controls/ac;
.super Lcom/elgato/eyetv/ui/controls/m;


# instance fields
.field protected b:Landroid/widget/TextView;

.field protected c:I

.field protected d:I


# direct methods
.method public constructor <init>(IJLjava/lang/String;)V
    .locals 7

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-wide v2, p2

    move-object v4, p4

    move v6, v5

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;II)V

    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;II)V
    .locals 1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJLjava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/ac;->b:Landroid/widget/TextView;

    iput p5, p0, Lcom/elgato/eyetv/ui/controls/ac;->c:I

    iput p6, p0, Lcom/elgato/eyetv/ui/controls/ac;->d:I

    return-void
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/ac;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/ad;

    invoke-direct {v2}, Lcom/elgato/eyetv/ui/controls/ad;-><init>()V

    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/ad;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/controls/ac;->a(Lcom/elgato/eyetv/ui/controls/ad;)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/ad;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/ac;->a(Lcom/elgato/eyetv/ui/controls/ad;)V

    move-object v0, p2

    goto :goto_0
.end method

.method public a(I)V
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/ac;->d:I

    if-ne p1, v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iput p1, p0, Lcom/elgato/eyetv/ui/controls/ac;->d:I

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/ac;->b(Z)V

    goto :goto_0
.end method

.method protected a(Lcom/elgato/eyetv/ui/controls/ad;)V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/ad;->a:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/ac;->b:Landroid/widget/TextView;

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/ad;->a:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/ac;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/ad;->a:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/ac;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/ad;->a:Landroid/widget/TextView;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/ac;->c:I

    iget v2, p0, Lcom/elgato/eyetv/ui/controls/ac;->d:I

    invoke-virtual {v0, v1, v3, v2, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    return-void
.end method
