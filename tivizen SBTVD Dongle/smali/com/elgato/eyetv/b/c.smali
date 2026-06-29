.class Lcom/elgato/eyetv/b/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/b/b;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/b/b;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/b/c;->a:Lcom/elgato/eyetv/b/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b/c;->a:Lcom/elgato/eyetv/b/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/b/b;->a()V

    return-void
.end method
