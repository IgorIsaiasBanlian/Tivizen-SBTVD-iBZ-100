.class public Lcom/elgato/eyetv/a/f;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/a/f;->a:I

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/f;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Lcom/elgato/eyetv/a/f;
    .locals 3

    new-instance v0, Lcom/elgato/eyetv/a/f;

    iget v1, p0, Lcom/elgato/eyetv/a/f;->a:I

    iget-object v2, p0, Lcom/elgato/eyetv/a/f;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/a/f;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public a(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/a/f;->a:I

    packed-switch v0, :pswitch_data_0

    const-string v0, ""

    :goto_0
    return-object v0

    :pswitch_0
    sget v0, Lcom/elgato/eyetv/o;->wifi_security_none:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    sget v0, Lcom/elgato/eyetv/o;->wifi_security_wep:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :pswitch_2
    sget v0, Lcom/elgato/eyetv/o;->wifi_security_wpa2:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public b()Z
    .locals 3

    const/4 v0, 0x1

    iget v1, p0, Lcom/elgato/eyetv/a/f;->a:I

    if-eq v1, v0, :cond_0

    iget v1, p0, Lcom/elgato/eyetv/a/f;->a:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
