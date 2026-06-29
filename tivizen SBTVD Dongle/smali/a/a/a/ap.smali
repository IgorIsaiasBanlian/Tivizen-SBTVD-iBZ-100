.class La/a/a/ap;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:La/a/a/ba;

.field final synthetic b:La/a/f;

.field final synthetic c:La/a/a/am;


# direct methods
.method constructor <init>(La/a/a/am;La/a/a/ba;La/a/f;)V
    .locals 0

    iput-object p1, p0, La/a/a/ap;->c:La/a/a/am;

    iput-object p2, p0, La/a/a/ap;->a:La/a/a/ba;

    iput-object p3, p0, La/a/a/ap;->b:La/a/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, La/a/a/ap;->a:La/a/a/ba;

    iget-object v1, p0, La/a/a/ap;->b:La/a/f;

    invoke-virtual {v0, v1}, La/a/a/ba;->b(La/a/f;)V

    return-void
.end method
