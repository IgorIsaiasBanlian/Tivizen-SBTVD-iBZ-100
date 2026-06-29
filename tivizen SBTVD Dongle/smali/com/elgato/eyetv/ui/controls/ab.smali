.class public Lcom/elgato/eyetv/ui/controls/ab;
.super Lcom/elgato/eyetv/ui/controls/ac;


# instance fields
.field protected a:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;IZ)V
    .locals 8

    const/4 v7, 0x0

    if-eqz p4, :cond_0

    sget v1, Lcom/elgato/eyetv/n;->listitem_category_tablet:I

    :goto_0
    int-to-long v2, p1

    if-eqz p4, :cond_1

    move v6, v7

    :goto_1
    move-object v0, p0

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;II)V

    iput-boolean v7, p0, Lcom/elgato/eyetv/ui/controls/ab;->a:Z

    return-void

    :cond_0
    sget v1, Lcom/elgato/eyetv/n;->listitem_category:I

    goto :goto_0

    :cond_1
    sget v6, Lcom/elgato/eyetv/l;->chevron:I

    goto :goto_1
.end method


# virtual methods
.method protected a(Lcom/elgato/eyetv/ui/controls/ad;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/controls/ac;->a(Lcom/elgato/eyetv/ui/controls/ad;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/ab;->b:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/ab;->b:Landroid/widget/TextView;

    instance-of v0, v0, Landroid/widget/CheckedTextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/ab;->b:Landroid/widget/TextView;

    check-cast v0, Landroid/widget/CheckedTextView;

    iget-boolean v1, p0, Lcom/elgato/eyetv/ui/controls/ab;->a:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckedTextView;->setChecked(Z)V

    :cond_0
    return-void
.end method

.method public c(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/controls/ab;->a:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/ab;->b(Z)V

    return-void
.end method
