.class public Lcom/elgato/eyetv/ui/dw;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field protected a:Landroid/content/Context;

.field protected b:I

.field protected c:Lcom/elgato/eyetv/ui/dz;

.field protected d:Lcom/elgato/eyetv/ui/dx;

.field private e:Lcom/elgato/eyetv/ui/al;

.field private f:Landroid/widget/ListView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dw;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/dw;->c:Lcom/elgato/eyetv/ui/dz;

    iput p3, p0, Lcom/elgato/eyetv/ui/dw;->b:I

    iput-object p4, p0, Lcom/elgato/eyetv/ui/dw;->d:Lcom/elgato/eyetv/ui/dx;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 0

    return-void
.end method

.method public a(I)V
    .locals 2

    new-instance v0, Lcom/elgato/eyetv/ui/controls/af;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dw;->a:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/ui/controls/af;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dw;->a(Lcom/elgato/eyetv/ui/controls/m;)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/al;)V
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/dw;->b:I

    invoke-virtual {p0, p1, v0}, Lcom/elgato/eyetv/ui/dw;->a(Lcom/elgato/eyetv/ui/al;I)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/ui/al;I)V
    .locals 4

    const/4 v2, 0x0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/dw;->b(Lcom/elgato/eyetv/ui/al;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dw;->b()Landroid/widget/ListView;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/dw;->c:Lcom/elgato/eyetv/ui/dz;

    invoke-virtual {v0, p2}, Lcom/elgato/eyetv/ui/dz;->a(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    :goto_1
    return-void

    :cond_0
    move v1, v2

    goto :goto_0

    :cond_1
    instance-of v3, v0, Landroid/widget/ListView;

    if-eqz v3, :cond_3

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dw;->f:Landroid/widget/ListView;

    :goto_2
    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dw;->a()V

    :cond_2
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dw;->b()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dw;->b()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dw;->b()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    goto :goto_1

    :cond_3
    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dw;->f:Landroid/widget/ListView;

    goto :goto_2
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/elgato/eyetv/ui/controls/m;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dw;->a([Lcom/elgato/eyetv/ui/controls/m;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/elgato/eyetv/ui/controls/af;

    invoke-direct {v0, p1}, Lcom/elgato/eyetv/ui/controls/af;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dw;->a(Lcom/elgato/eyetv/ui/controls/m;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/elgato/eyetv/ui/controls/m;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dw;->a([Lcom/elgato/eyetv/ui/controls/m;)V

    return-void
.end method

.method public a([Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 2

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/dw;->b([Lcom/elgato/eyetv/ui/controls/m;)Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    iget v1, p0, Lcom/elgato/eyetv/ui/dw;->b:I

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Lcom/elgato/eyetv/ui/al;I)V

    return-void
.end method

.method public b()Landroid/widget/ListView;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dw;->f:Landroid/widget/ListView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->b(Landroid/widget/ListView;)Landroid/widget/ListView;

    move-result-object v0

    return-object v0
.end method

.method protected b([Lcom/elgato/eyetv/ui/controls/m;)Lcom/elgato/eyetv/ui/al;
    .locals 2

    new-instance v0, Lcom/elgato/eyetv/ui/al;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dw;->a:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/elgato/eyetv/ui/al;-><init>(Landroid/content/Context;[Lcom/elgato/eyetv/ui/controls/m;)V

    return-object v0
.end method

.method public b(Lcom/elgato/eyetv/ui/al;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dw;->e:Lcom/elgato/eyetv/ui/al;

    return-void
.end method

.method public c()Lcom/elgato/eyetv/ui/al;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dw;->e:Lcom/elgato/eyetv/ui/al;

    return-object v0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dw;->d:Lcom/elgato/eyetv/ui/dx;

    if-eqz v0, :cond_0

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/m;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dw;->d:Lcom/elgato/eyetv/ui/dx;

    invoke-interface {v1, v0}, Lcom/elgato/eyetv/ui/dx;->a(Lcom/elgato/eyetv/ui/controls/m;)V

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/m;->f()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/m;->b(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dw;->e:Lcom/elgato/eyetv/ui/al;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
