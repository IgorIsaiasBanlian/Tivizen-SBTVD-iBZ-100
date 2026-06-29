.class Lcom/elgato/eyetv/ui/bd;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bd;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bd;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-boolean v0, v0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->n:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bd;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->l()V

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bd;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-static {}, Lcom/elgato/eyetv/e;->k()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->c(Lcom/elgato/eyetv/portablelib/a;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bd;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->x()V

    return-void
.end method
