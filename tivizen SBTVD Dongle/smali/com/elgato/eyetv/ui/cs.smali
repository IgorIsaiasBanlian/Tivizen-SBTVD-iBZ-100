.class Lcom/elgato/eyetv/ui/cs;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/cp;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/cp;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cs;->a:Lcom/elgato/eyetv/ui/cp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cs;->a:Lcom/elgato/eyetv/ui/cp;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/ui/cp;->d(Landroid/view/View;)V

    return-void
.end method
