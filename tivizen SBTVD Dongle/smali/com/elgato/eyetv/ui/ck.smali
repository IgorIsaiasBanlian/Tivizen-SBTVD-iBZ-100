.class public Lcom/elgato/eyetv/ui/ck;
.super Lcom/elgato/eyetv/ui/ci;


# instance fields
.field private N:Landroid/view/View;

.field private T:Lcom/elgato/eyetv/ui/controls/b;

.field private U:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/ck;-><init>(Lcom/elgato/eyetv/ui/ah;)V

    return-void
.end method

.method public constructor <init>(Lcom/elgato/eyetv/ui/ah;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_printer_options:I

    invoke-direct {p0, v0, p1}, Lcom/elgato/eyetv/ui/ci;-><init>(ILcom/elgato/eyetv/ui/ah;)V

    return-void
.end method


# virtual methods
.method public c(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->S:Lcom/elgato/eyetv/ui/ah;

    const-class v1, Lcom/elgato/eyetv/ui/cn;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/elgato/eyetv/ui/ah;->a(Ljava/lang/Class;Z)V

    return-void
.end method

.method public d(Landroid/view/View;)V
    .locals 2

    const-string v0, "PrinterOptionsFragment"

    const-string v1, "onPrint"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public w()V
    .locals 6

    const-wide/16 v4, 0x1

    sget v0, Lcom/elgato/eyetv/o;->caption_printer_options:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ck;->e(I)V

    new-instance v3, Lcom/elgato/eyetv/ui/controls/b;

    sget v0, Lcom/elgato/eyetv/m;->btn_inc:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ck;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    sget v1, Lcom/elgato/eyetv/m;->btn_dec:I

    invoke-virtual {p0, v1}, Lcom/elgato/eyetv/ui/ck;->d(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    sget v2, Lcom/elgato/eyetv/m;->btn_inc_dec_text:I

    invoke-virtual {p0, v2}, Lcom/elgato/eyetv/ui/ck;->d(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-direct {v3, v0, v1, v2}, Lcom/elgato/eyetv/ui/controls/b;-><init>(Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/TextView;)V

    iput-object v3, p0, Lcom/elgato/eyetv/ui/ck;->T:Lcom/elgato/eyetv/ui/controls/b;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->T:Lcom/elgato/eyetv/ui/controls/b;

    const-wide/16 v1, 0x64

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/controls/b;->a(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->T:Lcom/elgato/eyetv/ui/controls/b;

    invoke-virtual {v0, v4, v5}, Lcom/elgato/eyetv/ui/controls/b;->b(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->T:Lcom/elgato/eyetv/ui/controls/b;

    const-string v1, "Copy"

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/b;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->T:Lcom/elgato/eyetv/ui/controls/b;

    const-string v1, "Copies"

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/controls/b;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->T:Lcom/elgato/eyetv/ui/controls/b;

    invoke-virtual {v0, v4, v5}, Lcom/elgato/eyetv/ui/controls/b;->c(J)V

    sget v0, Lcom/elgato/eyetv/m;->select_printer:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ck;->d(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ck;->N:Landroid/view/View;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->N:Landroid/view/View;

    new-instance v1, Lcom/elgato/eyetv/ui/cl;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cl;-><init>(Lcom/elgato/eyetv/ui/ck;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget v0, Lcom/elgato/eyetv/m;->btn_print:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ck;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/ck;->U:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ck;->U:Landroid/widget/Button;

    new-instance v1, Lcom/elgato/eyetv/ui/cm;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/cm;-><init>(Lcom/elgato/eyetv/ui/ck;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
