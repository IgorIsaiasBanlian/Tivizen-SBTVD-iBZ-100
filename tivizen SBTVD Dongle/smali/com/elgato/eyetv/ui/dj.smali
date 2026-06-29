.class Lcom/elgato/eyetv/ui/dj;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/ui/controls/n;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/dh;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/dh;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dj;->a:Lcom/elgato/eyetv/ui/dh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/di;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/dj;-><init>(Lcom/elgato/eyetv/ui/dh;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dj;->a:Lcom/elgato/eyetv/ui/dh;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/dh;->N:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->b()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dj;->a:Lcom/elgato/eyetv/ui/dh;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/al;->a(Lcom/elgato/eyetv/ui/controls/m;)V

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dj;->a:Lcom/elgato/eyetv/ui/dh;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/ui/dh;->a(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/controls/e;)Lcom/elgato/eyetv/ui/controls/e;

    return-void
.end method
