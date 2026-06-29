.class public Lcom/elgato/eyetv/ui/n;
.super Ljava/lang/Object;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field protected c:Ljava/util/Vector;

.field final synthetic d:Lcom/elgato/eyetv/ui/i;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/i;)V
    .locals 1

    iput-object p1, p0, Lcom/elgato/eyetv/ui/n;->d:Lcom/elgato/eyetv/ui/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/n;->c:Ljava/util/Vector;

    return-void
.end method
