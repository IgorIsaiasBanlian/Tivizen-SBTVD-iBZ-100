.class Lcom/elgato/eyetv/ui/dt;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Landroid/widget/Button;

.field final synthetic b:Lcom/elgato/eyetv/ui/SplashScreen;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/SplashScreen;Landroid/widget/Button;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/dt;->a:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dt;->a:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    new-instance v0, Lcom/elgato/eyetv/ui/du;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/ui/du;-><init>(Lcom/elgato/eyetv/ui/dt;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/16 v1, 0x7d0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/p;->a(Ljava/lang/Thread;I)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    iget v0, v0, Lcom/elgato/eyetv/ui/SplashScreen;->m:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    sget v2, Lcom/elgato/eyetv/o;->msg_sent_failure:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/SplashScreen;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/SplashScreen;->finish()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    sget v2, Lcom/elgato/eyetv/o;->msg_sent_success:I

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/SplashScreen;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method
