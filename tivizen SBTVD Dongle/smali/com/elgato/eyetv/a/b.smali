.class Lcom/elgato/eyetv/a/b;
.super Ljava/lang/Thread;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/a/a;

.field private b:Landroid/content/Context;

.field private c:Lcom/elgato/eyetv/a/a;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/a/a;Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/a/b;->a:Lcom/elgato/eyetv/a/a;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p2, p0, Lcom/elgato/eyetv/a/b;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/a/a;Z)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/b;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    invoke-static {v0}, Lcom/elgato/eyetv/a/a;->b(Lcom/elgato/eyetv/a/a;)V

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/b;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    invoke-static {v0}, Lcom/elgato/eyetv/a/a;->c(Lcom/elgato/eyetv/a/a;)V

    :cond_1
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/b;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    iget-object v1, p0, Lcom/elgato/eyetv/a/b;->b:Landroid/content/Context;

    invoke-static {}, Lcom/elgato/eyetv/d/h;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/a/a;Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/b;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;I)V

    iget-object v0, p0, Lcom/elgato/eyetv/a/b;->c:Lcom/elgato/eyetv/a/a;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/a/a;->a(Lcom/elgato/eyetv/a/a;Z)V

    :cond_3
    return-void
.end method
