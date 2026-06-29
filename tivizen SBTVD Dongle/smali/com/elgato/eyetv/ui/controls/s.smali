.class public abstract Lcom/elgato/eyetv/ui/controls/s;
.super Lcom/elgato/eyetv/ui/controls/m;


# instance fields
.field private a:Landroid/widget/LinearLayout;

.field private b:Lcom/elgato/eyetv/ui/controls/t;

.field protected final e:Lcom/elgato/eyetv/ui/controls/u;

.field protected final f:Lcom/elgato/eyetv/ui/controls/u;

.field protected final g:Lcom/elgato/eyetv/ui/controls/u;

.field protected h:Landroid/widget/ImageView;

.field protected i:Landroid/widget/ImageView;

.field protected j:Landroid/widget/Button;

.field protected k:I

.field protected l:I

.field protected m:I


# direct methods
.method public constructor <init>(IJIII)V
    .locals 3

    const/4 v2, 0x1

    invoke-direct {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/controls/m;-><init>(IJ)V

    new-instance v0, Lcom/elgato/eyetv/ui/controls/u;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/elgato/eyetv/ui/controls/u;-><init>(Lcom/elgato/eyetv/ui/controls/s;Z)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->e:Lcom/elgato/eyetv/ui/controls/u;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/u;

    invoke-direct {v0, p0, v2}, Lcom/elgato/eyetv/ui/controls/u;-><init>(Lcom/elgato/eyetv/ui/controls/s;Z)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->f:Lcom/elgato/eyetv/ui/controls/u;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/u;

    invoke-direct {v0, p0, v2}, Lcom/elgato/eyetv/ui/controls/u;-><init>(Lcom/elgato/eyetv/ui/controls/s;Z)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->g:Lcom/elgato/eyetv/ui/controls/u;

    iput p4, p0, Lcom/elgato/eyetv/ui/controls/s;->k:I

    iput p5, p0, Lcom/elgato/eyetv/ui/controls/s;->l:I

    iput p6, p0, Lcom/elgato/eyetv/ui/controls/s;->m:I

    return-void
.end method

.method private a(Landroid/view/View;I)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq v0, p2, :cond_0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/s;->a()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/s;->k:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->h:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/s;->l:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->i:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    iget v1, p0, Lcom/elgato/eyetv/ui/controls/s;->m:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->j:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->h:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->e:Lcom/elgato/eyetv/ui/controls/u;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->i:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->f:Lcom/elgato/eyetv/ui/controls/u;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->j:Landroid/widget/Button;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->g:Lcom/elgato/eyetv/ui/controls/u;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/s;->a(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->i:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->b:Lcom/elgato/eyetv/ui/controls/t;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/t;->d()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->h:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->b:Lcom/elgato/eyetv/ui/controls/t;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/t;->a()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/s;->a(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->i:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->b:Lcom/elgato/eyetv/ui/controls/t;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/t;->b()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/s;->a(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->j:Landroid/widget/Button;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/s;->b:Lcom/elgato/eyetv/ui/controls/t;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/t;->c()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/s;->a(Landroid/view/View;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->a:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public abstract a(Landroid/view/View;)V
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/n;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->e:Lcom/elgato/eyetv/ui/controls/u;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/controls/u;->a(Lcom/elgato/eyetv/ui/controls/n;)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/t;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/s;->b:Lcom/elgato/eyetv/ui/controls/t;

    return-void
.end method

.method public b(Lcom/elgato/eyetv/ui/controls/n;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->f:Lcom/elgato/eyetv/ui/controls/u;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/controls/u;->a(Lcom/elgato/eyetv/ui/controls/n;)V

    return-void
.end method

.method public c(Lcom/elgato/eyetv/ui/controls/n;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->g:Lcom/elgato/eyetv/ui/controls/u;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/controls/u;->a(Lcom/elgato/eyetv/ui/controls/n;)V

    return-void
.end method

.method public g()Lcom/elgato/eyetv/ui/controls/t;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/s;->b:Lcom/elgato/eyetv/ui/controls/t;

    return-object v0
.end method
