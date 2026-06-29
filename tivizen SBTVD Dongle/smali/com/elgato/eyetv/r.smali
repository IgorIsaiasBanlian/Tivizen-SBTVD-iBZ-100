.class public Lcom/elgato/eyetv/r;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private b:J

.field private c:Z

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/Double;

.field private i:Lcom/elgato/eyetv/t;

.field private j:Ljava/lang/Integer;

.field private k:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/String;Lcom/elgato/eyetv/t;ILjava/util/HashMap;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/r;->a:Ljava/lang/String;

    iput-wide p2, p0, Lcom/elgato/eyetv/r;->b:J

    iput-boolean p4, p0, Lcom/elgato/eyetv/r;->c:Z

    iput-object p5, p0, Lcom/elgato/eyetv/r;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/elgato/eyetv/r;->e:Ljava/lang/String;

    iput-object p7, p0, Lcom/elgato/eyetv/r;->f:Ljava/lang/String;

    iput-object p9, p0, Lcom/elgato/eyetv/r;->g:Ljava/lang/String;

    iput-object p8, p0, Lcom/elgato/eyetv/r;->h:Ljava/lang/Double;

    iput-object p10, p0, Lcom/elgato/eyetv/r;->i:Lcom/elgato/eyetv/t;

    invoke-static {p11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/r;->j:Ljava/lang/Integer;

    iput-object p12, p0, Lcom/elgato/eyetv/r;->k:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    iget-wide v0, p0, Lcom/elgato/eyetv/r;->b:J

    return-wide v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/r;->d:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/r;->e:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/r;->f:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/r;->g:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/r;->h:Ljava/lang/Double;

    return-object v0
.end method

.method public g()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/r;->j:Ljava/lang/Integer;

    return-object v0
.end method

.method public h()Ljava/util/Date;
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/r;->i:Lcom/elgato/eyetv/t;

    invoke-virtual {p0}, Lcom/elgato/eyetv/r;->g()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/t;->a(I)Ljava/util/Date;

    move-result-object v0

    return-object v0
.end method
