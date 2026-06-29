.class public Lcom/elgato/eyetv/ui/controls/af;
.super Lcom/elgato/eyetv/ui/controls/m;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    sget v0, Lcom/elgato/eyetv/n;->listitem_text_with_icons:I

    const-wide/16 v1, -0x1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJLjava/lang/String;)V

    return-void
.end method

.method private a(Lcom/elgato/eyetv/ui/controls/ag;)V
    .locals 2

    invoke-static {p1}, Lcom/elgato/eyetv/ui/controls/ag;->a(Lcom/elgato/eyetv/ui/controls/ag;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/af;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Lcom/elgato/eyetv/ui/controls/ag;->a(Lcom/elgato/eyetv/ui/controls/ag;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/af;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    invoke-static {p1}, Lcom/elgato/eyetv/ui/controls/ag;->a(Lcom/elgato/eyetv/ui/controls/ag;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/af;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/ag;

    invoke-direct {v2}, Lcom/elgato/eyetv/ui/controls/ag;-><init>()V

    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v2, v1}, Lcom/elgato/eyetv/ui/controls/ag;->a(Lcom/elgato/eyetv/ui/controls/ag;Landroid/widget/TextView;)Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/elgato/eyetv/ui/controls/af;->a(Lcom/elgato/eyetv/ui/controls/ag;)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/ag;

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/controls/af;->a(Lcom/elgato/eyetv/ui/controls/ag;)V

    move-object v0, p2

    goto :goto_0
.end method
