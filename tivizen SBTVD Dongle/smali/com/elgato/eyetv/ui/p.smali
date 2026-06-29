.class public abstract Lcom/elgato/eyetv/ui/p;
.super Landroid/support/v4/app/g;


# instance fields
.field private m:Z

.field private n:Lcom/elgato/eyetv/ui/r;

.field private o:Lcom/elgato/eyetv/ui/s;

.field private final p:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/support/v4/app/g;-><init>()V

    new-instance v0, Lcom/elgato/eyetv/ui/r;

    invoke-direct {v0, p0, v1}, Lcom/elgato/eyetv/ui/r;-><init>(Lcom/elgato/eyetv/ui/p;Lcom/elgato/eyetv/ui/q;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/p;->n:Lcom/elgato/eyetv/ui/r;

    new-instance v0, Lcom/elgato/eyetv/ui/s;

    invoke-direct {v0, p0, v1}, Lcom/elgato/eyetv/ui/s;-><init>(Lcom/elgato/eyetv/ui/p;Lcom/elgato/eyetv/ui/q;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/p;->o:Lcom/elgato/eyetv/ui/s;

    new-instance v0, Lcom/elgato/eyetv/ui/q;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/ui/q;-><init>(Lcom/elgato/eyetv/ui/p;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/p;->p:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public a(ZZ)V
    .locals 1

    const/4 v0, 0x1

    if-ne v0, p2, :cond_0

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/p;->m:Z

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/elgato/eyetv/d/a;->a(Landroid/view/Window;Z)V

    return-void
.end method

.method public b(I)V
    .locals 1

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/p;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method public final b(Z)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/p;->p:Landroid/os/Handler;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/p;->p:Landroid/os/Handler;

    const/16 v4, 0x3001

    if-ne v0, p1, :cond_0

    :goto_0
    invoke-virtual {v3, v4, v0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public final c(Z)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/p;->p:Landroid/os/Handler;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/p;->p:Landroid/os/Handler;

    const/16 v4, 0x3002

    if-ne v0, p1, :cond_0

    :goto_0
    invoke-virtual {v3, v4, v0, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public d(Z)V
    .locals 0

    return-void
.end method

.method protected e()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public e(Z)V
    .locals 0

    return-void
.end method

.method public f()Lcom/elgato/eyetv/ui/ad;
    .locals 1

    invoke-static {p0}, Lcom/elgato/eyetv/ui/ad;->a(Landroid/support/v4/app/g;)Lcom/elgato/eyetv/ui/ad;

    move-result-object v0

    return-object v0
.end method

.method public f(Z)V
    .locals 0

    return-void
.end method

.method public finish()V
    .locals 0

    invoke-super {p0}, Landroid/support/v4/app/g;->finish()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->h()V

    return-void
.end method

.method protected g()V
    .locals 0

    return-void
.end method

.method protected h()V
    .locals 0

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/support/v4/app/g;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->a()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/elgato/eyetv/e;->a(Landroid/app/Activity;)V

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->g()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/p;->m:Z

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->e()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/p;->b(I)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lcom/elgato/eyetv/ui/p;->a(ZZ)V

    invoke-static {v1}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/ui/p;)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Z)V

    invoke-static {}, Lcom/elgato/eyetv/e;->h()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/p;->p:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/p;->o:Lcom/elgato/eyetv/ui/s;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/p;->n:Lcom/elgato/eyetv/ui/r;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-super {p0}, Landroid/support/v4/app/g;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 4

    invoke-super {p0}, Landroid/support/v4/app/g;->onResume()V

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/p;->m:Z

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/p;->a(ZZ)V

    invoke-static {p0}, Lcom/elgato/eyetv/e;->b(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/ui/p;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/p;->n:Lcom/elgato/eyetv/ui/r;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.media.VOLUME_CHANGED_ACTION"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/p;->o:Lcom/elgato/eyetv/ui/s;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.net.wifi.STATE_CHANGE"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/p;->o:Lcom/elgato/eyetv/ui/s;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method
