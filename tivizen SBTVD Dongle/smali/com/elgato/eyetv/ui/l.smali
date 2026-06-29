.class Lcom/elgato/eyetv/ui/l;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/i;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/i;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/l;->a:Lcom/elgato/eyetv/ui/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/l;->a:Lcom/elgato/eyetv/ui/i;

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/i;->c(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/l;->a:Lcom/elgato/eyetv/ui/i;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/i;->b(Lcom/elgato/eyetv/ui/i;)Lcom/elgato/eyetv/ui/dy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dy;->g()V

    return-void
.end method
