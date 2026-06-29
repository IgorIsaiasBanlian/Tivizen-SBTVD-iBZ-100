.class La/a/a/as;
.super Ljava/lang/Thread;


# instance fields
.field final synthetic a:La/a/a/am;


# direct methods
.method constructor <init>(La/a/a/am;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, La/a/a/as;->a:La/a/a/am;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, La/a/a/as;->a:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->A()V

    return-void
.end method
