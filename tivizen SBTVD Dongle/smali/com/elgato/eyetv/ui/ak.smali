.class public Lcom/elgato/eyetv/ui/ak;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SlidingDrawer$OnDrawerCloseListener;
.implements Landroid/widget/SlidingDrawer$OnDrawerOpenListener;
.implements Lcom/elgato/eyetv/ui/controls/n;
.implements Lcom/elgato/eyetv/ui/e;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field protected S:Lcom/elgato/eyetv/ui/dw;

.field protected T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

.field protected U:Landroid/widget/ImageButton;

.field final V:Ljava/util/ArrayList;

.field final W:Ljava/util/ArrayList;

.field protected X:Lcom/elgato/eyetv/a/a;

.field protected Y:Lcom/elgato/eyetv/ui/a;

.field protected Z:Lcom/elgato/eyetv/ui/controls/m;

.field private aa:Lcom/elgato/eyetv/ui/b;

.field private ab:Lcom/elgato/eyetv/ui/controls/v;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_home_mode:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->W:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->ab:Lcom/elgato/eyetv/ui/controls/v;

    return-void
.end method

.method private A()V
    .locals 5

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ak;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    sget v3, Lcom/elgato/eyetv/m;->rel_knownetwork:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/elgato/eyetv/ui/dz;-><init>(Landroid/view/View;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->W:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method

.method private B()Ljava/util/List;
    .locals 6

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v0, v2, :cond_0

    new-instance v2, Lcom/elgato/eyetv/ui/aw;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Network name "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WPA2"

    const-string v5, ""

    invoke-direct {v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/aw;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private I()V
    .locals 6

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->B()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/aw;

    new-instance v2, Lcom/elgato/eyetv/ui/controls/v;

    const-wide/16 v3, 0x0

    iget-object v5, v0, Lcom/elgato/eyetv/ui/aw;->a:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/controls/v;-><init>(JLjava/lang/String;)V

    invoke-virtual {v2, v0}, Lcom/elgato/eyetv/ui/controls/v;->a(Ljava/lang/Object;)V

    invoke-virtual {v2, p0}, Lcom/elgato/eyetv/ui/controls/v;->b(Lcom/elgato/eyetv/ui/controls/n;)V

    sget-object v0, Lcom/elgato/eyetv/ui/controls/w;->a:Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/w;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/elgato/eyetv/ui/controls/v;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/ui/controls/v;

    const-wide/16 v1, 0x2

    sget v3, Lcom/elgato/eyetv/o;->text_other:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/ak;->b(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/ui/controls/v;-><init>(JLjava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/controls/v;->b(Lcom/elgato/eyetv/ui/controls/n;)V

    sget-object v1, Lcom/elgato/eyetv/ui/controls/w;->a:Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/w;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/v;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ak;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    sget v3, Lcom/elgato/eyetv/m;->rel_nearbynetwork:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/elgato/eyetv/ui/dz;-><init>(Landroid/view/View;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->S:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->S:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method

.method private d(Z)V
    .locals 7

    const/16 v6, 0x8

    const/4 v5, 0x0

    sget v0, Lcom/elgato/eyetv/m;->rel_nearbynetwork:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v1

    sget v0, Lcom/elgato/eyetv/m;->rel_knownetwork:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v2

    sget v0, Lcom/elgato/eyetv/m;->subcaption_nearby_networks:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v3

    sget v0, Lcom/elgato/eyetv/m;->subcaption_know_networks:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v4

    sget v0, Lcom/elgato/eyetv/m;->labelHomeModeStatus:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_0

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "Enabled"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->X:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/e;->b(Z)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "Disabled"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->X:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v0, v5}, Lcom/elgato/eyetv/a/e;->b(Z)V

    goto :goto_0
.end method

.method private z()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/m;->rel_knownetwork:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/widget/ListView;)V

    sget v0, Lcom/elgato/eyetv/m;->rel_nearbynetwork:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/widget/ListView;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 2

    if-eqz p3, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(Z)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setState(Z)V

    goto :goto_0
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;Landroid/view/View;)V
    .locals 3

    const/4 v2, 0x0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ak;->Z:Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/aw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    iget-object v2, v0, Lcom/elgato/eyetv/ui/aw;->a:Ljava/lang/String;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/aw;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/elgato/eyetv/ui/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/a;->show()V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v0, v2, v2}, Lcom/elgato/eyetv/ui/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/a;->show()V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/elgato/eyetv/m;->confirm:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->W:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->W:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    iput-object v2, p0, Lcom/elgato/eyetv/ui/ak;->ab:Lcom/elgato/eyetv/ui/controls/v;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->z()V

    goto :goto_0

    :cond_0
    check-cast p1, Lcom/elgato/eyetv/ui/controls/v;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->ab:Lcom/elgato/eyetv/ui/controls/v;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->ab:Lcom/elgato/eyetv/ui/controls/v;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/v;->g()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    sget-object v1, Lcom/elgato/eyetv/ui/controls/w;->b:Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/w;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v1

    if-ne v0, v1, :cond_2

    :cond_1
    sget-object v0, Lcom/elgato/eyetv/ui/controls/w;->c:Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/w;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/elgato/eyetv/ui/controls/v;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    :goto_1
    iput-object p1, p0, Lcom/elgato/eyetv/ui/ak;->ab:Lcom/elgato/eyetv/ui/controls/v;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->ab:Lcom/elgato/eyetv/ui/controls/v;

    sget-object v1, Lcom/elgato/eyetv/ui/controls/w;->b:Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/w;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/v;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->A()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->I()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->z()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    if-nez p2, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Z:Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    new-instance v0, Lcom/elgato/eyetv/ui/aw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/a;->a()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/a;->b()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v3}, Lcom/elgato/eyetv/ui/a;->c()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/elgato/eyetv/ui/aw;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    new-instance v1, Lcom/elgato/eyetv/ui/controls/v;

    const-wide/16 v2, 0x1

    iget-object v0, v0, Lcom/elgato/eyetv/ui/aw;->a:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v0}, Lcom/elgato/eyetv/ui/controls/v;-><init>(JLjava/lang/String;)V

    invoke-virtual {v1, p0}, Lcom/elgato/eyetv/ui/controls/v;->b(Lcom/elgato/eyetv/ui/controls/n;)V

    invoke-virtual {v1, p0}, Lcom/elgato/eyetv/ui/controls/v;->c(Lcom/elgato/eyetv/ui/controls/n;)V

    sget-object v0, Lcom/elgato/eyetv/ui/controls/w;->b:Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/w;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/controls/v;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->W:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->W:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->z()V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Z:Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/aw;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ak;->Z:Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ak;->S:Lcom/elgato/eyetv/ui/dw;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/ak;->V:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ak;->d()Landroid/support/v4/app/g;

    move-result-object v1

    const-class v2, Lcom/elgato/eyetv/ui/HomeModeInfoAct;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ak;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/app/g;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onDrawerClosed()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(Z)V

    return-void
.end method

.method public onDrawerOpened()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/b;->show()V

    return-void
.end method

.method public w()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->X:Lcom/elgato/eyetv/a/a;

    new-instance v0, Lcom/elgato/eyetv/ui/b;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ak;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-direct {v0, v1, p0, v2}, Lcom/elgato/eyetv/ui/b;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/e;Z)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    sget v1, Lcom/elgato/eyetv/o;->dialog_disable_network_caption:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/ak;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    sget v1, Lcom/elgato/eyetv/o;->dialog_disable_network_description:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/ak;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    sget v1, Lcom/elgato/eyetv/o;->dialog_btn_ok:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/ak;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    sget v1, Lcom/elgato/eyetv/o;->dialog_btn_cancel:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/ak;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->a(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->aa:Lcom/elgato/eyetv/ui/b;

    const/16 v1, 0x17c

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/b;->c(I)V

    new-instance v0, Lcom/elgato/eyetv/ui/a;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/ak;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/ui/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->Y:Lcom/elgato/eyetv/ui/a;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/a;->a(Landroid/content/DialogInterface$OnClickListener;)V

    sget v0, Lcom/elgato/eyetv/o;->caption_home_mode:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->a(Ljava/lang/String;)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->f(I)V

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/ak;->f(Z)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->A()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->I()V

    sget v0, Lcom/elgato/eyetv/m;->ipadToggle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/IpadToggle;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    sget v0, Lcom/elgato/eyetv/m;->btn_info:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ak;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ak;->U:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->U:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->X:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/e;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, v3}, Lcom/elgato/eyetv/ui/ak;->d(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0, v3}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setState(Z)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ak;->z()V

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setOnDrawerOpenListener(Landroid/widget/SlidingDrawer$OnDrawerOpenListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setOnDrawerCloseListener(Landroid/widget/SlidingDrawer$OnDrawerCloseListener;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ak;->T:Lcom/elgato/eyetv/ui/controls/IpadToggle;

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->setState(Z)V

    invoke-direct {p0, v2}, Lcom/elgato/eyetv/ui/ak;->d(Z)V

    goto :goto_0
.end method
