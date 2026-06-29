.class public Lcom/elgato/eyetv/ui/dg;
.super Lcom/elgato/eyetv/ui/ch;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 6

    sget v3, Lcom/elgato/eyetv/n;->contents_popup_settings:I

    const/16 v5, 0x50

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/ch;-><init>(Landroid/content/Context;Landroid/view/View;ILandroid/widget/PopupWindow$OnDismissListener;I)V

    return-void
.end method


# virtual methods
.method public a(ILjava/util/List;Lcom/elgato/eyetv/ui/dx;ZZ)V
    .locals 5

    sget v0, Lcom/elgato/eyetv/n;->playview_section_setting:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dg;->a(I)Landroid/view/View;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dg;->c:Landroid/content/Context;

    new-instance v3, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v3, v2}, Lcom/elgato/eyetv/ui/dz;-><init>(Landroid/view/View;)V

    sget v4, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v3, v4, p3}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    sget v0, Lcom/elgato/eyetv/m;->caption:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    if-eqz p4, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    if-eqz p5, :cond_2

    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    sget v0, Lcom/elgato/eyetv/m;->text:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/l;->listitem_corner2:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/dg;->a(Landroid/view/View;)V

    return-void

    :cond_2
    const/4 v1, 0x0

    goto :goto_0
.end method
