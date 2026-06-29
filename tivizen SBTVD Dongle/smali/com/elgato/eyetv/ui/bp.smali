.class Lcom/elgato/eyetv/ui/bp;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bp;->a:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bp;->a:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bp;->a:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)Lcom/elgato/eyetv/ui/bk;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/bk;->f(Z)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x4d2
        :pswitch_0
    .end packed-switch
.end method
