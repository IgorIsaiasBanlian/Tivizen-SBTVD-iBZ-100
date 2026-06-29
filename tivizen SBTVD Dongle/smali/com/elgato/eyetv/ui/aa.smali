.class public Lcom/elgato/eyetv/ui/aa;
.super Lcom/elgato/eyetv/ui/t;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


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

.method private A()Ljava/lang/String;
    .locals 2

    const-string v0, ""

    iget-object v1, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    iget-object v1, v1, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/e;->c()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    :goto_0
    return-object v0

    :sswitch_0
    sget v0, Lcom/elgato/eyetv/o;->sleep_timer_5_minutes:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_1
    sget v0, Lcom/elgato/eyetv/o;->sleep_timer_10_minutes:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_2
    sget v0, Lcom/elgato/eyetv/o;->sleep_timer_30_minutes:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_3
    sget v0, Lcom/elgato/eyetv/o;->sleep_timer_never:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_3
        0x5 -> :sswitch_0
        0xa -> :sswitch_1
        0x1e -> :sswitch_2
    .end sparse-switch
.end method

.method private B()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aa;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/g;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private z()V
    .locals 14

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    sget v1, Lcom/elgato/eyetv/o;->misc_charging:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/e;->d()Lcom/elgato/eyetv/a/f;

    move-result-object v11

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x0

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->settings_device_wifi_name:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/aa;->B()Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v5, 0x1

    sget v7, Lcom/elgato/eyetv/l;->chevron:I

    sget v8, Lcom/elgato/eyetv/m;->label:I

    sget v9, Lcom/elgato/eyetv/m;->value:I

    sget v0, Lcom/elgato/eyetv/o;->settings_device_wifi_security:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aa;->d()Landroid/support/v4/app/g;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/elgato/eyetv/a/f;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v5, 0x2

    sget v7, Lcom/elgato/eyetv/l;->chevron:I

    sget v8, Lcom/elgato/eyetv/m;->label:I

    sget v9, Lcom/elgato/eyetv/m;->value:I

    sget v0, Lcom/elgato/eyetv/o;->settings_device_wifi_sleep_timer:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/aa;->A()Ljava/lang/String;

    move-result-object v11

    invoke-direct/range {v4 .. v11}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v5, 0x3

    sget v7, Lcom/elgato/eyetv/l;->chevron:I

    sget v8, Lcom/elgato/eyetv/m;->label:I

    sget v9, Lcom/elgato/eyetv/m;->value:I

    sget v0, Lcom/elgato/eyetv/o;->settings_device_wifi_usb_mode:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v10

    iget-object v0, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    iget-object v0, v0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/e;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v11, "On"

    :goto_0
    invoke-direct/range {v4 .. v11}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x4

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->settings_device_wifi_battery:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x5

    sget v3, Lcom/elgato/eyetv/l;->chevron:I

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->settings_device_wifi_home_mode:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    iget-object v7, v7, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    invoke-virtual {v7}, Lcom/elgato/eyetv/a/e;->b()Z

    move-result v7

    if-eqz v7, :cond_1

    const-string v7, "On"

    :goto_1
    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/controls/g;

    const-wide/16 v1, 0x6

    sget v3, Lcom/elgato/eyetv/l;->chevron:I

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    sget v6, Lcom/elgato/eyetv/o;->caption_device_info:I

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    invoke-direct/range {v0 .. v7}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aa;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/aa;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/aa;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0, v13}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void

    :cond_0
    const-string v11, "Off"

    goto/16 :goto_0

    :cond_1
    const-string v7, "Off"

    goto :goto_1
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/aa;->d()Landroid/support/v4/app/g;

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

    new-instance v3, Lcom/elgato/eyetv/ui/ab;

    invoke-direct {v3, p0}, Lcom/elgato/eyetv/ui/ab;-><init>(Lcom/elgato/eyetv/ui/aa;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    sget v1, Lcom/elgato/eyetv/l;->icon:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setIcon(I)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    const-class v0, Lcom/elgato/eyetv/ui/ef;

    const-class v1, Lcom/elgato/eyetv/ui/WiFiSecurityFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/aa;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_2
    const-class v0, Lcom/elgato/eyetv/ui/dc;

    const-class v1, Lcom/elgato/eyetv/ui/SelectSleepTimerFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/aa;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_3
    const-class v0, Lcom/elgato/eyetv/ui/ed;

    const-class v1, Lcom/elgato/eyetv/ui/UsbModeFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/aa;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_4
    const-class v0, Lcom/elgato/eyetv/ui/ak;

    const-class v1, Lcom/elgato/eyetv/ui/HomeModeFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/aa;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :pswitch_5
    const-class v0, Lcom/elgato/eyetv/ui/z;

    const-class v1, Lcom/elgato/eyetv/ui/DeviceInfoFragmentAct;

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/aa;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public k()V
    .locals 0

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->k()V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/aa;->z()V

    return-void
.end method

.method public w()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/e;->f()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/aa;->S:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/o;->caption_device_settings:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/aa;->b(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->a(Ljava/lang/String;)V

    sget v0, Lcom/elgato/eyetv/o;->caption_settings:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/aa;->f(Z)V

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/aa;->z()V

    return-void
.end method
