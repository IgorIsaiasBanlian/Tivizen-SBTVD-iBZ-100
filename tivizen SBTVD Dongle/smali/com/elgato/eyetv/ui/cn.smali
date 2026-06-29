.class public Lcom/elgato/eyetv/ui/cn;
.super Lcom/elgato/eyetv/ui/ci;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/cn;-><init>(Lcom/elgato/eyetv/ui/ah;)V

    return-void
.end method

.method public constructor <init>(Lcom/elgato/eyetv/ui/ah;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_printers:I

    invoke-direct {p0, v0, p1}, Lcom/elgato/eyetv/ui/ci;-><init>(ILcom/elgato/eyetv/ui/ah;)V

    return-void
.end method


# virtual methods
.method public w()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/o;->caption_printer:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cn;->e(I)V

    sget v0, Lcom/elgato/eyetv/o;->caption_printer_options:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cn;->f(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/cn;->f(Z)V

    return-void
.end method
