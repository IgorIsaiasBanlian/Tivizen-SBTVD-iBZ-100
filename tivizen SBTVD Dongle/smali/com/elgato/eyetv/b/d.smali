.class public Lcom/elgato/eyetv/b/d;
.super Ljava/lang/Thread;


# instance fields
.field protected a:Landroid/content/Context;

.field protected b:Lcom/elgato/eyetv/b/f;

.field protected c:Lcom/elgato/eyetv/b/a;

.field d:Ljava/net/InetAddress;

.field final synthetic e:Lcom/elgato/eyetv/b/b;

.field private f:Lb/a/a/c/c;

.field private g:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/b/b;Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/elgato/eyetv/b/d;->e:Lcom/elgato/eyetv/b/b;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->f:Lb/a/a/c/c;

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->d:Ljava/net/InetAddress;

    iput-object p2, p0, Lcom/elgato/eyetv/b/d;->a:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/b/d;)Lb/a/a/c/c;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->f:Lb/a/a/c/c;

    return-object v0
.end method

.method static synthetic a(Lcom/elgato/eyetv/b/d;Lb/a/a/c/c;)Lb/a/a/c/c;
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/b/d;->f:Lb/a/a/c/c;

    return-object p1
.end method


# virtual methods
.method protected a()V
    .locals 7

    const/4 v3, 0x1

    new-instance v0, Lcom/elgato/eyetv/b/f;

    invoke-direct {v0}, Lcom/elgato/eyetv/b/f;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    iget-object v1, p0, Lcom/elgato/eyetv/b/d;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/b/f;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/f;->b()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "DiscoveryManager"

    const-string v1, "WiFiManager not initialized"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/f;->c()Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->d:Ljava/net/InetAddress;

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->d:Ljava/net/InetAddress;

    if-nez v0, :cond_2

    const-string v0, "DiscoveryManager"

    const-string v1, "IP address not available. Use localhost"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->d:Ljava/net/InetAddress;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    sget-boolean v0, Lcom/elgato/eyetv/a;->l:Z

    if-eqz v0, :cond_4

    new-instance v0, Lcom/elgato/eyetv/b/a;

    iget-object v1, p0, Lcom/elgato/eyetv/b/d;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/b/a;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/b/f;)V

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/a;->a()Z

    move-result v0

    if-ne v3, v0, :cond_4

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/a;->c()Z

    move-result v0

    if-ne v3, v0, :cond_4

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/f;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_3

    const-string v2, "Tivizen 192.168.16.30"

    :cond_3
    new-instance v0, Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x2

    const-string v3, "192.168.16.30"

    const/16 v4, 0x50

    const-string v5, ""

    const-string v6, ""

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    :cond_4
    sget-boolean v0, Lcom/elgato/eyetv/a;->k:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/elgato/eyetv/b/e;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/b/e;-><init>(Lcom/elgato/eyetv/b/d;)V

    iput-object v0, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "DiscoveryManager"

    const-string v2, "IP address of localhost not available"

    invoke-static {v1, v2}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "DiscoveryManager"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method protected b()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/a;->b()V

    iput-object v2, p0, Lcom/elgato/eyetv/b/d;->c:Lcom/elgato/eyetv/b/a;

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->f:Lb/a/a/c/c;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->f:Lb/a/a/c/c;

    invoke-virtual {v0}, Lb/a/a/c/c;->b()V

    iput-object v2, p0, Lcom/elgato/eyetv/b/d;->f:Lb/a/a/c/c;

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    const/16 v1, 0x7d0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/p;->a(Ljava/lang/Thread;I)V

    iput-object v2, p0, Lcom/elgato/eyetv/b/d;->g:Ljava/lang/Thread;

    :cond_2
    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/f;->a()V

    iput-object v2, p0, Lcom/elgato/eyetv/b/d;->b:Lcom/elgato/eyetv/b/f;

    :cond_3
    iput-object v2, p0, Lcom/elgato/eyetv/b/d;->d:Ljava/net/InetAddress;

    return-void
.end method

.method public run()V
    .locals 7

    const-wide/16 v5, 0x2710

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/d;->a()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long v1, v0, v5

    :cond_0
    const/4 v0, 0x0

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/e;->d()I

    move-result v0

    if-gtz v0, :cond_3

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-gez v0, :cond_2

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/d;->b()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/d;->a()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, v5

    move-wide v1, v0

    :cond_2
    :goto_0
    const/16 v0, 0xf

    invoke-static {v0}, Lcom/elgato/eyetv/d/p;->a(I)Z

    move-result v0

    const/4 v3, 0x1

    if-ne v3, v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/d;->b()V

    return-void

    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, v5

    move-wide v1, v0

    goto :goto_0
.end method
