.class public Lcom/elgato/eyetv/c/a;
.super Ljava/lang/Object;


# static fields
.field public static a:Z

.field public static b:Lcom/elgato/eyetv/c/i;

.field public static c:Lcom/elgato/eyetv/c/e;

.field public static d:Lcom/elgato/eyetv/c/h;

.field public static e:Lcom/elgato/eyetv/c/g;

.field public static f:Lcom/elgato/eyetv/c/f;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v5, 0x0

    const/4 v4, 0x1

    sput-boolean v5, Lcom/elgato/eyetv/c/a;->a:Z

    new-instance v0, Lcom/elgato/eyetv/c/i;

    const-string v1, "last-category"

    const-wide/16 v2, 0x4

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/elgato/eyetv/c/i;-><init>(Ljava/lang/String;IJ)V

    sput-object v0, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    new-instance v0, Lcom/elgato/eyetv/c/e;

    const-string v1, "play-audio-in-bg"

    invoke-direct {v0, v1, v4, v5}, Lcom/elgato/eyetv/c/e;-><init>(Ljava/lang/String;IZ)V

    sput-object v0, Lcom/elgato/eyetv/c/a;->c:Lcom/elgato/eyetv/c/e;

    new-instance v0, Lcom/elgato/eyetv/c/h;

    const-string v1, "timeshift-buffer-size"

    const/high16 v2, 0x40000

    invoke-direct {v0, v1, v4, v2}, Lcom/elgato/eyetv/c/h;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    new-instance v0, Lcom/elgato/eyetv/c/g;

    const-string v1, "last-device"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/c/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/c/a;->e:Lcom/elgato/eyetv/c/g;

    new-instance v0, Lcom/elgato/eyetv/c/f;

    const-string v1, "saved-channels"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/c/f;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/c/a;->f:Lcom/elgato/eyetv/c/f;

    return-void
.end method

.method public static a(ILandroid/content/Context;)V
    .locals 0

    packed-switch p0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-static {p1}, Lcom/elgato/eyetv/c/a;->b(Landroid/content/Context;)V

    goto :goto_0

    :pswitch_1
    invoke-static {p1}, Lcom/elgato/eyetv/c/a;->d(Landroid/content/Context;)V

    goto :goto_0

    :pswitch_2
    invoke-static {p1}, Lcom/elgato/eyetv/c/a;->f(Landroid/content/Context;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public static a(Landroid/content/Context;)V
    .locals 2

    const-string v0, "settings_global.json"

    invoke-static {p0, v0}, Lcom/elgato/eyetv/c/b;->a(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/i;->b(Lorg/json/JSONObject;)Z

    sget-object v1, Lcom/elgato/eyetv/c/a;->c:Lcom/elgato/eyetv/c/e;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/e;->b(Lorg/json/JSONObject;)Z

    sget-object v1, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/h;->b(Lorg/json/JSONObject;)Z

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lcom/elgato/eyetv/c/a;->b:Lcom/elgato/eyetv/c/i;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/i;->a(Lorg/json/JSONObject;)Z

    sget-object v1, Lcom/elgato/eyetv/c/a;->c:Lcom/elgato/eyetv/c/e;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/e;->a(Lorg/json/JSONObject;)Z

    sget-object v1, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/h;->a(Lorg/json/JSONObject;)Z

    const-string v1, "settings_global.json"

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/c/b;->a(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public static c(Landroid/content/Context;)V
    .locals 2

    const-string v0, "settings_device.json"

    invoke-static {p0, v0}, Lcom/elgato/eyetv/c/b;->a(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lcom/elgato/eyetv/c/a;->e:Lcom/elgato/eyetv/c/g;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/g;->b(Lorg/json/JSONObject;)Z

    return-void
.end method

.method public static d(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lcom/elgato/eyetv/c/a;->e:Lcom/elgato/eyetv/c/g;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/g;->a(Lorg/json/JSONObject;)Z

    const-string v1, "settings_device.json"

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/c/b;->a(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Landroid/content/Context;)V
    .locals 2

    const-string v0, "settings_channels.json"

    invoke-static {p0, v0}, Lcom/elgato/eyetv/c/b;->a(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lcom/elgato/eyetv/c/a;->f:Lcom/elgato/eyetv/c/f;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/f;->b(Lorg/json/JSONObject;)Z

    return-void
.end method

.method public static f(Landroid/content/Context;)V
    .locals 2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sget-object v1, Lcom/elgato/eyetv/c/a;->f:Lcom/elgato/eyetv/c/f;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/c/f;->a(Lorg/json/JSONObject;)Z

    const-string v1, "settings_channels.json"

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/c/b;->a(Landroid/content/Context;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
