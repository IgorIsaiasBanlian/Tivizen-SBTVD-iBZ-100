.class Lcom/elgato/eyetv/ui/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/b;


# direct methods
.method private constructor <init>(Lcom/elgato/eyetv/ui/b;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/f;->a:Lcom/elgato/eyetv/ui/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/elgato/eyetv/ui/b;Lcom/elgato/eyetv/ui/c;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/ui/f;-><init>(Lcom/elgato/eyetv/ui/b;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/f;->a:Lcom/elgato/eyetv/ui/b;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/b;->b(Lcom/elgato/eyetv/ui/b;)V

    return-void
.end method
