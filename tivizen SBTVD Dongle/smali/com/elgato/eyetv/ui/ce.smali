.class Lcom/elgato/eyetv/ui/ce;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/bv;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/bv;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/bv;->h(Lcom/elgato/eyetv/ui/bv;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/bv;->i(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/cz;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/cz;->i()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/bv;->i(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/cz;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, -0xa

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/cz;->a(II)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/ce;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    goto :goto_0
.end method
