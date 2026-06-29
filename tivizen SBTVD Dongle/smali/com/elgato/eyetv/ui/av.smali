.class public Lcom/elgato/eyetv/ui/av;
.super Lcom/elgato/eyetv/ui/ea;


# instance fields
.field private final S:Lcom/elgato/eyetv/d;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/ea;-><init>()V

    invoke-static {}, Lcom/elgato/eyetv/e;->l()Lcom/elgato/eyetv/d;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/av;->S:Lcom/elgato/eyetv/d;

    return-void
.end method


# virtual methods
.method protected c(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/av;->S:Lcom/elgato/eyetv/d;

    iput-object p1, v0, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    return-void
.end method

.method protected z()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/av;->S:Lcom/elgato/eyetv/d;

    iget-object v0, v0, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    return-object v0
.end method
