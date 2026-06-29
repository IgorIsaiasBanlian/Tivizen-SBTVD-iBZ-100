.class Lcom/elgato/eyetv/ui/cw;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/controls/m;

.field final synthetic b:Lcom/elgato/eyetv/ui/cv;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/cv;Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cw;->b:Lcom/elgato/eyetv/ui/cv;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/cw;->a:Lcom/elgato/eyetv/ui/controls/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cw;->b:Lcom/elgato/eyetv/ui/cv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/cv;->a:Lcom/elgato/eyetv/ui/ct;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/ct;->a(Lcom/elgato/eyetv/ui/ct;)Lcom/elgato/eyetv/ui/dy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dy;->g()V

    invoke-static {}, Lcom/elgato/eyetv/ui/dr;->values()[Lcom/elgato/eyetv/ui/dr;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cw;->a:Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v1

    long-to-int v1, v1

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cw;->b:Lcom/elgato/eyetv/ui/cv;

    iget-object v1, v1, Lcom/elgato/eyetv/ui/cv;->a:Lcom/elgato/eyetv/ui/ct;

    iget-object v1, v1, Lcom/elgato/eyetv/ui/ct;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v1

    invoke-virtual {v1}, Lcom/elgato/eyetv/ui/al;->a()[Lcom/elgato/eyetv/ui/controls/m;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/ui/dl;->a(Lcom/elgato/eyetv/ui/dr;[Lcom/elgato/eyetv/ui/controls/m;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cw;->b:Lcom/elgato/eyetv/ui/cv;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/cv;->a:Lcom/elgato/eyetv/ui/ct;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/ct;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/dw;->c()Lcom/elgato/eyetv/ui/al;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/al;->notifyDataSetChanged()V

    return-void
.end method
