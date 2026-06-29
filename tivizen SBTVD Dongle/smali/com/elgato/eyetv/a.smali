.class public Lcom/elgato/eyetv/a;
.super Ljava/lang/Object;


# static fields
.field public static a:Z

.field public static b:Z

.field public static c:Z

.field public static d:Z

.field public static e:Z

.field public static f:Z

.field public static g:Z

.field public static h:Z

.field public static i:Z

.field public static j:Z

.field public static k:Z

.field public static l:Z

.field public static m:Z

.field public static n:Z

.field public static o:Z

.field public static p:Z

.field public static q:Ljava/lang/String;

.field protected static r:I

.field protected static s:Z

.field protected static t:Ljava/lang/String;

.field protected static u:Lcom/elgato/eyetv/portablelib/swig/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v1, 0x0

    sput-boolean v1, Lcom/elgato/eyetv/a;->a:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->b:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->c:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->d:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->e:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->f:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->g:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->h:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->i:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->j:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->k:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->l:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->m:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->n:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->o:Z

    sput-boolean v1, Lcom/elgato/eyetv/a;->p:Z

    const-string v0, "2010_12_31"

    sput-object v0, Lcom/elgato/eyetv/a;->q:Ljava/lang/String;

    sput v1, Lcom/elgato/eyetv/a;->r:I

    sput-boolean v1, Lcom/elgato/eyetv/a;->s:Z

    const-string v0, ""

    sput-object v0, Lcom/elgato/eyetv/a;->t:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    return-void
.end method

.method public static a()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/f;->b()Lcom/elgato/eyetv/portablelib/swig/f;

    move-result-object v0

    sput-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    sget-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    sget-object v1, Lcom/elgato/eyetv/a;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/f;->a(Ljava/lang/String;)V

    sget-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    sget-object v1, Lcom/elgato/eyetv/a;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/f;->b(Ljava/lang/String;)V

    sget-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/f;->c()V

    sget-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/f;->c(Ljava/lang/String;)V

    sget-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    sget-object v1, Landroid/os/Build;->SERIAL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/f;->d(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/elgato/eyetv/j;->netstream:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-ne v2, v1, :cond_1

    const/4 v1, 0x3

    sput v1, Lcom/elgato/eyetv/a;->r:I

    :cond_0
    :goto_0
    invoke-static {p0}, Lcom/elgato/eyetv/d/l;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/elgato/eyetv/a;->t:Ljava/lang/String;

    sget v1, Lcom/elgato/eyetv/j;->feature_timeshift:I

    const-string v2, "feature_timeshift"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->a:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_recordings:I

    const-string v2, "feature_recordings"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->e:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_play_in_background:I

    const-string v2, "feature_play_in_background"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->b:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_epg_current_next:I

    const-string v2, "feature_epg_current_next"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->c:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_epg:I

    const-string v2, "feature_epg"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->d:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_geo_location:I

    const-string v2, "feature_geo_location"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->f:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_tivizen_extended_settings:I

    const-string v2, "feature_tivizen_extended_settings"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->g:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_subtitle:I

    const-string v2, "feature_subtitle"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->h:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_teletext:I

    const-string v2, "feature_teletext"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->i:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_sharing:I

    const-string v2, "feature_sharing"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->j:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_discovery_ssdp:I

    const-string v2, "feature_discovery_ssdp"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->k:Z

    sget v1, Lcom/elgato/eyetv/j;->feature_discovery_bonjour:I

    const-string v2, "feature_discovery_bonjour"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->l:Z

    sget v1, Lcom/elgato/eyetv/j;->debug_feature_player:I

    const-string v2, "debug_feature_player"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->m:Z

    sget v1, Lcom/elgato/eyetv/j;->debug_feature_ignore_cpu_requirements:I

    const-string v2, "debug_feature_ignore_cpu_requirements"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->n:Z

    sget v1, Lcom/elgato/eyetv/j;->debug_feature_add_fake_devices:I

    const-string v2, "debug_feature_add_fake_devices"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->o:Z

    sget v1, Lcom/elgato/eyetv/j;->time_limit:I

    const-string v2, "time_limit"

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/d/j;->a(Landroid/content/res/Resources;ILjava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/elgato/eyetv/a;->p:Z

    sget v1, Lcom/elgato/eyetv/o;->time_limit_expiration_date:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/elgato/eyetv/a;->q:Ljava/lang/String;

    invoke-static {v0}, Lcom/elgato/eyetv/d/k;->a(Landroid/content/res/Resources;)Z

    move-result v0

    sput-boolean v0, Lcom/elgato/eyetv/a;->s:Z

    return-void

    :cond_1
    sget v1, Lcom/elgato/eyetv/j;->tivizen:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-ne v2, v1, :cond_2

    const/4 v1, 0x2

    sput v1, Lcom/elgato/eyetv/a;->r:I

    goto/16 :goto_0

    :cond_2
    sget v1, Lcom/elgato/eyetv/j;->satip:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-ne v2, v1, :cond_0

    const/4 v1, 0x4

    sput v1, Lcom/elgato/eyetv/a;->r:I

    goto/16 :goto_0
.end method

.method public static b()Z
    .locals 9

    const/4 v8, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    sget-boolean v2, Lcom/elgato/eyetv/a;->n:Z

    if-ne v0, v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    sget-object v2, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/f;->f()Z

    move-result v2

    if-nez v2, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/f;->d()I

    move-result v2

    if-lez v2, :cond_3

    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    sget-object v2, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/f;->e()I

    move-result v2

    invoke-static {}, Lcom/elgato/eyetv/d/m;->a()I

    move-result v3

    if-eq v2, v3, :cond_4

    const-string v4, "UPlatforms"

    const-string v5, "CPUCountFromUPlatforms(%d) != CPUCount(%d)!!!"

    new-array v6, v8, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v6, v0

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    if-lez v2, :cond_0

    if-ge v2, v8, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public static c()Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    sget-boolean v2, Lcom/elgato/eyetv/a;->p:Z

    if-eqz v2, :cond_0

    :try_start_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy_MM_dd"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/elgato/eyetv/a;->q:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v2}, Ljava/util/Date;->after(Ljava/util/Date;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    return v0

    :catch_0
    move-exception v1

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public static d()Lcom/elgato/eyetv/portablelib/swig/f;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/a;->u:Lcom/elgato/eyetv/portablelib/swig/f;

    return-object v0
.end method

.method public static e()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/a;->t:Ljava/lang/String;

    return-object v0
.end method

.method public static f()Z
    .locals 1

    sget-boolean v0, Lcom/elgato/eyetv/a;->s:Z

    return v0
.end method

.method public static g()I
    .locals 1

    sget v0, Lcom/elgato/eyetv/a;->r:I

    return v0
.end method

.method public static h()Z
    .locals 2

    sget v0, Lcom/elgato/eyetv/a;->r:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static i()Z
    .locals 2

    sget v0, Lcom/elgato/eyetv/a;->r:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static j()Z
    .locals 2

    sget v0, Lcom/elgato/eyetv/a;->r:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
