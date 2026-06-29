.class public Lcom/elgato/eyetv/ui/controls/t;
.super Ljava/lang/Object;


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/elgato/eyetv/ui/controls/t;->b:I

    iput p2, p0, Lcom/elgato/eyetv/ui/controls/t;->c:I

    iput p3, p0, Lcom/elgato/eyetv/ui/controls/t;->a:I

    iput p4, p0, Lcom/elgato/eyetv/ui/controls/t;->d:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/t;->b:I

    return v0
.end method

.method public b()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/t;->c:I

    return v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/t;->a:I

    return v0
.end method

.method public d()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/ui/controls/t;->d:I

    return v0
.end method
