.class public Lcom/elgato/eyetv/ui/bs;
.super Landroid/support/v4/app/s;


# instance fields
.field protected a:Lcom/elgato/eyetv/ui/bl;

.field protected b:Lcom/elgato/eyetv/ui/bk;

.field protected c:Lcom/elgato/eyetv/ui/bl;

.field protected d:Lcom/elgato/eyetv/ui/PlayViewActivityPager;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/support/v4/app/k;Lcom/elgato/eyetv/a/a;)V
    .locals 3

    invoke-direct {p0, p2}, Landroid/support/v4/app/s;-><init>(Landroid/support/v4/app/k;)V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bs;->d:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    new-instance v0, Lcom/elgato/eyetv/ui/bl;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bs;->d:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p3}, Lcom/elgato/eyetv/ui/bl;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bs;->a:Lcom/elgato/eyetv/ui/bl;

    new-instance v0, Lcom/elgato/eyetv/ui/bk;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bs;->d:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p3}, Lcom/elgato/eyetv/ui/bk;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    new-instance v0, Lcom/elgato/eyetv/ui/bl;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bs;->d:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, p3}, Lcom/elgato/eyetv/ui/bl;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;ILcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bs;->c:Lcom/elgato/eyetv/ui/bl;

    return-void
.end method


# virtual methods
.method public a(I)Landroid/support/v4/app/Fragment;
    .locals 1

    packed-switch p1, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :pswitch_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->a:Lcom/elgato/eyetv/ui/bl;

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->c:Lcom/elgato/eyetv/ui/bl;

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;Lcom/elgato/eyetv/portablelib/a;)V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->a:Lcom/elgato/eyetv/ui/bl;

    invoke-virtual {v0, p1, v1}, Lcom/elgato/eyetv/ui/bl;->a(Lcom/elgato/eyetv/portablelib/a;Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->c:Lcom/elgato/eyetv/ui/bl;

    invoke-virtual {v0, p2, v1}, Lcom/elgato/eyetv/ui/bl;->a(Lcom/elgato/eyetv/portablelib/a;Z)V

    return-void
.end method

.method public b()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public c()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->a:Lcom/elgato/eyetv/ui/bl;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bl;->w()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->w()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bs;->c:Lcom/elgato/eyetv/ui/bl;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bl;->w()V

    return-void
.end method
