.class public Lcom/elgato/eyetv/ui/controls/e;
.super Lcom/elgato/eyetv/ui/controls/s;


# instance fields
.field protected final a:Ljava/lang/String;

.field protected b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 7

    sget v1, Lcom/elgato/eyetv/n;->listitem_tiled_motive_channel:I

    sget v4, Lcom/elgato/eyetv/m;->band:I

    sget v5, Lcom/elgato/eyetv/m;->remove:I

    sget v6, Lcom/elgato/eyetv/m;->confirm:I

    move-object v0, p0

    move-wide v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/s;-><init>(IJIII)V

    const-string v0, "%d  %s"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/e;->a:Ljava/lang/String;

    sget-object v0, Lcom/elgato/eyetv/ui/controls/f;->b:Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/f;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/e;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 2

    sget v0, Lcom/elgato/eyetv/m;->title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/e;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/e;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    return-void
.end method
