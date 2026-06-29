.class Lcom/elgato/eyetv/ui/ap;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/ui/controls/n;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/an;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/an;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ap;->a:Lcom/elgato/eyetv/ui/an;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/ao;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/ap;-><init>(Lcom/elgato/eyetv/ui/an;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ap;->a:Lcom/elgato/eyetv/ui/an;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/an;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/al;->a(Lcom/elgato/eyetv/ui/controls/m;)V

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ap;->a:Lcom/elgato/eyetv/ui/an;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/ui/an;->a(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/controls/x;)Lcom/elgato/eyetv/ui/controls/x;

    return-void
.end method
