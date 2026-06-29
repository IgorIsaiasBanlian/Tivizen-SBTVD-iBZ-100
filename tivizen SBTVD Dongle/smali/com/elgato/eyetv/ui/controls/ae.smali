.class public Lcom/elgato/eyetv/ui/controls/ae;
.super Lcom/elgato/eyetv/ui/controls/ac;


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->listitem_tiled:I

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;II)V
    .locals 7

    sget v1, Lcom/elgato/eyetv/n;->listitem_tiled:I

    move-object v0, p0

    move-wide v2, p1

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/ac;-><init>(IJLjava/lang/String;II)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    invoke-super {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/controls/ac;->a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method
