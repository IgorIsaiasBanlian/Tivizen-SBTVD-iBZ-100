.class public Lcom/elgato/eyetv/ui/controls/g;
.super Lcom/elgato/eyetv/ui/controls/m;


# instance fields
.field protected b:Ljava/lang/String;

.field protected c:Ljava/lang/String;

.field protected d:I

.field protected e:I

.field protected f:I


# direct methods
.method public constructor <init>(JIIILjava/lang/String;Ljava/lang/String;)V
    .locals 9

    const/4 v8, 0x1

    move-object v0, p0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(JIIILjava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->listitem_tiled_info:I

    invoke-direct {p0, v0, p1, p2}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJ)V

    iput p3, p0, Lcom/elgato/eyetv/ui/controls/g;->d:I

    iput p4, p0, Lcom/elgato/eyetv/ui/controls/g;->e:I

    iput p5, p0, Lcom/elgato/eyetv/ui/controls/g;->f:I

    iput-object p6, p0, Lcom/elgato/eyetv/ui/controls/g;->b:Ljava/lang/String;

    iput-object p7, p0, Lcom/elgato/eyetv/ui/controls/g;->c:Ljava/lang/String;

    invoke-virtual {p0, p8}, Lcom/elgato/eyetv/ui/controls/g;->a(Z)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/g;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/h;

    invoke-direct {v2}, Lcom/elgato/eyetv/ui/controls/h;-><init>()V

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/g;->e:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/h;->a:Landroid/widget/TextView;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/g;->f:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/h;->b:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/controls/g;->a(Lcom/elgato/eyetv/ui/controls/h;)V

    :goto_0
    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/h;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/g;->a(Lcom/elgato/eyetv/ui/controls/h;)V

    move-object v0, p2

    goto :goto_0
.end method

.method protected a(Lcom/elgato/eyetv/ui/controls/h;)V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/h;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/g;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/h;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/h;->a:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/g;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/h;->b:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/g;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/h;->b:Landroid/widget/TextView;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/g;->d:I

    invoke-virtual {v0, v2, v2, v1, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    return-void
.end method
