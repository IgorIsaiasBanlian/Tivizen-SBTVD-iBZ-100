.class Lcom/elgato/eyetv/ui/controls/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/controls/b;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/controls/b;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/d;->a:Lcom/elgato/eyetv/ui/controls/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/d;->a:Lcom/elgato/eyetv/ui/controls/b;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/controls/d;->a:Lcom/elgato/eyetv/ui/controls/b;

    iget-wide v1, v1, Lcom/elgato/eyetv/ui/controls/b;->d:J

    const-wide/16 v3, 0x1

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/ui/controls/b;->c(J)V

    return-void
.end method
