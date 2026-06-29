.class public Lcom/elgato/eyetv/ui/ee;
.super Lcom/elgato/eyetv/ui/ch;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 6

    sget v3, Lcom/elgato/eyetv/n;->contents_popup_volume:I

    const/16 v5, 0x50

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/ch;-><init>(Landroid/content/Context;Landroid/view/View;ILandroid/widget/PopupWindow$OnDismissListener;I)V

    return-void
.end method
