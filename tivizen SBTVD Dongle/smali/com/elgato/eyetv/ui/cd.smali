.class Lcom/elgato/eyetv/ui/cd;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/bv;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/bv;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cd;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cd;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->w()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cd;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->u()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cd;->a:Lcom/elgato/eyetv/ui/bv;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/bv;->a(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cd;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/bv;->g(Lcom/elgato/eyetv/ui/bv;)Lcom/elgato/eyetv/ui/ee;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, -0xa

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/ee;->a(II)V

    return-void
.end method
