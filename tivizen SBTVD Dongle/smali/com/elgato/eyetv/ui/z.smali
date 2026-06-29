.class public Lcom/elgato/eyetv/ui/z;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field protected S:Lcom/elgato/eyetv/a/a;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_stdlist:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private z()V
    .locals 18

    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->f()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->e()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->d()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v2}, Lcom/elgato/eyetv/a/a;->E()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v1, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v2, 0x2

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/m;->label:I

    sget v6, Lcom/elgato/eyetv/m;->value:I

    sget v7, Lcom/elgato/eyetv/o;->device_info_tuner_types:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v1 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/m;->label:I

    sget v6, Lcom/elgato/eyetv/m;->value:I

    sget v7, Lcom/elgato/eyetv/o;->device_info_manufacturer:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v8}, Lcom/elgato/eyetv/a/a;->A()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v1 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v2, 0x1

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/m;->label:I

    sget v6, Lcom/elgato/eyetv/m;->value:I

    sget v7, Lcom/elgato/eyetv/o;->device_info_model:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v8}, Lcom/elgato/eyetv/a/a;->B()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v1 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v2, 0x3

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/m;->label:I

    sget v6, Lcom/elgato/eyetv/m;->value:I

    sget v7, Lcom/elgato/eyetv/o;->device_info_ip_address:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v8}, Lcom/elgato/eyetv/a/a;->z()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v1 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    new-instance v1, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual/range {p0 .. p0}, Lcom/elgato/eyetv/ui/z;->d()Landroid/support/v4/app/g;

    move-result-object v2

    new-instance v3, Lcom/elgato/eyetv/ui/dz;

    move-object/from16 v0, p0

    invoke-direct {v3, v0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v4, Lcom/elgato/eyetv/m;->stdlist:I

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    move-object/from16 v0, p0

    iput-object v1, v0, Lcom/elgato/eyetv/ui/z;->N:Lcom/elgato/eyetv/ui/dw;

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/elgato/eyetv/ui/z;->N:Lcom/elgato/eyetv/ui/dw;

    move-object/from16 v0, v17

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void

    :cond_0
    new-instance v9, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    sget v13, Lcom/elgato/eyetv/m;->label:I

    sget v14, Lcom/elgato/eyetv/m;->value:I

    sget v2, Lcom/elgato/eyetv/o;->device_info_firmware_version:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct/range {v9 .. v16}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v9, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v10, 0x1

    const/4 v12, 0x0

    sget v13, Lcom/elgato/eyetv/m;->label:I

    sget v14, Lcom/elgato/eyetv/m;->value:I

    sget v2, Lcom/elgato/eyetv/o;->device_info_serial_no:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v1

    invoke-direct/range {v9 .. v16}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v2, 0x2

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/m;->label:I

    sget v6, Lcom/elgato/eyetv/m;->value:I

    sget v7, Lcom/elgato/eyetv/o;->device_info_tuner_types:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v1 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v2, 0x3

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/m;->label:I

    sget v6, Lcom/elgato/eyetv/m;->value:I

    sget v7, Lcom/elgato/eyetv/o;->device_info_ip_address:I

    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v8}, Lcom/elgato/eyetv/a/a;->z()Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v1 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method


# virtual methods
.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/z;->z()V

    return-void
.end method

.method public w()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/o;->caption_device_info:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/z;->a(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/z;->f(Z)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->D()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/elgato/eyetv/a;->g:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/z;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/z;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/z;->b(Ljava/lang/String;)V

    :goto_0
    invoke-direct {p0}, Lcom/elgato/eyetv/ui/z;->z()V

    return-void

    :cond_0
    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/z;->f(I)V

    goto :goto_0
.end method
