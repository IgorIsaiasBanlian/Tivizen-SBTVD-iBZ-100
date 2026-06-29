.class Lcom/elgato/eyetv/ui/q;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/p;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/p;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/q;->a:Lcom/elgato/eyetv/ui/p;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    const/4 v1, 0x0

    const/4 v0, 0x1

    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    :goto_0
    return-void

    :pswitch_0
    iget-object v2, p0, Lcom/elgato/eyetv/ui/q;->a:Lcom/elgato/eyetv/ui/p;

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_0

    :goto_1
    invoke-virtual {v2, v0}, Lcom/elgato/eyetv/ui/p;->d(Z)V

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :pswitch_1
    iget-object v2, p0, Lcom/elgato/eyetv/ui/q;->a:Lcom/elgato/eyetv/ui/p;

    iget v3, p1, Landroid/os/Message;->arg1:I

    if-ne v0, v3, :cond_1

    :goto_2
    invoke-virtual {v2, v0}, Lcom/elgato/eyetv/ui/p;->e(Z)V

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x3001
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
