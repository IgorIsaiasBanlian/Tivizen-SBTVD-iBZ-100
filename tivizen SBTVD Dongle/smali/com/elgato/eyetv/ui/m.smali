.class Lcom/elgato/eyetv/ui/m;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/i;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/i;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/m;->a:Lcom/elgato/eyetv/ui/i;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/i;Lcom/elgato/eyetv/ui/j;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/m;-><init>(Lcom/elgato/eyetv/ui/i;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    iget-object v1, p0, Lcom/elgato/eyetv/ui/m;->a:Lcom/elgato/eyetv/ui/i;

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Lcom/elgato/eyetv/portablelib/a;

    check-cast v0, [Lcom/elgato/eyetv/portablelib/a;

    invoke-static {v1, v0}, Lcom/elgato/eyetv/ui/i;->a(Lcom/elgato/eyetv/ui/i;[Lcom/elgato/eyetv/portablelib/a;)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/m;->a:Lcom/elgato/eyetv/ui/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/i;->d()Landroid/support/v4/app/g;

    move-result-object v0

    const-string v1, "Autoscan Error"

    const/16 v2, 0x7d0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x103
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
