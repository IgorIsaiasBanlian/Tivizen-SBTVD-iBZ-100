.class Lcom/elgato/eyetv/a/c;
.super Ljava/lang/Thread;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/a/a;

.field private b:Lcom/elgato/eyetv/a/a;

.field private c:Ljava/net/Inet4Address;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/a/a;Lcom/elgato/eyetv/a/a;Ljava/net/Inet4Address;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/a/c;->a:Lcom/elgato/eyetv/a/a;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p2, p0, Lcom/elgato/eyetv/a/c;->b:Lcom/elgato/eyetv/a/a;

    iput-object p3, p0, Lcom/elgato/eyetv/a/c;->c:Ljava/net/Inet4Address;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const/4 v9, 0x0

    const/4 v8, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/c;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_3

    const-wide/16 v4, 0x64

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v4, v0, v4

    if-gez v4, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/a/c;->c:Ljava/net/Inet4Address;

    if-eqz v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/elgato/eyetv/a/c;->c:Ljava/net/Inet4Address;

    const/16 v1, 0x7d0

    invoke-virtual {v0, v1}, Ljava/net/Inet4Address;->isReachable(I)Z

    move-result v0

    if-ne v8, v0, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result-wide v2

    :cond_1
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    add-long/2addr v0, v4

    :cond_2
    const-wide/16 v4, 0x3a98

    add-long/2addr v4, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    const-string v0, "EyeTVDevice"

    const-string v1, "PING TIMEOUT for device %s -> release"

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, p0, Lcom/elgato/eyetv/a/c;->b:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v3}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v9

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/a/c;->b:Lcom/elgato/eyetv/a/a;

    invoke-static {v0}, Lcom/elgato/eyetv/a/a;->d(Lcom/elgato/eyetv/a/a;)V

    iget-object v0, p0, Lcom/elgato/eyetv/a/c;->b:Lcom/elgato/eyetv/a/a;

    invoke-static {v0}, Lcom/elgato/eyetv/e;->b(Lcom/elgato/eyetv/a/a;)Z

    :cond_3
    :goto_1
    return-void

    :catch_0
    move-exception v0

    const-string v1, "EyeTVDevice"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_1

    :cond_4
    :try_start_2
    const-string v0, "EyeTVDevice"

    const-string v1, "PING FAILURE for device %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/elgato/eyetv/a/c;->b:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v6}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    const-string v1, "EyeTVDevice"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method
