.class public Lcom/elgato/eyetv/ui/controls/o;
.super Lcom/elgato/eyetv/ui/controls/m;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field protected c:Ljava/lang/String;

.field protected d:Ljava/lang/String;

.field protected e:I


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->listitem_channel:I

    invoke-direct {p0, v0, p1, p2}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJ)V

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/o;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/elgato/eyetv/ui/controls/o;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/elgato/eyetv/ui/controls/o;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/elgato/eyetv/ui/controls/o;->d:Ljava/lang/String;

    iput p6, p0, Lcom/elgato/eyetv/ui/controls/o;->e:I

    return-void
.end method

.method private a(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    if-nez p2, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private a(Lcom/elgato/eyetv/ui/controls/p;)V
    .locals 5

    const/16 v4, 0x8

    const/4 v3, 0x0

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->c:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/o;->c:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/o;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/o;->d:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/o;->a(Landroid/widget/TextView;Ljava/lang/String;)V

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/o;->e:I

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->b:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/o;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/controls/o;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->e:Landroid/widget/ImageView;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/o;->e:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/o;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/o;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->a:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/p;->e:Landroid/widget/ImageView;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/o;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/p;

    invoke-direct {v2}, Lcom/elgato/eyetv/ui/controls/p;-><init>()V

    sget v1, Lcom/elgato/eyetv/m;->channel_number:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/p;->a:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/m;->title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/p;->b:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/m;->epg1:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/p;->c:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/m;->epg2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/p;->d:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/m;->left_image:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/p;->e:Landroid/widget/ImageView;

    sget v1, Lcom/elgato/eyetv/m;->right_image:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/p;->f:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/elgato/eyetv/ui/controls/o;->a(Lcom/elgato/eyetv/ui/controls/p;)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/p;

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/controls/o;->a(Lcom/elgato/eyetv/ui/controls/p;)V

    move-object v0, p2

    goto :goto_0
.end method
