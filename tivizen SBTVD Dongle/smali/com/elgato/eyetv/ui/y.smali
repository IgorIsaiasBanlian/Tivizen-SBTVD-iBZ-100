.class public Lcom/elgato/eyetv/ui/y;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field private S:Lcom/elgato/eyetv/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_stdlist:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private z()V
    .locals 10

    const/4 v9, 0x0

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x0

    sget v3, Lcom/elgato/eyetv/l;->chevron:I

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->details_name:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/y;->b(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    iget-object v7, v7, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x1

    sget v3, Lcom/elgato/eyetv/l;->chevron:I

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->details_city:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/y;->b(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    iget-object v7, v7, Lcom/elgato/eyetv/d;->b:Ljava/lang/String;

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x2

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v3, Lcom/elgato/eyetv/o;->details_created:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/y;->b(I)Ljava/lang/String;

    move-result-object v6

    iget-object v3, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    iget-object v7, v3, Lcom/elgato/eyetv/d;->c:Ljava/lang/String;

    move v3, v9

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x3

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v3, Lcom/elgato/eyetv/o;->details_modified:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/y;->b(I)Ljava/lang/String;

    move-result-object v6

    iget-object v3, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    iget-object v7, v3, Lcom/elgato/eyetv/d;->d:Ljava/lang/String;

    move v3, v9

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x4

    sget v3, Lcom/elgato/eyetv/l;->chevron:I

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->details_channels:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/y;->b(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    invoke-virtual {v7}, Lcom/elgato/eyetv/d;->a()Z

    move-result v7

    if-eqz v7, :cond_0

    const-string v7, ""

    :goto_0
    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/y;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v8}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void

    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ""

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    iget-object v9, v9, Lcom/elgato/eyetv/d;->e:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v9}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    const-class v0, Lcom/elgato/eyetv/ui/av;

    invoke-virtual {p0, v0, v3}, Lcom/elgato/eyetv/ui/y;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_2
    const-class v0, Lcom/elgato/eyetv/ui/w;

    invoke-virtual {p0, v0, v3}, Lcom/elgato/eyetv/ui/y;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    invoke-virtual {v0}, Lcom/elgato/eyetv/d;->a()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "Caption"

    iget-object v2, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    iget-object v2, v2, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "BackCaption"

    sget v2, Lcom/elgato/eyetv/o;->caption_details:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/y;->b(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "IsSupportedRemove"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-class v1, Lcom/elgato/eyetv/ui/dh;

    invoke-virtual {p0, v1, v3, v0}, Lcom/elgato/eyetv/ui/y;->a(Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method public w()V
    .locals 4

    sget v0, Lcom/elgato/eyetv/o;->caption_details:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/y;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->settings_channels_location:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/y;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/y;->f(Z)V

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/y;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/y;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-static {}, Lcom/elgato/eyetv/e;->l()Lcom/elgato/eyetv/d;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/y;->S:Lcom/elgato/eyetv/d;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/y;->z()V

    return-void
.end method
