.class public Lcom/elgato/eyetv/ui/ac;
.super Lcom/elgato/eyetv/ui/t;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_empty:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method


# virtual methods
.method public w()V
    .locals 1

    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ac;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ac;->f(Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
