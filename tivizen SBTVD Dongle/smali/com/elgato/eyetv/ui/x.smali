.class public Lcom/elgato/eyetv/ui/x;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field private N:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_debug:I

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    const-string v0, "Debug fragment created"

    invoke-static {v0}, Lcom/elgato/eyetv/d/f;->a(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public w()V
    .locals 2

    const-string v0, "Global Debug Log"

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/x;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/elgato/eyetv/a;->f()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/x;->f(Z)V

    sget v0, Lcom/elgato/eyetv/m;->log:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/x;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/x;->N:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/x;->N:Landroid/widget/TextView;

    invoke-static {}, Lcom/elgato/eyetv/d/f;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
