.class public Lcom/elgato/eyetv/ui/cz;
.super Lcom/elgato/eyetv/ui/ch;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 6

    sget v3, Lcom/elgato/eyetv/n;->contents_popup_scale:I

    const/16 v5, 0x50

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/ch;-><init>(Landroid/content/Context;Landroid/view/View;ILandroid/widget/PopupWindow$OnDismissListener;I)V

    return-void
.end method


# virtual methods
.method public a(IILcom/elgato/eyetv/a/a;)V
    .locals 2

    sget v0, Lcom/elgato/eyetv/n;->titlebar_button:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cz;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lcom/elgato/eyetv/ui/da;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/elgato/eyetv/ui/da;-><init>(Lcom/elgato/eyetv/ui/cz;ILcom/elgato/eyetv/a/a;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cz;->a(Landroid/view/View;)V

    return-void
.end method

.method public h()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cz;->b()V

    return-void
.end method

.method public i()I
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/cz;->c()I

    move-result v0

    return v0
.end method
