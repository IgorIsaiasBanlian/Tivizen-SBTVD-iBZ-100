.class public Lcom/elgato/eyetv/ui/ci;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field protected S:Lcom/elgato/eyetv/ui/ah;


# direct methods
.method public constructor <init>(ILcom/elgato/eyetv/ui/ah;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    iput-object p2, p0, Lcom/elgato/eyetv/ui/ci;->S:Lcom/elgato/eyetv/ui/ah;

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/ah;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ci;->S:Lcom/elgato/eyetv/ui/ah;

    return-void
.end method

.method public j()V
    .locals 1

    invoke-super {p0}, Lcom/elgato/eyetv/ui/t;->j()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ci;->S:Lcom/elgato/eyetv/ui/ah;

    invoke-interface {v0}, Lcom/elgato/eyetv/ui/ah;->I()V

    return-void
.end method
