.class Lcom/elgato/eyetv/ui/be;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/be;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/be;->a:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->v()V

    return-void
.end method
