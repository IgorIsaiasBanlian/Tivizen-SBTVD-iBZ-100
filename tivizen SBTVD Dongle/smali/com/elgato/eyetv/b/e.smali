.class Lcom/elgato/eyetv/b/e;
.super Ljava/lang/Thread;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/b/d;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/b/d;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const/4 v7, 0x0

    new-instance v0, Lb/a/a/c/b;

    const-string v1, "ST:urn:ses-com:device:SatIPServer:1"

    invoke-direct {v0, v1}, Lb/a/a/c/b;-><init>(Ljava/lang/String;)V

    :try_start_0
    iget-object v1, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    new-instance v2, Lb/a/a/c/c;

    iget-object v3, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    iget-object v3, v3, Lcom/elgato/eyetv/b/d;->d:Ljava/net/InetAddress;

    invoke-direct {v2, v3}, Lb/a/a/c/c;-><init>(Ljava/net/InetAddress;)V

    invoke-static {v1, v2}, Lcom/elgato/eyetv/b/d;->a(Lcom/elgato/eyetv/b/d;Lb/a/a/c/c;)Lb/a/a/c/c;

    iget-object v1, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    invoke-static {v1}, Lcom/elgato/eyetv/b/d;->a(Lcom/elgato/eyetv/b/d;)Lb/a/a/c/c;

    move-result-object v1

    invoke-virtual {v0}, Lb/a/a/c/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lb/a/a/c/c;->a(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-nez v7, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/b/e;->isInterrupted()Z

    move-result v7

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    invoke-static {v0}, Lcom/elgato/eyetv/b/d;->a(Lcom/elgato/eyetv/b/d;)Lb/a/a/c/c;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    invoke-static {v0}, Lcom/elgato/eyetv/b/d;->a(Lcom/elgato/eyetv/b/d;)Lb/a/a/c/c;

    move-result-object v0

    invoke-virtual {v0}, Lb/a/a/c/c;->a()Ljava/net/DatagramPacket;

    move-result-object v3

    const-string v0, "LOCATION"

    invoke-static {v3, v0}, Lb/a/a/c/a;->a(Ljava/net/DatagramPacket;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-static {v0}, Lb/a/a/a;->a(Ljava/lang/String;)Lb/a/a/a;

    move-result-object v0

    const-string v2, "SAT>IP server"

    iget-object v5, v0, Lb/a/a/a;->c:Ljava/lang/String;

    iget-object v6, v0, Lb/a/a/a;->f:Ljava/lang/String;

    iget-object v1, v0, Lb/a/a/a;->b:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v2, v0, Lb/a/a/a;->b:Ljava/lang/String;

    :cond_1
    if-nez v7, :cond_2

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x5

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x22a

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_2
    :goto_1
    if-nez v7, :cond_4

    const/16 v0, 0xf

    invoke-static {v0}, Lcom/elgato/eyetv/d/p;->a(I)Z

    move-result v0

    :goto_2
    const/4 v1, 0x1

    if-ne v1, v0, :cond_3

    return-void

    :catch_0
    move-exception v0

    const-string v1, "DiscoveryManager"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    iget-object v0, p0, Lcom/elgato/eyetv/b/e;->a:Lcom/elgato/eyetv/b/d;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/b/d;->a(Lcom/elgato/eyetv/b/d;Lb/a/a/c/c;)Lb/a/a/c/c;

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v1, "DiscoveryManager"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1

    :cond_3
    move v7, v0

    goto :goto_0

    :cond_4
    move v0, v7

    goto :goto_2
.end method
