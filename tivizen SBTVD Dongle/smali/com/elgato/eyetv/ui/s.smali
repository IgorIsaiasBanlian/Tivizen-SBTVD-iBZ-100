.class Lcom/elgato/eyetv/ui/s;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/p;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/p;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/s;->a:Lcom/elgato/eyetv/ui/p;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/p;Lcom/elgato/eyetv/ui/q;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/s;-><init>(Lcom/elgato/eyetv/ui/p;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v4, 0x0

    invoke-static {p1}, Lcom/elgato/eyetv/d/i;->c(Landroid/content/Context;)Z

    move-result v2

    iget-object v3, p0, Lcom/elgato/eyetv/ui/s;->a:Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v3, v2}, Lcom/elgato/eyetv/ui/p;->f(Z)V

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/s;->a:Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/p;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Landroid/content/Context;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Z)V

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/elgato/eyetv/a/a;->F()Z

    move-result v2

    if-eqz v2, :cond_2

    :goto_1
    if-ne v1, v0, :cond_0

    invoke-static {}, Lcom/elgato/eyetv/e;->g()Z

    invoke-static {v4}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/ChannelList;)V

    invoke-static {v4}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/a;)V

    invoke-static {v4}, Lcom/elgato/eyetv/e;->b(Lcom/elgato/eyetv/portablelib/a;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->e()V

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1
.end method
