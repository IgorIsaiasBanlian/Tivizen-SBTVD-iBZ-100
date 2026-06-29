.class Lcom/elgato/eyetv/ui/du;
.super Ljava/lang/Thread;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/dt;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/dt;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/du;->a:Lcom/elgato/eyetv/ui/dt;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lcom/elgato/eyetv/d/i;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/du;->a:Lcom/elgato/eyetv/ui/dt;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    const/4 v1, 0x1

    iput v1, v0, Lcom/elgato/eyetv/ui/SplashScreen;->m:I

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/du;->a:Lcom/elgato/eyetv/ui/dt;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/dt;->b:Lcom/elgato/eyetv/ui/SplashScreen;

    const/4 v1, 0x2

    iput v1, v0, Lcom/elgato/eyetv/ui/SplashScreen;->m:I

    goto :goto_0
.end method
