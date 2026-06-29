.class public Lcom/elgato/eyetv/ui/bf;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    const/4 v0, 0x0

    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    iget-object v1, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v1, v1, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->g()Lcom/elgato/eyetv/portablelib/swig/g;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "PlayViewActivityPager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InUseInformation: getDeviceInUse() -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->b()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "PlayViewActivityPager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InUseInformation: getDeviceInUseByUs() -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->c()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    int-to-long v2, v0

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->d()Lcom/elgato/eyetv/portablelib/swig/l;

    move-result-object v4

    invoke-virtual {v4}, Lcom/elgato/eyetv/portablelib/swig/l;->b()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    const-string v2, "PlayViewActivityPager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InUseInformation: device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " getClientName() -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->d()Lcom/elgato/eyetv/portablelib/swig/l;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/elgato/eyetv/portablelib/swig/l;->a(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "PlayViewActivityPager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InUseInformation: device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " getCanBeStolen() -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->e()Lcom/elgato/eyetv/portablelib/swig/a;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/elgato/eyetv/portablelib/swig/a;->a(I)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "PlayViewActivityPager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InUseInformation: device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " getInUse() -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->f()Lcom/elgato/eyetv/portablelib/swig/a;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/elgato/eyetv/portablelib/swig/a;->a(I)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "PlayViewActivityPager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "InUseInformation: device "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " getInUseByUs() -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->g()Lcom/elgato/eyetv/portablelib/swig/a;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/elgato/eyetv/portablelib/swig/a;->a(I)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->m:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->E()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/swig/g;->c()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-static {}, Lcom/elgato/eyetv/e;->j()Lcom/elgato/eyetv/portablelib/a;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->c(Lcom/elgato/eyetv/portablelib/a;)V

    goto/16 :goto_0

    :cond_2
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->a(Lcom/elgato/eyetv/portablelib/swig/g;)V

    goto/16 :goto_0

    :pswitch_1
    const/4 v1, 0x1

    iget v2, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bf;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    iget-object v1, v1, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->s:Lcom/elgato/eyetv/ui/bk;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/bk;->e(Z)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x4001
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
