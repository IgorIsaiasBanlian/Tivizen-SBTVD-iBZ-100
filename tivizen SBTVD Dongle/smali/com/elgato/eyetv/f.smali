.class final Lcom/elgato/eyetv/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-static {}, Lcom/elgato/eyetv/e;->o()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/elgato/eyetv/e;->o()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->c()V

    :cond_0
    invoke-static {}, Lcom/elgato/eyetv/e;->p()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/elgato/eyetv/e;->p()Lcom/elgato/eyetv/a/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/a;->b()Z

    :cond_1
    return-void
.end method
