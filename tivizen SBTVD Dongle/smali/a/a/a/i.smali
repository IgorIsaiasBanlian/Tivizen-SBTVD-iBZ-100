.class public final La/a/a/i;
.super La/a/a/h;


# static fields
.field public static a:Z


# instance fields
.field g:Ljava/util/Map;

.field private h:I

.field private final i:La/a/a/j;

.field private final j:La/a/a/j;

.field private final k:La/a/a/j;

.field private final l:La/a/a/j;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, La/a/a/i;->a:Z

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    const/4 v0, 0x1

    const/16 v1, 0x5b4

    invoke-direct {p0, p1, v0, v1}, La/a/a/i;-><init>(IZI)V

    return-void
.end method

.method public constructor <init>(IZI)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, La/a/a/h;-><init>(IIZ)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, La/a/a/i;->g:Ljava/util/Map;

    if-lez p3, :cond_0

    move v0, p3

    :goto_0
    iput v0, p0, La/a/a/i;->h:I

    new-instance v0, La/a/a/j;

    invoke-direct {v0, p3, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    iput-object v0, p0, La/a/a/i;->i:La/a/a/j;

    new-instance v0, La/a/a/j;

    invoke-direct {v0, p3, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    iput-object v0, p0, La/a/a/i;->j:La/a/a/j;

    new-instance v0, La/a/a/j;

    invoke-direct {v0, p3, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    iput-object v0, p0, La/a/a/i;->k:La/a/a/j;

    new-instance v0, La/a/a/j;

    invoke-direct {v0, p3, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    iput-object v0, p0, La/a/a/i;->l:La/a/a/j;

    return-void

    :cond_0
    const/16 v0, 0x5b4

    goto :goto_0
.end method


# virtual methods
.method public a()I
    .locals 2

    iget v0, p0, La/a/a/i;->h:I

    add-int/lit8 v0, v0, -0xc

    iget-object v1, p0, La/a/a/i;->i:La/a/a/j;

    invoke-virtual {v1}, La/a/a/j;->size()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, La/a/a/i;->j:La/a/a/j;

    invoke-virtual {v1}, La/a/a/j;->size()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, La/a/a/i;->k:La/a/a/j;

    invoke-virtual {v1}, La/a/a/j;->size()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, La/a/a/i;->l:La/a/a/j;

    invoke-virtual {v1}, La/a/a/j;->size()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public a(La/a/a/d;La/a/a/t;)V
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p2, p1}, La/a/a/t;->a(La/a/a/d;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p2, v0, v1}, La/a/a/i;->a(La/a/a/t;J)V

    :cond_1
    return-void
.end method

.method public a(La/a/a/k;)V
    .locals 4

    new-instance v0, La/a/a/j;

    const/16 v1, 0x200

    invoke-direct {v0, v1, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    invoke-virtual {v0, p1}, La/a/a/j;->a(La/a/a/k;)V

    invoke-virtual {v0}, La/a/a/j;->toByteArray()[B

    move-result-object v0

    array-length v1, v0

    invoke-virtual {p0}, La/a/a/i;->a()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v1, p0, La/a/a/i;->c:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, La/a/a/i;->i:La/a/a/j;

    const/4 v2, 0x0

    array-length v3, v0

    invoke-virtual {v1, v0, v2, v3}, La/a/a/j;->write([BII)V

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "message full"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(La/a/a/t;)V
    .locals 4

    new-instance v0, La/a/a/j;

    const/16 v1, 0x200

    invoke-direct {v0, v1, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p1, v1, v2}, La/a/a/j;->a(La/a/a/t;J)V

    invoke-virtual {v0}, La/a/a/j;->toByteArray()[B

    move-result-object v0

    array-length v1, v0

    invoke-virtual {p0}, La/a/a/i;->a()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v1, p0, La/a/a/i;->e:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, La/a/a/i;->k:La/a/a/j;

    const/4 v2, 0x0

    array-length v3, v0

    invoke-virtual {v1, v0, v2, v3}, La/a/a/j;->write([BII)V

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "message full"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public a(La/a/a/t;J)V
    .locals 4

    if-eqz p1, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2, p3}, La/a/a/t;->a(J)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, La/a/a/j;

    const/16 v1, 0x200

    invoke-direct {v0, v1, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    invoke-virtual {v0, p1, p2, p3}, La/a/a/j;->a(La/a/a/t;J)V

    invoke-virtual {v0}, La/a/a/j;->toByteArray()[B

    move-result-object v0

    array-length v1, v0

    invoke-virtual {p0}, La/a/a/i;->a()I

    move-result v2

    if-ge v1, v2, :cond_2

    iget-object v1, p0, La/a/a/i;->d:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, La/a/a/i;->j:La/a/a/j;

    const/4 v2, 0x0

    array-length v3, v0

    invoke-virtual {v1, v0, v2, v3}, La/a/a/j;->write([BII)V

    :cond_1
    return-void

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "message full"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public b()[B
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v0, p0, La/a/a/i;->g:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    new-instance v3, La/a/a/j;

    iget v0, p0, La/a/a/i;->h:I

    invoke-direct {v3, v0, p0}, La/a/a/j;-><init>(ILa/a/a/i;)V

    iget-boolean v0, p0, La/a/a/i;->b:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v3, v0}, La/a/a/j;->b(I)V

    invoke-virtual {p0}, La/a/a/i;->e()I

    move-result v0

    invoke-virtual {v3, v0}, La/a/a/j;->b(I)V

    invoke-virtual {p0}, La/a/a/i;->h()I

    move-result v0

    invoke-virtual {v3, v0}, La/a/a/j;->b(I)V

    invoke-virtual {p0}, La/a/a/i;->k()I

    move-result v0

    invoke-virtual {v3, v0}, La/a/a/j;->b(I)V

    invoke-virtual {p0}, La/a/a/i;->m()I

    move-result v0

    invoke-virtual {v3, v0}, La/a/a/j;->b(I)V

    invoke-virtual {p0}, La/a/a/i;->o()I

    move-result v0

    invoke-virtual {v3, v0}, La/a/a/j;->b(I)V

    iget-object v0, p0, La/a/a/i;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/k;

    invoke-virtual {v3, v0}, La/a/a/j;->a(La/a/a/k;)V

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, La/a/a/i;->d()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, La/a/a/i;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {v3, v0, v1, v2}, La/a/a/j;->a(La/a/a/t;J)V

    goto :goto_2

    :cond_2
    iget-object v0, p0, La/a/a/i;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {v3, v0, v1, v2}, La/a/a/j;->a(La/a/a/t;J)V

    goto :goto_3

    :cond_3
    iget-object v0, p0, La/a/a/i;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {v3, v0, v1, v2}, La/a/a/j;->a(La/a/a/t;J)V

    goto :goto_4

    :cond_4
    invoke-virtual {v3}, La/a/a/j;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, La/a/a/i;->h:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, La/a/a/i;->t()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "dns[query:"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " id=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->d()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->e()I

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, ", flags=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->e()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->u()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ":r"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_0
    invoke-virtual {p0}, La/a/a/i;->s()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ":aa"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    invoke-virtual {p0}, La/a/a/i;->r()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, ":tc"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    invoke-virtual {p0}, La/a/a/i;->h()I

    move-result v0

    if-lez v0, :cond_3

    const-string v0, ", questions="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->h()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    :cond_3
    invoke-virtual {p0}, La/a/a/i;->k()I

    move-result v0

    if-lez v0, :cond_4

    const-string v0, ", answers="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->k()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    :cond_4
    invoke-virtual {p0}, La/a/a/i;->m()I

    move-result v0

    if-lez v0, :cond_5

    const-string v0, ", authorities="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->m()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    :cond_5
    invoke-virtual {p0}, La/a/a/i;->o()I

    move-result v0

    if-lez v0, :cond_6

    const-string v0, ", additionals="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, La/a/a/i;->o()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    :cond_6
    invoke-virtual {p0}, La/a/a/i;->h()I

    move-result v0

    if-lez v0, :cond_8

    const-string v0, "\nquestions:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, La/a/a/i;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/k;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_7
    const-string v0, "dns[response:"

    goto/16 :goto_0

    :cond_8
    invoke-virtual {p0}, La/a/a/i;->k()I

    move-result v0

    if-lez v0, :cond_9

    const-string v0, "\nanswers:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, La/a/a/i;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_2

    :cond_9
    invoke-virtual {p0}, La/a/a/i;->m()I

    move-result v0

    if-lez v0, :cond_a

    const-string v0, "\nauthorities:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, La/a/a/i;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_3

    :cond_a
    invoke-virtual {p0}, La/a/a/i;->o()I

    move-result v0

    if-lez v0, :cond_b

    const-string v0, "\nadditionals:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, La/a/a/i;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_4

    :cond_b
    const-string v0, "\nnames="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, La/a/a/i;->g:Ljava/util/Map;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
