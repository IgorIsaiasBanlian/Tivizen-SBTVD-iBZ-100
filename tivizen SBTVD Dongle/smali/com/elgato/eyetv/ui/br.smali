.class Lcom/elgato/eyetv/ui/br;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/v4/view/ai;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/PlayViewPager;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/PlayViewPager;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0, p1}, Lcom/elgato/eyetv/ui/PlayViewPager;->a(Lcom/elgato/eyetv/ui/PlayViewPager;I)I

    return-void
.end method

.method public a(IFI)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, -0x1

    if-nez p1, :cond_3

    const v1, 0x3f6b851f    # 0.92f

    cmpg-float v1, p2, v1

    if-gez v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/PlayViewPager;->a(Lcom/elgato/eyetv/ui/PlayViewPager;)I

    move-result v1

    if-eq v1, v0, :cond_2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v1, v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;I)I

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/PlayViewPager;->a(Lcom/elgato/eyetv/ui/PlayViewPager;)I

    move-result v1

    packed-switch v1, :pswitch_data_0

    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v1

    iget-object v1, v1, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/bv;->a(Lcom/elgato/eyetv/portablelib/a;)V

    :cond_2
    return-void

    :cond_3
    if-ne p1, v0, :cond_4

    const v1, 0x3da3d70a    # 0.08f

    cmpl-float v1, p2, v1

    if-lez v1, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->q()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    goto :goto_1

    :pswitch_1
    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/e;->j()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    goto :goto_1

    :pswitch_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    goto :goto_1

    :cond_4
    move v0, v1

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public b(I)V
    .locals 5

    const/4 v2, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;I)I

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->p()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v0

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/bk;->e(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v0

    iget-object v0, v0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v0

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->G()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u()V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v0

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bk;->H()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->d(Lcom/elgato/eyetv/ui/PlayViewPager;)I

    move-result v3

    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    if-eq v3, v1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v4

    if-nez v3, :cond_2

    move v0, v1

    :goto_1
    invoke-virtual {v4, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->g(Z)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v0

    iget-object v3, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v3}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v3

    iget-object v3, v3, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v3, v0, v1}, Lcom/elgato/eyetv/ui/bk;->a(Lcom/elgato/eyetv/portablelib/a;Z)V

    iget-object v3, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v3}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v3

    iget-object v3, v3, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v3, v2}, Lcom/elgato/eyetv/ui/bk;->f(Z)V

    iget-object v3, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v3}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v3

    iget-object v3, v3, Lcom/elgato/eyetv/ui/bs;->b:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v3}, Lcom/elgato/eyetv/ui/bk;->y()V

    iget-object v3, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-virtual {v3, v1, v2}, Lcom/elgato/eyetv/ui/PlayViewPager;->a(IZ)V

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    if-eq v0, v1, :cond_1

    invoke-static {v0}, Lcom/elgato/eyetv/e;->b(Lcom/elgato/eyetv/portablelib/a;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/PlayViewPager;->c(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/bs;

    move-result-object v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v2}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->q()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v2

    iget-object v3, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v3}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->r()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/elgato/eyetv/ui/bs;->a(Lcom/elgato/eyetv/portablelib/a;Lcom/elgato/eyetv/portablelib/a;)V

    :cond_1
    iget-object v1, p0, Lcom/elgato/eyetv/ui/br;->a:Lcom/elgato/eyetv/ui/PlayViewPager;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/PlayViewPager;->b(Lcom/elgato/eyetv/ui/PlayViewPager;)Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->a(Lcom/elgato/eyetv/portablelib/a;I)V

    goto/16 :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
