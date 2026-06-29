.class public abstract Lcom/elgato/eyetv/ui/controls/m;
.super Ljava/lang/Object;


# instance fields
.field private a:J

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Z

.field private e:Ljava/lang/Object;

.field private f:Z


# direct methods
.method public constructor <init>(IJ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/ui/controls/m;->b:I

    iput-wide p2, p0, Lcom/elgato/eyetv/ui/controls/m;->a:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/m;->c:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/m;->d:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/m;->f:Z

    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/ui/controls/m;->b:I

    iput-wide p2, p0, Lcom/elgato/eyetv/ui/controls/m;->a:J

    iput-object p4, p0, Lcom/elgato/eyetv/ui/controls/m;->c:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/m;->d:Z

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/m;->b:I

    return v0
.end method

.method public abstract a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end method

.method public a(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/m;->e:Ljava/lang/Object;

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/controls/m;->d:Z

    return-void
.end method

.method public b()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/m;->a:J

    return-wide v0
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/elgato/eyetv/ui/controls/m;->f:Z

    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/m;->c:Ljava/lang/String;

    return-object v0
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/m;->d:Z

    return v0
.end method

.method public e()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/m;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public f()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/controls/m;->f:Z

    return v0
.end method
