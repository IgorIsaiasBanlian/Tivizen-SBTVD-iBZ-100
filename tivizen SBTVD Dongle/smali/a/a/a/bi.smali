.class public La/a/a/bi;
.super La/a/f;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Ljava/lang/String;

.field private final c:La/a/g;


# direct methods
.method public constructor <init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V
    .locals 0

    invoke-direct {p0, p1}, La/a/f;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, La/a/a/bi;->a:Ljava/lang/String;

    iput-object p3, p0, La/a/a/bi;->b:Ljava/lang/String;

    iput-object p4, p0, La/a/a/bi;->c:La/a/g;

    return-void
.end method


# virtual methods
.method public a()La/a/a;
    .locals 1

    invoke-virtual {p0}, La/a/a/bi;->getSource()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bi;->a:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bi;->b:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, La/a/a/bi;->f()La/a/a/bi;

    move-result-object v0

    return-object v0
.end method

.method public d()La/a/g;
    .locals 1

    iget-object v0, p0, La/a/a/bi;->c:La/a/g;

    return-object v0
.end method

.method public synthetic e()La/a/f;
    .locals 1

    invoke-virtual {p0}, La/a/a/bi;->f()La/a/a/bi;

    move-result-object v0

    return-object v0
.end method

.method public f()La/a/a/bi;
    .locals 5

    new-instance v1, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/bi;->d()La/a/g;

    move-result-object v0

    invoke-direct {v1, v0}, La/a/a/bj;-><init>(La/a/g;)V

    new-instance v2, La/a/a/bi;

    invoke-virtual {p0}, La/a/a/bi;->a()La/a/a;

    move-result-object v0

    check-cast v0, La/a/a/am;

    invoke-virtual {p0}, La/a/a/bi;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/bi;->c()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v0, v3, v4, v1}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    return-object v2
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\tname: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bi;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' type: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bi;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' info: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bi;->d()La/a/g;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\']"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
