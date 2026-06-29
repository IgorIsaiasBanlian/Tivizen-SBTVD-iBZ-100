.class public Lcom/elgato/eyetv/ui/dd;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field protected N:Lcom/elgato/eyetv/ui/dw;

.field protected S:Lcom/elgato/eyetv/ui/dw;

.field protected T:Lcom/elgato/eyetv/ui/dw;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_settings:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method

.method private A()V
    .locals 12

    const/16 v1, 0x8

    const/4 v8, 0x1

    const/4 v7, 0x0

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v9

    invoke-static {}, Lcom/elgato/eyetv/a;->i()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/elgato/eyetv/a;->j()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Lcom/elgato/eyetv/a/a;->F()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_0
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/elgato/eyetv/e;->i()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    if-nez v0, :cond_2

    move v1, v7

    :goto_0
    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x5

    sget v4, Lcom/elgato/eyetv/o;->settings_channel_sort:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "%d %s"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v6, v7

    sget v11, Lcom/elgato/eyetv/o;->details_channels:I

    invoke-virtual {p0, v11}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v6, v8

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    if-eqz v9, :cond_3

    if-lez v1, :cond_3

    move v6, v8

    :goto_1
    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x6

    sget v1, Lcom/elgato/eyetv/o;->settings_channels_scan:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    if-eqz v9, :cond_4

    move v6, v8

    :goto_2
    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Lcom/elgato/eyetv/a;->f:Z

    if-eqz v0, :cond_1

    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x7

    sget v1, Lcom/elgato/eyetv/o;->settings_channels_location:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    if-eqz v9, :cond_5

    move v6, v8

    :goto_3
    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->channels_info:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dd;->T:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dd;->T:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v10}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    :goto_4
    return-void

    :cond_2
    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v0

    move v1, v0

    goto :goto_0

    :cond_3
    move v6, v7

    goto :goto_1

    :cond_4
    move v6, v7

    goto :goto_2

    :cond_5
    move v6, v7

    goto :goto_3

    :cond_6
    sget v0, Lcom/elgato/eyetv/m;->channels_subtitle:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->d(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    sget v0, Lcom/elgato/eyetv/m;->channels_info:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->d(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4
.end method

.method private B()V
    .locals 8

    const/4 v4, 0x0

    const/4 v6, 0x1

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->app_settings_list:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dd;->S:Lcom/elgato/eyetv/ui/dw;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    sget-boolean v0, Lcom/elgato/eyetv/a;->a:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c/h;->a()I

    move-result v0

    const-string v1, "%.1f"

    new-array v2, v6, [Ljava/lang/Object;

    int-to-float v0, v0

    const/high16 v3, 0x44800000    # 1024.0f

    div-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/o;->settings_app_timeshift_buf_size_mbytes:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x2

    sget v1, Lcom/elgato/eyetv/o;->settings_app_timeshift_buffer:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    sget-boolean v0, Lcom/elgato/eyetv/a;->b:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/elgato/eyetv/c/a;->c:Lcom/elgato/eyetv/c/e;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c/e;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Lcom/elgato/eyetv/o;->on:I

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v5

    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x3

    sget v1, Lcom/elgato/eyetv/o;->settings_app_play_in_bg:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x4

    sget v1, Lcom/elgato/eyetv/o;->settings_app_about:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dd;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v7}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void

    :cond_2
    sget v0, Lcom/elgato/eyetv/o;->off:I

    goto :goto_0
.end method

.method private I()V
    .locals 2

    sget v0, Lcom/elgato/eyetv/m;->app_settings_list:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->d(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/widget/ListView;)V

    sget v0, Lcom/elgato/eyetv/m;->device_list:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->d(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/widget/ListView;)V

    sget v0, Lcom/elgato/eyetv/m;->channels_info:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->d(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->a(Landroid/widget/ListView;)V

    return-void
.end method

.method private z()V
    .locals 10

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v6

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/elgato/eyetv/a/a;->D()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/elgato/eyetv/a;->g:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/elgato/eyetv/o;->caption_device_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    if-eqz v6, :cond_2

    move v6, v7

    :goto_1
    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    new-instance v0, Lcom/elgato/eyetv/ui/df;

    const-wide/16 v2, 0x1

    sget v1, Lcom/elgato/eyetv/o;->settings_select_device:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-static {}, Lcom/elgato/eyetv/e;->d()I

    move-result v1

    if-lez v1, :cond_3

    move v6, v7

    :goto_2
    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/df;-><init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->device_list:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/dd;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dd;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v9}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void

    :cond_1
    sget v0, Lcom/elgato/eyetv/o;->caption_device_info:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->b(I)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    :cond_2
    move v6, v8

    goto :goto_1

    :cond_3
    move v6, v8

    goto :goto_2
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const-string v1, "Not implemented"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    const-string v1, "Please, be a patient! This feature will be implemented soon."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    const-string v2, "OK"

    new-instance v3, Lcom/elgato/eyetv/ui/de;

    invoke-direct {v3, p0}, Lcom/elgato/eyetv/ui/de;-><init>(Lcom/elgato/eyetv/ui/dd;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    sget v1, Lcom/elgato/eyetv/l;->icon:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setIcon(I)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->D()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/elgato/eyetv/a;->g:Z

    if-eqz v0, :cond_1

    const-class v0, Lcom/elgato/eyetv/ui/aa;

    const-class v1, Lcom/elgato/eyetv/ui/DeviceSettingsFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_1
    const-class v0, Lcom/elgato/eyetv/ui/z;

    const-class v1, Lcom/elgato/eyetv/ui/DeviceInfoFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_1
    const-class v0, Lcom/elgato/eyetv/ui/db;

    const-class v1, Lcom/elgato/eyetv/ui/SelectDeviceFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-class v1, Lcom/elgato/eyetv/ui/AppInfoAct;

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_3
    const-class v0, Lcom/elgato/eyetv/ui/dh;

    const-class v1, Lcom/elgato/eyetv/ui/SortChannelsFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_4
    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-class v1, Lcom/elgato/eyetv/ui/AutoscanFragmentAct;

    invoke-static {v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;Ljava/lang/Class;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-string v1, "Device not selected"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :pswitch_5
    const-class v0, Lcom/elgato/eyetv/ui/an;

    const-class v1, Lcom/elgato/eyetv/ui/LocationFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_6
    const-class v0, Lcom/elgato/eyetv/ui/eb;

    const-class v1, Lcom/elgato/eyetv/ui/TimeShiftBufferFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_7
    const-class v0, Lcom/elgato/eyetv/ui/ba;

    const-class v1, Lcom/elgato/eyetv/ui/PlayAudioInBackgroundFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/dd;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_6
        :pswitch_7
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public e(Z)V
    .locals 0

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/dd;->h(Z)V

    return-void
.end method

.method public h(Z)V
    .locals 0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->w()V

    goto :goto_0
.end method

.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dd;->w()V

    return-void
.end method

.method public w()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->e(I)V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/dd;->f(Z)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/dd;->z()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/dd;->A()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/dd;->B()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/dd;->I()V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
