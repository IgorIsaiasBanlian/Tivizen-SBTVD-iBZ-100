.class public Lcom/elgato/eyetv/ui/controls/b;
.super Ljava/lang/Object;


# static fields
.field private static i:Ljava/lang/String;


# instance fields
.field protected a:Landroid/widget/ImageButton;

.field protected b:Landroid/widget/ImageButton;

.field protected c:Landroid/widget/TextView;

.field protected d:J

.field protected e:Ljava/lang/String;

.field protected f:Ljava/lang/String;

.field protected g:J

.field protected h:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "BUTTON_INC_DEC"

    sput-object v0, Lcom/elgato/eyetv/ui/controls/b;->i:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageButton;Landroid/widget/ImageButton;Landroid/widget/TextView;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/b;->a:Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/controls/b;->b:Landroid/widget/ImageButton;

    iput-object p3, p0, Lcom/elgato/eyetv/ui/controls/b;->c:Landroid/widget/TextView;

    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->g:J

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->h:J

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->h:J

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->e:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->f:Ljava/lang/String;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->a:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/controls/c;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/controls/c;-><init>(Lcom/elgato/eyetv/ui/controls/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->b:Landroid/widget/ImageButton;

    new-instance v1, Lcom/elgato/eyetv/ui/controls/d;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/controls/d;-><init>(Lcom/elgato/eyetv/ui/controls/b;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private a()Ljava/lang/String;
    .locals 4

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->f:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->e:Ljava/lang/String;

    goto :goto_0
.end method


# virtual methods
.method public a(J)V
    .locals 4

    iput-wide p1, p0, Lcom/elgato/eyetv/ui/controls/b;->g:J

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/controls/b;->g:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->g:J

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/b;->c(J)V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/b;->f:Ljava/lang/String;

    return-void
.end method

.method public b(J)V
    .locals 4

    iput-wide p1, p0, Lcom/elgato/eyetv/ui/controls/b;->h:J

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/controls/b;->h:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->h:J

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/ui/controls/b;->c(J)V

    :cond_0
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/b;->e:Ljava/lang/String;

    return-void
.end method

.method public c(J)V
    .locals 4

    iput-wide p1, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->c:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/controls/b;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/controls/b;->g:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->a:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :goto_0
    iget-wide v0, p0, Lcom/elgato/eyetv/ui/controls/b;->d:J

    iget-wide v2, p0, Lcom/elgato/eyetv/ui/controls/b;->h:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->b:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    :goto_1
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->a:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, Lcom/elgato/eyetv/ui/controls/b;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/b;->b:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method
