.class public Lcom/elgato/eyetv/ui/controls/i;
.super Lcom/elgato/eyetv/ui/controls/s;


# instance fields
.field protected a:Landroid/widget/TextView;

.field protected b:Landroid/widget/TextView;

.field protected final c:Ljava/lang/String;

.field protected final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 7

    sget v1, Lcom/elgato/eyetv/n;->listitem_tiled_location:I

    sget v4, Lcom/elgato/eyetv/m;->icon_right:I

    sget v5, Lcom/elgato/eyetv/m;->icon_left:I

    sget v6, Lcom/elgato/eyetv/m;->confirm:I

    move-object v0, p0

    move-wide v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/s;-><init>(IJIII)V

    iput-object p3, p0, Lcom/elgato/eyetv/ui/controls/i;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/elgato/eyetv/ui/controls/i;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 3

    sget v0, Lcom/elgato/eyetv/m;->label:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->a:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->value:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->b:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->a:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/i;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->b:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/i;->d()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/i;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->a:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/i;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->a:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/i;->b:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/view/View;)Landroid/view/View;

    return-void
.end method
