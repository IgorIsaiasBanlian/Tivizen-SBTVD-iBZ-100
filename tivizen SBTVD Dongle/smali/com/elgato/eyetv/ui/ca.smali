.class Lcom/elgato/eyetv/ui/ca;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/bv;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/bv;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ca;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ca;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/ca;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v1, v1, Lcom/elgato/eyetv/ui/bv;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->g(Z)Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->b(Lcom/elgato/eyetv/portablelib/a;)V

    return-void
.end method
