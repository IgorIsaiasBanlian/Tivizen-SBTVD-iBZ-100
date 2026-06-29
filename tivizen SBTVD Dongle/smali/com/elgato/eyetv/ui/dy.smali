.class public Lcom/elgato/eyetv/ui/dy;
.super Lcom/elgato/eyetv/ui/ch;


# instance fields
.field private l:Lcom/elgato/eyetv/ui/dw;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/elgato/eyetv/ui/dy;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 6

    sget v3, Lcom/elgato/eyetv/n;->contents_popup_stdlist:I

    const/16 v5, 0x50

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/ch;-><init>(Landroid/content/Context;Landroid/view/View;ILandroid/widget/PopupWindow$OnDismissListener;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;I)V
    .locals 6

    sget v3, Lcom/elgato/eyetv/n;->contents_popup_stdlist:I

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/ch;-><init>(Landroid/content/Context;Landroid/view/View;ILandroid/widget/PopupWindow$OnDismissListener;I)V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;Lcom/elgato/eyetv/ui/dx;)V
    .locals 4

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dy;->c:Landroid/content/Context;

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/dy;->b:Landroid/view/View;

    invoke-direct {v2, v3}, Lcom/elgato/eyetv/ui/dz;-><init>(Landroid/view/View;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dy;->l:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dy;->l:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method
