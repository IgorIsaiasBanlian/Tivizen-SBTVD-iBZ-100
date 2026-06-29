.class Lcom/elgato/eyetv/ui/dn;
.super Lcom/elgato/eyetv/ui/dp;


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/dp;-><init>(Lcom/elgato/eyetv/ui/dm;)V

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/dp;->a:Z

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;Lcom/elgato/eyetv/ui/controls/m;)I
    .locals 3

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/r;

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->g()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2}, Lcom/elgato/eyetv/ui/controls/m;->e()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/r;

    invoke-virtual {v0}, Lcom/elgato/eyetv/r;->g()Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v2, p0, Lcom/elgato/eyetv/ui/dp;->a:Z

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result v0

    goto :goto_0
.end method

.method public synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    check-cast p1, Lcom/elgato/eyetv/ui/controls/m;

    check-cast p2, Lcom/elgato/eyetv/ui/controls/m;

    invoke-virtual {p0, p1, p2}, Lcom/elgato/eyetv/ui/dn;->a(Lcom/elgato/eyetv/ui/controls/m;Lcom/elgato/eyetv/ui/controls/m;)I

    move-result v0

    return v0
.end method
