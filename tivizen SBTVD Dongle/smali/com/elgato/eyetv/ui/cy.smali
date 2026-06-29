.class Lcom/elgato/eyetv/ui/cy;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/cx;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/cx;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/cx;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->J()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/cx;->a(Lcom/elgato/eyetv/ui/cx;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/cx;->z()V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/cx;->b(Lcom/elgato/eyetv/ui/cx;)Landroid/widget/ProgressBar;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/cx;->b(Lcom/elgato/eyetv/ui/cx;)Landroid/widget/ProgressBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getMax()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/elgato/eyetv/ui/cx;->a(Lcom/elgato/eyetv/ui/cx;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cy;->a:Lcom/elgato/eyetv/ui/cx;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/cx;->c(Lcom/elgato/eyetv/ui/cx;)V

    goto :goto_0
.end method
