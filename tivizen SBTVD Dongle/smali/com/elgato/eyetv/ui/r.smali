.class Lcom/elgato/eyetv/ui/r;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/p;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/p;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/r;->a:Lcom/elgato/eyetv/ui/p;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/p;Lcom/elgato/eyetv/ui/q;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/r;-><init>(Lcom/elgato/eyetv/ui/p;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/r;->a:Lcom/elgato/eyetv/ui/p;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/ui/p;->a(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
