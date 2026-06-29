.class public Lcom/elgato/eyetv/ui/controls/q;
.super Lcom/elgato/eyetv/ui/controls/m;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:I


# direct methods
.method public constructor <init>(JILjava/lang/String;)V
    .locals 4

    sget v0, Lcom/elgato/eyetv/n;->listitem_channel_popup:I

    invoke-direct {p0, v0, p1, p2}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJ)V

    const-string v0, "%d %s"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    long-to-int v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p4, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/q;->a:Ljava/lang/String;

    iput p3, p0, Lcom/elgato/eyetv/ui/controls/q;->b:I

    return-void
.end method

.method private a(Lcom/elgato/eyetv/ui/controls/r;)V
    .locals 2

    iget-object v1, p1, Lcom/elgato/eyetv/ui/controls/r;->a:Landroid/widget/ImageView;

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/q;->b:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/r;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/q;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    iget v0, p0, Lcom/elgato/eyetv/ui/controls/q;->b:I

    goto :goto_0
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/q;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/r;

    invoke-direct {v2}, Lcom/elgato/eyetv/ui/controls/r;-><init>()V

    sget v1, Lcom/elgato/eyetv/m;->channel_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/r;->a:Landroid/widget/ImageView;

    sget v1, Lcom/elgato/eyetv/m;->title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/r;->b:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/elgato/eyetv/ui/controls/q;->a(Lcom/elgato/eyetv/ui/controls/r;)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/r;

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/controls/q;->a(Lcom/elgato/eyetv/ui/controls/r;)V

    move-object v0, p2

    goto :goto_0
.end method
