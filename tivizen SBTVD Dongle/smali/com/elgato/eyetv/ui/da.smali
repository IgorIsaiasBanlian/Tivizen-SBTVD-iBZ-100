.class Lcom/elgato/eyetv/ui/da;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/elgato/eyetv/a/a;

.field final synthetic c:I

.field final synthetic d:Lcom/elgato/eyetv/ui/cz;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/cz;ILcom/elgato/eyetv/a/a;I)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/da;->d:Lcom/elgato/eyetv/ui/cz;

    iput p2, p0, Lcom/elgato/eyetv/ui/da;->a:I

    iput-object p3, p0, Lcom/elgato/eyetv/ui/da;->b:Lcom/elgato/eyetv/a/a;

    iput p4, p0, Lcom/elgato/eyetv/ui/da;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/da;->d:Lcom/elgato/eyetv/ui/cz;

    iget-object v0, v0, Lcom/elgato/eyetv/ui/cz;->d:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageButton;

    iget v1, p0, Lcom/elgato/eyetv/ui/da;->a:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/da;->b:Lcom/elgato/eyetv/a/a;

    iget v1, p0, Lcom/elgato/eyetv/ui/da;->c:I

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/a/a;->b(IZ)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/da;->d:Lcom/elgato/eyetv/ui/cz;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/cz;->g()V

    return-void
.end method
