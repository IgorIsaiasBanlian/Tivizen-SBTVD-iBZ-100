.class public Lcom/elgato/eyetv/ui/h;
.super Lcom/elgato/eyetv/ui/t;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_appinfo:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method


# virtual methods
.method public w()V
    .locals 7

    const/4 v6, 0x1

    const/4 v2, 0x0

    sget v0, Lcom/elgato/eyetv/o;->app_label:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/h;->e(I)V

    invoke-virtual {p0, v6}, Lcom/elgato/eyetv/ui/h;->f(Z)V

    const-string v0, "Unknown"

    :try_start_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/g;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->d()Landroid/support/v4/app/g;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/g;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v0

    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->d()Landroid/support/v4/app/g;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/g;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->d()Landroid/support/v4/app/g;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/g;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move v1, v0

    :goto_1
    sget v0, Lcom/elgato/eyetv/m;->build_number:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/h;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v4, "%s (%d)"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    sget-boolean v3, Lcom/elgato/eyetv/a;->p:Z

    if-eqz v3, :cond_0

    sget v3, Lcom/elgato/eyetv/o;->time_limit_expiration_date:I

    invoke-virtual {p0, v3}, Lcom/elgato/eyetv/ui/h;->b(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "_"

    const-string v5, "/"

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " - Expires %s"

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v3, v5, v2

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget v0, Lcom/elgato/eyetv/m;->device_logo:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/h;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    sget v1, Lcom/elgato/eyetv/l;->device_logo_nl:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void

    :catch_0
    move-exception v1

    move-object v3, v0

    goto :goto_0

    :catch_1
    move-exception v0

    move v1, v2

    goto :goto_1
.end method

.method protected x()V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->grow_from_middle:I

    sget v2, Lcom/elgato/eyetv/i;->shrink_to_middle:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->d()Landroid/support/v4/app/g;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/i;->grow_from_middle_horizontal:I

    sget v2, Lcom/elgato/eyetv/i;->shrink_to_middle_horizontal:I

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/app/g;->overridePendingTransition(II)V

    goto :goto_0
.end method

.method protected y()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/h;->x()V

    return-void
.end method
