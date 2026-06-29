.class Lcom/elgato/eyetv/ui/bu;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/bt;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/bt;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bu;->a:Lcom/elgato/eyetv/ui/bt;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bu;->a:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->d()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bu;->a:Lcom/elgato/eyetv/ui/bt;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bt;->e()V

    return-void
.end method
