.class public Lcom/elgato/eyetv/ui/controls/ah;
.super Lcom/elgato/eyetv/ui/controls/ae;


# instance fields
.field private a:Z


# direct methods
.method public constructor <init>(JLjava/lang/String;)V
    .locals 6

    const/4 v4, 0x0

    sget v5, Lcom/elgato/eyetv/l;->dummy:I

    move-object v0, p0

    move-wide v1, p1

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;II)V

    iput-boolean v4, p0, Lcom/elgato/eyetv/ui/controls/ah;->a:Z

    return-void
.end method


# virtual methods
.method public c(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/controls/ah;->a:Z

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/ah;->a:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/elgato/eyetv/l;->tablecheckmark_sel:I

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/controls/ah;->a(I)V

    return-void

    :cond_0
    sget v0, Lcom/elgato/eyetv/l;->dummy:I

    goto :goto_0
.end method

.method public g()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/ah;->a:Z

    return v0
.end method
