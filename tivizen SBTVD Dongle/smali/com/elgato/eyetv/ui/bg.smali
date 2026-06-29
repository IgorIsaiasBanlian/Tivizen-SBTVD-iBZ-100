.class public Lcom/elgato/eyetv/ui/bg;
.super Ljava/lang/Object;


# instance fields
.field protected final a:Landroid/view/View;

.field protected b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

.field protected c:Lcom/elgato/eyetv/a/a;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bg;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iput-object p3, p0, Lcom/elgato/eyetv/ui/bg;->c:Lcom/elgato/eyetv/a/a;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/bg;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method protected a(I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bg;->a:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public a()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bg;->a:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected b(I)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bg;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bg;->a:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public c()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bg;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
