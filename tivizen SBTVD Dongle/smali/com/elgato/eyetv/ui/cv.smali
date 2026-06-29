.class Lcom/elgato/eyetv/ui/cv;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/ct;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/ct;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cv;->a:Lcom/elgato/eyetv/ui/ct;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/ct;Lcom/elgato/eyetv/ui/cu;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/cv;-><init>(Lcom/elgato/eyetv/ui/ct;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cv;->a:Lcom/elgato/eyetv/ui/ct;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/ct;->b(Lcom/elgato/eyetv/ui/ct;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/elgato/eyetv/ui/cw;

    invoke-direct {v1, p0, p1}, Lcom/elgato/eyetv/ui/cw;-><init>(Lcom/elgato/eyetv/ui/cv;Lcom/elgato/eyetv/ui/controls/m;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
