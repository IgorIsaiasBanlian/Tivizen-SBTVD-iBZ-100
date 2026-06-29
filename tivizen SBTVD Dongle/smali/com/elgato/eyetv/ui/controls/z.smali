.class public Lcom/elgato/eyetv/ui/controls/z;
.super Lcom/elgato/eyetv/ui/controls/m;


# instance fields
.field final a:Ljava/lang/String;

.field final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->listitem_recording:I

    invoke-direct {p0, v0, p1, p2}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJ)V

    iput-object p3, p0, Lcom/elgato/eyetv/ui/controls/z;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/elgato/eyetv/ui/controls/z;->b:Ljava/lang/String;

    return-void
.end method

.method private a(Lcom/elgato/eyetv/ui/controls/aa;)V
    .locals 2

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/aa;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/z;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lcom/elgato/eyetv/ui/controls/aa;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/z;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/z;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/aa;

    invoke-direct {v2}, Lcom/elgato/eyetv/ui/controls/aa;-><init>()V

    sget v1, Lcom/elgato/eyetv/m;->title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/aa;->a:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/m;->subtitle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/aa;->b:Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/m;->thumbnail:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v2, Lcom/elgato/eyetv/ui/controls/aa;->c:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-direct {p0, v2}, Lcom/elgato/eyetv/ui/controls/z;->a(Lcom/elgato/eyetv/ui/controls/aa;)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/aa;

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/controls/z;->a(Lcom/elgato/eyetv/ui/controls/aa;)V

    move-object v0, p2

    goto :goto_0
.end method
