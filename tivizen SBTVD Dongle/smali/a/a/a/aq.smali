.class La/a/a/aq;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:La/a/a/az;

.field final synthetic b:La/a/f;

.field final synthetic c:La/a/a/am;


# direct methods
.method constructor <init>(La/a/a/am;La/a/a/az;La/a/f;)V
    .locals 0

    iput-object p1, p0, La/a/a/aq;->c:La/a/a/am;

    iput-object p2, p0, La/a/a/aq;->a:La/a/a/az;

    iput-object p3, p0, La/a/a/aq;->b:La/a/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, La/a/a/aq;->a:La/a/a/az;

    iget-object v1, p0, La/a/a/aq;->b:La/a/f;

    invoke-virtual {v0, v1}, La/a/a/az;->a(La/a/f;)V

    return-void
.end method
