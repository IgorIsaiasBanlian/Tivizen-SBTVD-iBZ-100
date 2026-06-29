.class public Lcom/elgato/eyetv/e;
.super Ljava/lang/Object;


# static fields
.field private static a:Z

.field private static b:Landroid/content/Context;

.field private static c:Ljava/util/Vector;

.field private static d:Lcom/elgato/eyetv/a/a;

.field private static e:Landroid/os/Handler;

.field private static f:Lcom/elgato/eyetv/b/b;

.field private static g:Lcom/elgato/eyetv/ui/p;

.field private static h:Ljava/lang/Object;

.field private static i:Lcom/elgato/eyetv/portablelib/ChannelList;

.field private static j:Lcom/elgato/eyetv/portablelib/a;

.field private static k:Lcom/elgato/eyetv/portablelib/a;

.field private static l:Lcom/elgato/eyetv/d;

.field private static m:Lcom/elgato/eyetv/r;

.field private static n:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    sput-boolean v2, Lcom/elgato/eyetv/e;->a:Z

    sput-object v1, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sput-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    sput-object v1, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/elgato/eyetv/e;->e:Landroid/os/Handler;

    new-instance v0, Lcom/elgato/eyetv/b/b;

    invoke-direct {v0}, Lcom/elgato/eyetv/b/b;-><init>()V

    sput-object v0, Lcom/elgato/eyetv/e;->f:Lcom/elgato/eyetv/b/b;

    sput-object v1, Lcom/elgato/eyetv/e;->g:Lcom/elgato/eyetv/ui/p;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/elgato/eyetv/e;->h:Ljava/lang/Object;

    sput-object v1, Lcom/elgato/eyetv/e;->i:Lcom/elgato/eyetv/portablelib/ChannelList;

    sput-object v1, Lcom/elgato/eyetv/e;->j:Lcom/elgato/eyetv/portablelib/a;

    sput-object v1, Lcom/elgato/eyetv/e;->k:Lcom/elgato/eyetv/portablelib/a;

    sput-object v1, Lcom/elgato/eyetv/e;->l:Lcom/elgato/eyetv/d;

    sput-object v1, Lcom/elgato/eyetv/e;->m:Lcom/elgato/eyetv/r;

    sput-boolean v2, Lcom/elgato/eyetv/e;->n:Z

    const-string v0, "iconv"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "portable"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/app/Activity;)V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    sget-object v0, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/elgato/eyetv/a;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/elgato/eyetv/a;->a()V

    invoke-static {p0}, Lcom/elgato/eyetv/d/k;->b(Landroid/app/Activity;)V

    sget-object v0, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/elgato/eyetv/c/a;->a(Landroid/content/Context;)V

    sget-object v0, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/elgato/eyetv/c/a;->c(Landroid/content/Context;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/elgato/eyetv/e;->a:Z

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->f:Lcom/elgato/eyetv/b/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/b;->c()V

    sget-object v0, Lcom/elgato/eyetv/e;->f:Lcom/elgato/eyetv/b/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/b;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/e;->b()V

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    sget-object v0, Lcom/elgato/eyetv/e;->f:Lcom/elgato/eyetv/b/b;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/b/b;->a(Landroid/content/Context;)V

    goto :goto_0
.end method

.method public static a(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/e;->g()Z

    if-eqz p1, :cond_0

    invoke-virtual {p1, p0}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Globals"

    const-string v1, "Failed to create generic device"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/elgato/eyetv/e;->g()Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    sput-object p1, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    goto :goto_0
.end method

.method public static a(Lcom/elgato/eyetv/d;)V
    .locals 0

    sput-object p0, Lcom/elgato/eyetv/e;->l:Lcom/elgato/eyetv/d;

    return-void
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/ChannelList;)V
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->i:Lcom/elgato/eyetv/portablelib/ChannelList;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/e;->i:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->c()V

    :cond_0
    sput-object p0, Lcom/elgato/eyetv/e;->i:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-void
.end method

.method public static a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 0

    sput-object p0, Lcom/elgato/eyetv/e;->j:Lcom/elgato/eyetv/portablelib/a;

    return-void
.end method

.method public static a(Lcom/elgato/eyetv/r;)V
    .locals 0

    sput-object p0, Lcom/elgato/eyetv/e;->m:Lcom/elgato/eyetv/r;

    return-void
.end method

.method public static a(Lcom/elgato/eyetv/ui/p;)V
    .locals 2

    sget-object v1, Lcom/elgato/eyetv/e;->h:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sput-object p0, Lcom/elgato/eyetv/e;->g:Lcom/elgato/eyetv/ui/p;

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static a(Z)V
    .locals 1

    const/4 v0, 0x1

    if-ne v0, p0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/e;->f:Lcom/elgato/eyetv/b/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/b;->b()V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/elgato/eyetv/e;->f:Lcom/elgato/eyetv/b/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/b;->a()V

    goto :goto_0
.end method

.method public static a()Z
    .locals 1

    sget-boolean v0, Lcom/elgato/eyetv/e;->a:Z

    return v0
.end method

.method public static a(Lcom/elgato/eyetv/a/a;)Z
    .locals 7

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p0, :cond_0

    :goto_0
    return v2

    :cond_0
    sget-object v4, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    monitor-enter v4

    move v3, v2

    :goto_1
    :try_start_0
    sget-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_6

    sget-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v0, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/a/a;)Z

    move-result v0

    if-eqz v0, :cond_4

    move v0, v1

    :goto_2
    if-nez v0, :cond_3

    sget-object v3, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v3, p0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->M()V

    sget-object v3, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    invoke-static {v3, p0}, Lcom/elgato/eyetv/e;->b(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)Z

    move-result v3

    if-ne v1, v3, :cond_1

    sget-object v5, Lcom/elgato/eyetv/e;->b:Landroid/content/Context;

    invoke-static {v5, p0}, Lcom/elgato/eyetv/e;->a(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V

    :cond_1
    sget-object v5, Lcom/elgato/eyetv/e;->h:Ljava/lang/Object;

    monitor-enter v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v6, Lcom/elgato/eyetv/e;->g:Lcom/elgato/eyetv/ui/p;

    if-eqz v6, :cond_2

    sget-object v6, Lcom/elgato/eyetv/e;->g:Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v6, v3}, Lcom/elgato/eyetv/ui/p;->b(Z)V

    :cond_2
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v0, :cond_5

    move v0, v1

    :goto_3
    move v2, v0

    goto :goto_0

    :cond_4
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :catchall_1
    move-exception v0

    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :cond_5
    move v0, v2

    goto :goto_3

    :cond_6
    move v0, v2

    goto :goto_2
.end method

.method public static b()V
    .locals 10

    const/4 v9, 0x2

    const/4 v8, 0x3

    const/16 v7, 0x50

    invoke-static {}, Lcom/elgato/eyetv/portablelib/b;->TransponderFilesPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x4

    const-string v2, "File Player Device"

    const-string v3, "---"

    const/4 v4, 0x0

    const-string v5, ""

    const-string v6, ""

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    :cond_0
    sget-boolean v0, Lcom/elgato/eyetv/a;->o:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/a;->h()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const-string v2, "Fake 192.168.178.151"

    const-string v3, "192.168.178.151"

    const-string v5, ""

    const-string v6, ""

    move v1, v8

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const-string v2, "Fake 192.168.190.34"

    const-string v3, "192.168.190.34"

    const-string v5, ""

    const-string v6, ""

    move v1, v8

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const-string v2, "Fake 192.168.190.48"

    const-string v3, "192.168.190.48"

    const-string v5, ""

    const-string v6, ""

    move v1, v8

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const-string v2, "AP 192.168.16.30"

    const-string v3, "192.168.16.30"

    const-string v5, ""

    const-string v6, ""

    move v1, v9

    move v4, v7

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    new-instance v0, Lcom/elgato/eyetv/a/a;

    const-string v2, "Tivizen Zug 178.21"

    const-string v3, "192.168.178.21"

    const/16 v4, 0x26df

    const-string v5, ""

    const-string v6, ""

    move v1, v9

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/a/a;)Z

    goto :goto_0
.end method

.method public static b(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/elgato/eyetv/e;->e:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->c()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;)Z

    :cond_0
    return-void
.end method

.method public static b(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 0

    sput-object p0, Lcom/elgato/eyetv/e;->k:Lcom/elgato/eyetv/portablelib/a;

    return-void
.end method

.method public static b(Z)V
    .locals 0

    sput-boolean p0, Lcom/elgato/eyetv/e;->n:Z

    return-void
.end method

.method private static b(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)Z
    .locals 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    sget-object v2, Lcom/elgato/eyetv/c/a;->e:Lcom/elgato/eyetv/c/g;

    invoke-virtual {v2}, Lcom/elgato/eyetv/c/g;->a()Lcom/elgato/eyetv/a/a;

    move-result-object v2

    if-nez v2, :cond_2

    sget-object v0, Lcom/elgato/eyetv/c/a;->e:Lcom/elgato/eyetv/c/g;

    invoke-virtual {v0, p0, p1}, Lcom/elgato/eyetv/c/g;->a(Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V

    move v0, v1

    goto :goto_0

    :cond_2
    invoke-virtual {v2, p1}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/a/a;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public static b(Lcom/elgato/eyetv/a/a;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->b()Z

    sget-object v2, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    monitor-enter v2

    :try_start_0
    sget-object v3, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v3, p0}, Ljava/util/Vector;->remove(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v2, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    if-ne v2, p0, :cond_1

    move v0, v1

    :cond_1
    if-ne v1, v0, :cond_2

    invoke-static {}, Lcom/elgato/eyetv/e;->g()Z

    :cond_2
    sget-object v2, Lcom/elgato/eyetv/e;->h:Ljava/lang/Object;

    monitor-enter v2

    :try_start_1
    sget-object v3, Lcom/elgato/eyetv/e;->g:Lcom/elgato/eyetv/ui/p;

    if-eqz v3, :cond_3

    sget-object v3, Lcom/elgato/eyetv/e;->g:Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v3, v0}, Lcom/elgato/eyetv/ui/p;->c(Z)V

    :cond_3
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public static c()Ljava/util/Vector;
    .locals 4

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    sget-object v2, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    monitor-enter v2

    const/4 v0, 0x0

    :goto_0
    :try_start_0
    sget-object v3, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v3

    if-ge v0, v3, :cond_0

    sget-object v3, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v3, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    monitor-exit v2

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static d()I
    .locals 2

    sget-object v1, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    monitor-exit v1

    return v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static e()V
    .locals 3

    sget-object v2, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    monitor-enter v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    :try_start_0
    sget-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->N()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v1, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    monitor-enter v1

    :try_start_1
    sget-object v0, Lcom/elgato/eyetv/e;->c:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public static f()Lcom/elgato/eyetv/a/a;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    return-object v0
.end method

.method public static g()Z
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->b()Z

    const/4 v0, 0x0

    sput-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static h()V
    .locals 4

    sget-object v0, Lcom/elgato/eyetv/e;->e:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    sget-object v0, Lcom/elgato/eyetv/e;->e:Landroid/os/Handler;

    new-instance v1, Lcom/elgato/eyetv/f;

    invoke-direct {v1}, Lcom/elgato/eyetv/f;-><init>()V

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static i()Lcom/elgato/eyetv/portablelib/ChannelList;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->i:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-object v0
.end method

.method public static j()Lcom/elgato/eyetv/portablelib/a;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->j:Lcom/elgato/eyetv/portablelib/a;

    return-object v0
.end method

.method public static k()Lcom/elgato/eyetv/portablelib/a;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->k:Lcom/elgato/eyetv/portablelib/a;

    return-object v0
.end method

.method public static l()Lcom/elgato/eyetv/d;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->l:Lcom/elgato/eyetv/d;

    return-object v0
.end method

.method public static m()Lcom/elgato/eyetv/r;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->m:Lcom/elgato/eyetv/r;

    return-object v0
.end method

.method public static n()Z
    .locals 1

    sget-boolean v0, Lcom/elgato/eyetv/e;->n:Z

    return v0
.end method

.method static synthetic o()Lcom/elgato/eyetv/portablelib/ChannelList;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->i:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-object v0
.end method

.method static synthetic p()Lcom/elgato/eyetv/a/a;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/e;->d:Lcom/elgato/eyetv/a/a;

    return-object v0
.end method
