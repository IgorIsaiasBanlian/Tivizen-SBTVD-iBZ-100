.class public Lcom/elgato/eyetv/ui/controls/a;
.super Ljava/lang/Object;


# instance fields
.field private a:Z

.field private b:I

.field private c:I

.field private d:I

.field private e:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/a;->a:Z

    iput p1, p0, Lcom/elgato/eyetv/ui/controls/a;->b:I

    iput p2, p0, Lcom/elgato/eyetv/ui/controls/a;->c:I

    iput p3, p0, Lcom/elgato/eyetv/ui/controls/a;->d:I

    iput p4, p0, Lcom/elgato/eyetv/ui/controls/a;->e:I

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .locals 2

    const/4 v0, 0x1

    check-cast p1, Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/elgato/eyetv/ui/controls/a;->a:Z

    if-ne v1, v0, :cond_0

    const/4 v0, 0x0

    :cond_0
    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/a;->a:Z

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/a;->a:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/a;->b:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/a;->d:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/elgato/eyetv/ui/controls/a;->c:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/a;->e:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackgroundResource(I)V

    goto :goto_0
.end method

.method public a()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/a;->a:Z

    return v0
.end method
