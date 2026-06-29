.class Lcom/elgato/eyetv/ui/bi;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/bh;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/bh;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bi;->a:Lcom/elgato/eyetv/ui/bh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bi;->a:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bh;->d()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bi;->a:Lcom/elgato/eyetv/ui/bh;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bh;->h()V

    return-void
.end method
