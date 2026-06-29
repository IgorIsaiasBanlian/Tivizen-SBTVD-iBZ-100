.class public Lcom/elgato/eyetv/ui/co;
.super Lcom/elgato/eyetv/ui/t;


# instance fields
.field protected T:Landroid/view/View;

.field protected U:Landroid/view/View;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/t;-><init>(I)V

    return-void
.end method


# virtual methods
.method public w()V
    .locals 1

    sget v0, Lcom/elgato/eyetv/m;->progress:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/co;->d(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/co;->T:Landroid/view/View;

    sget v0, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/co;->d(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/co;->U:Landroid/view/View;

    return-void
.end method
