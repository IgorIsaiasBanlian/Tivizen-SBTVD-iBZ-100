.class Lcom/elgato/eyetv/ui/dk;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/ui/controls/n;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/dh;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/dh;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dk;->a:Lcom/elgato/eyetv/ui/dh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/di;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/dk;-><init>(Lcom/elgato/eyetv/ui/dh;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;Landroid/view/View;)V
    .locals 2

    check-cast p1, Lcom/elgato/eyetv/ui/controls/e;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dk;->a:Lcom/elgato/eyetv/ui/dh;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/dh;->a(Lcom/elgato/eyetv/ui/dh;)Lcom/elgato/eyetv/ui/controls/e;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dk;->a:Lcom/elgato/eyetv/ui/dh;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/dh;->a(Lcom/elgato/eyetv/ui/dh;)Lcom/elgato/eyetv/ui/controls/e;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/e;->g()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    sget-object v1, Lcom/elgato/eyetv/ui/controls/f;->a:Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/f;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v1

    if-ne v0, v1, :cond_1

    :cond_0
    sget-object v0, Lcom/elgato/eyetv/ui/controls/f;->c:Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/f;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/elgato/eyetv/ui/controls/e;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/dk;->a:Lcom/elgato/eyetv/ui/dh;

    invoke-static {v0, p1}, Lcom/elgato/eyetv/ui/dh;->a(Lcom/elgato/eyetv/ui/dh;Lcom/elgato/eyetv/ui/controls/e;)Lcom/elgato/eyetv/ui/controls/e;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dk;->a:Lcom/elgato/eyetv/ui/dh;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/dh;->S:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/dk;->a:Lcom/elgato/eyetv/ui/dh;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/dh;->a(Lcom/elgato/eyetv/ui/dh;)Lcom/elgato/eyetv/ui/controls/e;

    move-result-object v0

    sget-object v1, Lcom/elgato/eyetv/ui/controls/f;->a:Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/f;->a()Lcom/elgato/eyetv/ui/controls/t;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/e;->a(Lcom/elgato/eyetv/ui/controls/t;)V

    goto :goto_0
.end method
