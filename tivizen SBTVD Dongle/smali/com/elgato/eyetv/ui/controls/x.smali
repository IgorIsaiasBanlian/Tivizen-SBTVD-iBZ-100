.class public Lcom/elgato/eyetv/ui/controls/x;
.super Lcom/elgato/eyetv/ui/controls/s;


# instance fields
.field protected a:Landroid/widget/TextView;

.field protected b:Landroid/widget/TextView;

.field protected c:Ljava/lang/String;

.field protected d:Ljava/lang/String;

.field protected n:I


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 6

    sget v5, Lcom/elgato/eyetv/l;->dummy:I

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/x;-><init>(JLjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;I)V
    .locals 7

    sget v1, Lcom/elgato/eyetv/n;->listitem_tiled_location:I

    sget v4, Lcom/elgato/eyetv/m;->icon_right:I

    sget v5, Lcom/elgato/eyetv/m;->icon_left:I

    sget v6, Lcom/elgato/eyetv/m;->confirm:I

    move-object v0, p0

    move-wide v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/s;-><init>(IJIII)V

    iput-object p3, p0, Lcom/elgato/eyetv/ui/controls/x;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/elgato/eyetv/ui/controls/x;->d:Ljava/lang/String;

    iput p5, p0, Lcom/elgato/eyetv/ui/controls/x;->n:I

    sget-object v0, Lcom/elgato/eyetv/ui/controls/y;->b:Lcom/elgato/eyetv/ui/controls/y;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/y;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/x;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 3

    const/4 v2, 0x0

    iput p1, p0, Lcom/elgato/eyetv/ui/controls/x;->n:I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->a:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->a:Landroid/widget/TextView;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/x;->n:I

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    :cond_0
    return-void
.end method

.method public a(Landroid/view/View;)V
    .locals 4

    const/4 v3, 0x0

    sget v0, Lcom/elgato/eyetv/m;->label:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->a:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->value:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/x;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->a:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/x;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->a:Landroid/widget/TextView;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/x;->n:I

    invoke-virtual {v0, v1, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    invoke-static {p1}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->a:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/x;->b:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    return-void
.end method
