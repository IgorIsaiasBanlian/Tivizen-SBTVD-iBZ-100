.class Lcom/elgato/eyetv/ui/aq;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/ui/controls/n;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/an;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/an;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/aq;->a:Lcom/elgato/eyetv/ui/an;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/an;Lcom/elgato/eyetv/ui/ao;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/aq;-><init>(Lcom/elgato/eyetv/ui/an;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;Landroid/view/View;)V
    .locals 3

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/d;

    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/d;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/aq;->a:Lcom/elgato/eyetv/ui/an;

    const-class v1, Lcom/elgato/eyetv/ui/y;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/an;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    return-void
.end method
