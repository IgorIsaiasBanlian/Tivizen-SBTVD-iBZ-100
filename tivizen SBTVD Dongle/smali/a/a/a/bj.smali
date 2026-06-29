.class public La/a/a/bj;
.super La/a/g;

# interfaces
.implements La/a/a/ab;
.implements La/a/a/g;


# static fields
.field private static b:Ljava/util/logging/Logger;


# instance fields
.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:I

.field private j:I

.field private k:I

.field private l:[B

.field private m:Ljava/util/Map;

.field private final n:Ljava/util/Set;

.field private final o:Ljava/util/Set;

.field private transient p:Ljava/lang/String;

.field private q:Z

.field private r:Z

.field private final s:La/a/a/bl;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/bj;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/bj;->b:Ljava/util/logging/Logger;

    return-void
.end method

.method constructor <init>(La/a/g;)V
    .locals 6

    const/4 v0, 0x0

    invoke-direct {p0}, La/a/g;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->n:Ljava/util/Set;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v1}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->o:Ljava/util/Set;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, La/a/g;->o()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->c:Ljava/lang/String;

    invoke-virtual {p1}, La/a/g;->p()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->d:Ljava/lang/String;

    invoke-virtual {p1}, La/a/g;->q()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->e:Ljava/lang/String;

    invoke-virtual {p1}, La/a/g;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->f:Ljava/lang/String;

    invoke-virtual {p1}, La/a/g;->r()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->g:Ljava/lang/String;

    invoke-virtual {p1}, La/a/g;->i()I

    move-result v1

    iput v1, p0, La/a/a/bj;->i:I

    invoke-virtual {p1}, La/a/g;->k()I

    move-result v1

    iput v1, p0, La/a/a/bj;->j:I

    invoke-virtual {p1}, La/a/g;->j()I

    move-result v1

    iput v1, p0, La/a/a/bj;->k:I

    invoke-virtual {p1}, La/a/g;->l()[B

    move-result-object v1

    iput-object v1, p0, La/a/a/bj;->l:[B

    invoke-virtual {p1}, La/a/g;->n()Z

    move-result v1

    iput-boolean v1, p0, La/a/a/bj;->q:Z

    invoke-virtual {p1}, La/a/g;->h()[Ljava/net/Inet6Address;

    move-result-object v2

    array-length v3, v2

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_0

    aget-object v4, v2, v1

    iget-object v5, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, La/a/g;->g()[Ljava/net/Inet4Address;

    move-result-object v1

    array-length v2, v1

    :goto_1
    if-ge v0, v2, :cond_1

    aget-object v3, v1, v0

    iget-object v4, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    new-instance v0, La/a/a/bl;

    invoke-direct {v0, p0}, La/a/a/bl;-><init>(La/a/a/bj;)V

    iput-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ[B)V
    .locals 7

    invoke-static {p1, p2, p3}, La/a/a/bj;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    move-object v0, p0

    move v2, p4

    move v3, p5

    move v4, p6

    move v5, p7

    move-object v6, p8

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    return-void
.end method

.method constructor <init>(Ljava/util/Map;IIIZLjava/lang/String;)V
    .locals 7

    const/4 v6, 0x0

    check-cast v6, [B

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    iput-object p6, p0, La/a/a/bj;->h:Ljava/lang/String;

    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {v0, p6}, La/a/a/bj;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, La/a/a/bj;->l:[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unexpected exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public constructor <init>(Ljava/util/Map;IIIZLjava/util/Map;)V
    .locals 7

    invoke-static {p6}, La/a/a/bj;->b(Ljava/util/Map;)[B

    move-result-object v6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    return-void
.end method

.method constructor <init>(Ljava/util/Map;IIIZ[B)V
    .locals 2

    invoke-direct {p0}, La/a/g;-><init>()V

    invoke-static {p1}, La/a/a/bj;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    sget-object v0, La/a/h;->a:La/a/h;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, La/a/a/bj;->c:Ljava/lang/String;

    sget-object v0, La/a/h;->b:La/a/h;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, La/a/a/bj;->d:Ljava/lang/String;

    sget-object v0, La/a/h;->c:La/a/h;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, La/a/a/bj;->e:Ljava/lang/String;

    sget-object v0, La/a/h;->d:La/a/h;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, La/a/a/bj;->f:Ljava/lang/String;

    sget-object v0, La/a/h;->e:La/a/h;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, La/a/a/bj;->g:Ljava/lang/String;

    iput p2, p0, La/a/a/bj;->i:I

    iput p3, p0, La/a/a/bj;->j:I

    iput p4, p0, La/a/a/bj;->k:I

    iput-object p6, p0, La/a/a/bj;->l:[B

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/bj;->a(Z)V

    new-instance v0, La/a/a/bl;

    invoke-direct {v0, p0}, La/a/a/bl;-><init>(La/a/a/bj;)V

    iput-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    iput-boolean p5, p0, La/a/a/bj;->q:Z

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, La/a/a/bj;->n:Ljava/util/Set;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, La/a/a/bj;->o:Ljava/util/Set;

    return-void
.end method

.method private final G()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-gtz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-lez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static a(Ljava/lang/String;)Ljava/util/Map;
    .locals 11

    const/16 v9, 0x2e

    const/4 v6, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    const-string v5, ""

    const-string v0, ""

    const-string v4, ""

    const-string v1, "in-addr.arpa"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "ip6.arpa"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    const-string v0, "in-addr.arpa"

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "in-addr.arpa"

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    :goto_0
    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v0, ""

    move-object v4, v0

    move-object v0, v2

    move-object v2, v5

    :goto_1
    new-instance v5, Ljava/util/HashMap;

    const/4 v6, 0x5

    invoke-direct {v5, v6}, Ljava/util/HashMap;-><init>(I)V

    sget-object v6, La/a/h;->a:La/a/h;

    invoke-static {v1}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->b:La/a/h;

    invoke-interface {v5, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->c:La/a/h;

    invoke-static {v4}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->d:La/a/h;

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, La/a/h;->e:La/a/h;

    invoke-interface {v5, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :cond_1
    const-string v0, "ip6.arpa"

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_2
    const-string v1, "_"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v2, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {p0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    move-object v4, v2

    move-object v2, v5

    goto :goto_1

    :cond_3
    const-string v1, "_"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "_services"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    :cond_4
    const-string v1, "._"

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_b

    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v7, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v1, v8, :cond_b

    add-int/lit8 v1, v7, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {p0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_2
    const-string v7, "._"

    invoke-virtual {v1, v7}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    if-lez v7, :cond_5

    add-int/lit8 v3, v7, 0x2

    invoke-virtual {v1, v9, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    invoke-virtual {p0, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_5
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, "."

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v2

    add-int/lit8 v7, v7, 0x2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    const-string v9, "."

    invoke-virtual {v1, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x1

    :goto_3
    sub-int v1, v8, v1

    if-le v1, v7, :cond_9

    invoke-virtual {p0, v7, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_4
    if-lez v2, :cond_7

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :goto_5
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v7, "._sub"

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_8

    add-int/lit8 v5, v4, 0x5

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    move-object v10, v4

    move-object v4, v2

    move-object v2, v10

    goto/16 :goto_1

    :cond_6
    move v1, v6

    goto :goto_3

    :cond_7
    const-string v2, ""

    goto :goto_5

    :cond_8
    move-object v4, v2

    move-object v2, v5

    goto/16 :goto_1

    :cond_9
    move-object v1, v4

    goto :goto_4

    :cond_a
    move-object v1, v4

    goto :goto_5

    :cond_b
    move-object v1, v2

    goto/16 :goto_2
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 2

    invoke-static {p0}, La/a/a/bj;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, La/a/h;->d:La/a/h;

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->e:La/a/h;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, La/a/a/bj;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method protected static a(Ljava/util/Map;)Ljava/util/Map;
    .locals 3

    new-instance v1, Ljava/util/HashMap;

    const/4 v0, 0x5

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    sget-object v0, La/a/h;->a:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    sget-object v0, La/a/h;->a:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    const-string v0, "local"

    :cond_1
    invoke-static {v0}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, La/a/h;->a:La/a/h;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, La/a/h;->b:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, La/a/h;->b:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    const-string v0, "tcp"

    :cond_3
    invoke-static {v0}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, La/a/h;->b:La/a/h;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, La/a/h;->c:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, La/a/h;->c:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_2
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    const-string v0, ""

    :cond_5
    invoke-static {v0}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, La/a/h;->c:La/a/h;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, La/a/h;->d:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, La/a/h;->d:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_3
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_7

    :cond_6
    const-string v0, ""

    :cond_7
    invoke-static {v0}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, La/a/h;->d:La/a/h;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, La/a/h;->e:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, La/a/h;->e:La/a/h;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_4
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_9

    :cond_8
    const-string v0, ""

    :cond_9
    invoke-static {v0}, La/a/a/bj;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, La/a/h;->e:La/a/h;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_a
    const-string v0, "local"

    goto/16 :goto_0

    :cond_b
    const-string v0, "tcp"

    goto/16 :goto_1

    :cond_c
    const-string v0, ""

    goto :goto_2

    :cond_d
    const-string v0, ""

    goto :goto_3

    :cond_e
    const-string v0, ""

    goto :goto_4
.end method

.method static a(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_0

    const/16 v3, 0x7f

    if-gt v2, v3, :cond_0

    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/16 v3, 0x7ff

    if-le v2, v3, :cond_1

    shr-int/lit8 v3, v2, 0xc

    and-int/lit8 v3, v3, 0xf

    or-int/lit16 v3, v3, 0xe0

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    shr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0x3f

    or-int/lit16 v3, v3, 0x80

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    shr-int/lit8 v2, v2, 0x0

    and-int/lit8 v2, v2, 0x3f

    or-int/lit16 v2, v2, 0x80

    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    goto :goto_1

    :cond_1
    shr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0x1f

    or-int/lit16 v3, v3, 0xc0

    invoke-virtual {p0, v3}, Ljava/io/OutputStream;->write(I)V

    shr-int/lit8 v2, v2, 0x0

    and-int/lit8 v2, v2, 0x3f

    or-int/lit16 v2, v2, 0x80

    invoke-virtual {p0, v2}, Ljava/io/OutputStream;->write(I)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method private static b(Ljava/util/Map;)[B
    .locals 10

    const/4 v4, 0x0

    if-eqz p0, :cond_8

    :try_start_0
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x100

    invoke-direct {v5, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    new-instance v7, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x64

    invoke-direct {v7, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {v7, v1}, La/a/a/bj;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    if-nez v3, :cond_0

    :goto_1
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    array-length v7, v2

    const/16 v8, 0xff

    if-le v7, v8, :cond_5

    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot have individual values larger that 255 chars. Offending value: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_4

    const-string v1, ""

    :goto_2
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unexpected exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_0
    :try_start_1
    instance-of v2, v3, Ljava/lang/String;

    if-eqz v2, :cond_1

    const/16 v2, 0x3d

    invoke-virtual {v7, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    move-object v0, v3

    check-cast v0, Ljava/lang/String;

    move-object v2, v0

    invoke-static {v7, v2}, La/a/a/bj;->a(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    instance-of v2, v3, [B

    if-eqz v2, :cond_3

    move-object v0, v3

    check-cast v0, [B

    move-object v2, v0

    check-cast v2, [B

    array-length v8, v2

    if-lez v8, :cond_2

    const/16 v8, 0x3d

    invoke-virtual {v7, v8}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v8, 0x0

    array-length v9, v2

    invoke-virtual {v7, v2, v8, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    move-object v3, v4

    goto :goto_1

    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invalid property value: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_5
    array-length v1, v2

    int-to-byte v1, v1

    invoke-virtual {v5, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v1, 0x0

    array-length v3, v2

    invoke-virtual {v5, v2, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object v1

    :goto_3
    if-eqz v1, :cond_7

    array-length v2, v1

    if-lez v2, :cond_7

    :goto_4
    return-object v1

    :cond_7
    sget-object v1, La/a/a/t;->b:[B

    goto :goto_4

    :cond_8
    move-object v1, v4

    goto :goto_3
.end method

.method private static d(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v2, 0x1

    if-nez p0, :cond_1

    const-string v0, ""

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_3
    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method


# virtual methods
.method public A()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->f()Z

    move-result v0

    return v0
.end method

.method public B()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->g()Z

    move-result v0

    return v0
.end method

.method public C()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->h()Z

    move-result v0

    return v0
.end method

.method public D()La/a/a/bj;
    .locals 8

    const/4 v7, 0x0

    new-instance v0, La/a/a/bj;

    invoke-virtual {p0}, La/a/a/bj;->v()Ljava/util/Map;

    move-result-object v1

    iget v2, p0, La/a/a/bj;->i:I

    iget v3, p0, La/a/a/bj;->j:I

    iget v4, p0, La/a/a/bj;->k:I

    iget-boolean v5, p0, La/a/a/bj;->q:Z

    iget-object v6, p0, La/a/a/bj;->l:[B

    invoke-direct/range {v0 .. v6}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    invoke-virtual {p0}, La/a/a/bj;->h()[Ljava/net/Inet6Address;

    move-result-object v2

    array-length v3, v2

    move v1, v7

    :goto_0
    if-ge v1, v3, :cond_0

    aget-object v4, v2, v1

    iget-object v5, v0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, La/a/a/bj;->g()[Ljava/net/Inet4Address;

    move-result-object v2

    array-length v3, v2

    move v1, v7

    :goto_1
    if-ge v1, v3, :cond_1

    aget-object v4, v2, v1

    iget-object v5, v0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method public E()La/a/a/am;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->a()La/a/a/am;

    move-result-object v0

    return-object v0
.end method

.method public F()Z
    .locals 1

    iget-boolean v0, p0, La/a/a/bj;->r:Z

    return v0
.end method

.method a([BII)Ljava/lang/String;
    .locals 6

    const/4 v3, 0x0

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    add-int v5, p2, p3

    :goto_0
    if-ge p2, v5, :cond_3

    add-int/lit8 v1, p2, 0x1

    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v2, v0, 0x4

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    add-int/lit8 v2, v1, 0x1

    if-lt v2, p3, :cond_2

    move-object v0, v3

    :goto_1
    return-object v0

    :pswitch_1
    if-lt v1, p3, :cond_0

    move-object v0, v3

    goto :goto_1

    :cond_0
    and-int/lit8 v0, v0, 0x1f

    shl-int/lit8 v0, v0, 0x6

    add-int/lit8 v2, v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v0, v1

    move v1, v2

    :goto_2
    :pswitch_2
    int-to-char v0, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move p2, v1

    goto :goto_0

    :pswitch_3
    add-int/lit8 v2, v1, 0x2

    if-lt v2, p3, :cond_1

    move-object v0, v3

    goto :goto_1

    :cond_1
    and-int/lit8 v0, v0, 0xf

    shl-int/lit8 v0, v0, 0xc

    add-int/lit8 v2, v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit8 v1, v1, 0x3f

    shl-int/lit8 v1, v1, 0x6

    or-int/2addr v0, v1

    add-int/lit8 v1, v2, 0x1

    aget-byte v2, p1, v2

    and-int/lit8 v2, v2, 0x3f

    or-int/2addr v0, v2

    goto :goto_2

    :cond_2
    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x4

    add-int/lit8 v2, v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit8 v1, v1, 0xf

    or-int/2addr v0, v1

    move v1, v2

    goto :goto_2

    :cond_3
    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method public a(La/a/a/a/d;ZILa/a/a/aj;)Ljava/util/Collection;
    .locals 10

    const/4 v3, 0x0

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    sget-object v0, La/a/a/a/d;->g:La/a/a/a/d;

    if-eq p1, v0, :cond_0

    sget-object v0, La/a/a/a/d;->b:La/a/a/a/d;

    if-ne p1, v0, :cond_2

    :cond_0
    invoke-virtual {p0}, La/a/a/bj;->r()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, La/a/a/y;

    invoke-virtual {p0}, La/a/a/bj;->t()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v5

    move v4, p3

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    new-instance v0, La/a/a/y;

    invoke-virtual {p0}, La/a/a/bj;->b()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v5

    move v4, p3

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, La/a/a/z;

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    iget v5, p0, La/a/a/bj;->k:I

    iget v6, p0, La/a/a/bj;->j:I

    iget v7, p0, La/a/a/bj;->i:I

    invoke-virtual {p4}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v8

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v8}, La/a/a/z;-><init>(Ljava/lang/String;La/a/a/a/d;ZIIIILjava/lang/String;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, La/a/a/aa;

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v5

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, La/a/a/aa;-><init>(Ljava/lang/String;La/a/a/a/d;ZI[B)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-object v9
.end method

.method public a(La/a/a/a;JLa/a/a/c;)V
    .locals 5

    const/4 v1, 0x0

    const/4 v2, 0x1

    instance-of v0, p4, La/a/a/t;

    if-eqz v0, :cond_2

    invoke-virtual {p4, p2, p3}, La/a/a/c;->a(J)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, La/a/a/bk;->a:[I

    invoke-virtual {p4}, La/a/a/c;->e()La/a/a/a/e;

    move-result-object v3

    invoke-virtual {v3}, La/a/a/a/e;->ordinal()I

    move-result v3

    aget v0, v0, v3

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p0}, La/a/a/bj;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, La/a/a/bj;->E()La/a/a/am;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, La/a/a/bi;

    invoke-virtual {p0}, La/a/a/bj;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v0, v2, v3, p0}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    const-string v2, "ServiceInfoImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "event type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, La/a/f;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " sevice type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/bj;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "ServiceInfoImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "event name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, La/a/f;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " sevice name: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, La/a/a/am;->a(La/a/f;)V

    :cond_1
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :pswitch_0
    invoke-virtual {p4}, La/a/a/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, La/a/a/bj;->n:Ljava/util/Set;

    check-cast p4, La/a/a/u;

    invoke-virtual {p4}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet4Address;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v1, v2

    goto/16 :goto_0

    :pswitch_1
    invoke-virtual {p4}, La/a/a/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v1, p0, La/a/a/bj;->o:Ljava/util/Set;

    check-cast p4, La/a/a/u;

    invoke-virtual {p4}, La/a/a/u;->s()Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move v1, v2

    goto/16 :goto_0

    :pswitch_2
    invoke-virtual {p4}, La/a/a/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p4, La/a/a/z;

    iget-object v0, p0, La/a/a/bj;->h:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, La/a/a/bj;->h:Ljava/lang/String;

    invoke-virtual {p4}, La/a/a/z;->s()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    :cond_3
    move v0, v2

    :goto_1
    invoke-virtual {p4}, La/a/a/z;->s()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, La/a/a/bj;->h:Ljava/lang/String;

    invoke-virtual {p4}, La/a/a/z;->v()I

    move-result v3

    iput v3, p0, La/a/a/bj;->i:I

    invoke-virtual {p4}, La/a/a/z;->u()I

    move-result v3

    iput v3, p0, La/a/a/bj;->j:I

    invoke-virtual {p4}, La/a/a/z;->t()I

    move-result v3

    iput v3, p0, La/a/a/bj;->k:I

    if-eqz v0, :cond_6

    iget-object v0, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, La/a/a/bj;->h:Ljava/lang/String;

    sget-object v2, La/a/a/a/e;->b:La/a/a/a/e;

    sget-object v3, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p1, v0, v2, v3}, La/a/a/a;->b(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    invoke-virtual {p0, p1, p2, p3, v0}, La/a/a/bj;->a(La/a/a/a;JLa/a/a/c;)V

    goto :goto_2

    :cond_4
    move v0, v1

    goto :goto_1

    :cond_5
    iget-object v0, p0, La/a/a/bj;->h:Ljava/lang/String;

    sget-object v2, La/a/a/a/e;->C:La/a/a/a/e;

    sget-object v3, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p1, v0, v2, v3}, La/a/a/a;->b(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    invoke-virtual {p0, p1, p2, p3, v0}, La/a/a/bj;->a(La/a/a/a;JLa/a/a/c;)V

    goto :goto_3

    :cond_6
    move v1, v2

    goto/16 :goto_0

    :pswitch_3
    invoke-virtual {p4}, La/a/a/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p4, La/a/a/aa;

    invoke-virtual {p4}, La/a/a/aa;->s()[B

    move-result-object v0

    iput-object v0, p0, La/a/a/bj;->l:[B

    const/4 v0, 0x0

    iput-object v0, p0, La/a/a/bj;->m:Ljava/util/Map;

    move v1, v2

    goto/16 :goto_0

    :pswitch_4
    invoke-virtual {p0}, La/a/a/bj;->r()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p4}, La/a/a/c;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p4}, La/a/a/c;->a()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La/a/a/bj;->g:Ljava/lang/String;

    move v1, v2

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public a(La/a/a/am;)V
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1}, La/a/a/bl;->a(La/a/a/am;)V

    return-void
.end method

.method public a(La/a/a/b/a;La/a/a/a/g;)V
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1, p2}, La/a/a/bl;->a(La/a/a/b/a;La/a/a/a/g;)V

    return-void
.end method

.method a(Ljava/net/Inet4Address;)V
    .locals 1

    iget-object v0, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method a(Ljava/net/Inet6Address;)V
    .locals 1

    iget-object v0, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Z)V
    .locals 2

    iput-boolean p1, p0, La/a/a/bj;->r:Z

    iget-boolean v0, p0, La/a/a/bj;->r:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, La/a/a/bl;->c(La/a/a/b/a;)V

    :cond_0
    return-void
.end method

.method a([B)V
    .locals 1

    iput-object p1, p0, La/a/a/bj;->l:[B

    const/4 v0, 0x0

    iput-object v0, p0, La/a/a/bj;->m:Ljava/util/Map;

    return-void
.end method

.method public declared-synchronized a()Z
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, La/a/a/bj;->e()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, La/a/a/bj;->G()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v0

    array-length v0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    monitor-exit p0

    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public a(J)Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1, p2}, La/a/a/bl;->a(J)Z

    move-result v0

    return v0
.end method

.method public a(La/a/a/b/a;)Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1}, La/a/a/bl;->a(La/a/a/b/a;)Z

    move-result v0

    return v0
.end method

.method public b()Ljava/lang/String;
    .locals 6

    invoke-virtual {p0}, La/a/a/bj;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/bj;->p()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, La/a/a/bj;->q()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0

    :cond_1
    const-string v0, ""

    goto :goto_1
.end method

.method public b(La/a/a/b/a;)V
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1}, La/a/a/bl;->b(La/a/a/b/a;)V

    return-void
.end method

.method b(Ljava/lang/String;)V
    .locals 1

    iput-object p1, p0, La/a/a/bj;->f:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, La/a/a/bj;->p:Ljava/lang/String;

    return-void
.end method

.method public b(J)Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1, p2}, La/a/a/bl;->b(J)Z

    move-result v0

    return v0
.end method

.method public b(La/a/a/b/a;La/a/a/a/g;)Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0, p1, p2}, La/a/a/bl;->b(La/a/a/b/a;La/a/a/a/g;)Z

    move-result v0

    return v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->f:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->f:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, La/a/a/bj;->h:Ljava/lang/String;

    return-void
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, La/a/a/bj;->D()La/a/a/bj;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .locals 6

    invoke-virtual {p0}, La/a/a/bj;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/bj;->p()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, La/a/a/bj;->q()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0

    :cond_1
    const-string v0, ""

    goto :goto_1

    :cond_2
    const-string v0, ""

    goto :goto_2
.end method

.method public e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->h:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->h:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, La/a/a/bj;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v0

    check-cast p1, La/a/a/bj;

    invoke-virtual {p1}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public f()[Ljava/net/InetAddress;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    iget-object v2, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/net/InetAddress;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/net/InetAddress;

    return-object v0
.end method

.method public g()[Ljava/net/Inet4Address;
    .locals 2

    iget-object v0, p0, La/a/a/bj;->n:Ljava/util/Set;

    iget-object v1, p0, La/a/a/bj;->n:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/net/Inet4Address;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/net/Inet4Address;

    return-object v0
.end method

.method public h()[Ljava/net/Inet6Address;
    .locals 2

    iget-object v0, p0, La/a/a/bj;->o:Ljava/util/Set;

    iget-object v1, p0, La/a/a/bj;->o:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/net/Inet6Address;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/net/Inet6Address;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public i()I
    .locals 1

    iget v0, p0, La/a/a/bj;->i:I

    return v0
.end method

.method public j()I
    .locals 1

    iget v0, p0, La/a/a/bj;->k:I

    return v0
.end method

.method public k()I
    .locals 1

    iget v0, p0, La/a/a/bj;->j:I

    return v0
.end method

.method public l()[B
    .locals 1

    iget-object v0, p0, La/a/a/bj;->l:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->l:[B

    array-length v0, v0

    if-lez v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->l:[B

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, La/a/a/t;->b:[B

    goto :goto_0
.end method

.method public m()Ljava/util/Enumeration;
    .locals 2

    invoke-virtual {p0}, La/a/a/bj;->w()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    :goto_0
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1, v0}, Ljava/util/Vector;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    goto :goto_0
.end method

.method public n()Z
    .locals 1

    iget-boolean v0, p0, La/a/a/bj;->q:Z

    return v0
.end method

.method public o()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->c:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->c:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "local"

    goto :goto_0
.end method

.method public p()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->d:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->d:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, "tcp"

    goto :goto_0
.end method

.method public q()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->e:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->e:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public r()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->g:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/bj;->g:Ljava/lang/String;

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public synthetic s()La/a/g;
    .locals 1

    invoke-virtual {p0}, La/a/a/bj;->D()La/a/a/bj;

    move-result-object v0

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, La/a/a/bj;->r()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "._sub."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/bj;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "@"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "name: \'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/bj;->t()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' address: \'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bj;->f()[Ljava/net/InetAddress;

    move-result-object v2

    array-length v0, v2

    if-lez v0, :cond_1

    array-length v3, v2

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v3, :cond_2

    aget-object v4, v2, v0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v4, 0x3a

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bj;->i()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    const-string v0, ""

    goto :goto_0

    :cond_1
    const-string v0, "(null):"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bj;->i()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_2
    const-string v0, "\' status: \'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bj;->n()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "\' is persistent,"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " has "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bj;->a()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, ""

    :goto_3
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "data"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_6

    invoke-virtual {p0}, La/a/a/bj;->w()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\t"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v5, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_3
    const-string v0, "\',"

    goto :goto_2

    :cond_4
    const-string v0, "NO "

    goto :goto_3

    :cond_5
    const-string v0, " empty"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    const/16 v0, 0x5d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/bj;->p:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La/a/a/bj;->p:Ljava/lang/String;

    :cond_0
    iget-object v0, p0, La/a/a/bj;->p:Ljava/lang/String;

    return-object v0
.end method

.method public v()Ljava/util/Map;
    .locals 3

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sget-object v1, La/a/h;->a:La/a/h;

    invoke-virtual {p0}, La/a/a/bj;->o()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->b:La/a/h;

    invoke-virtual {p0}, La/a/a/bj;->p()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->c:La/a/h;

    invoke-virtual {p0}, La/a/a/bj;->q()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->d:La/a/h;

    invoke-virtual {p0}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, La/a/h;->e:La/a/h;

    invoke-virtual {p0}, La/a/a/bj;->r()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method declared-synchronized w()Ljava/util/Map;
    .locals 10

    const/4 v2, 0x0

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, La/a/a/bj;->m:Ljava/util/Map;

    if-nez v0, :cond_2

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v3, Ljava/util/Hashtable;

    invoke-direct {v3}, Ljava/util/Hashtable;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v1, v2

    :goto_0
    :try_start_1
    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v0

    array-length v0, v0

    if-ge v1, v0, :cond_1

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v4

    add-int/lit8 v0, v1, 0x1

    aget-byte v1, v4, v1

    and-int/lit16 v4, v1, 0xff

    if-eqz v4, :cond_0

    add-int v1, v0, v4

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v5

    array-length v5, v5

    if-le v1, v5, :cond_3

    :cond_0
    invoke-virtual {v3}, Ljava/util/Hashtable;->clear()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    :goto_1
    :try_start_2
    iput-object v3, p0, La/a/a/bj;->m:Ljava/util/Map;

    :cond_2
    iget-object v0, p0, La/a/a/bj;->m:Ljava/util/Map;

    if-eqz v0, :cond_7

    iget-object v0, p0, La/a/a/bj;->m:Ljava/util/Map;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_2
    monitor-exit p0

    return-object v0

    :cond_3
    move v1, v2

    :goto_3
    if-ge v1, v4, :cond_4

    :try_start_3
    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v5

    add-int v6, v0, v1

    aget-byte v5, v5, v6

    const/16 v6, 0x3d

    if-eq v5, v6, :cond_4

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v5

    invoke-virtual {p0, v5, v0, v1}, La/a/a/bj;->a([BII)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_5

    invoke-virtual {v3}, Ljava/util/Hashtable;->clear()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v0

    :try_start_4
    sget-object v1, La/a/a/bj;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v4, "Malformed TXT Field "

    invoke-virtual {v1, v2, v4, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_5
    if-ne v1, v4, :cond_6

    :try_start_5
    sget-object v1, La/a/a/bj;->a:[B

    invoke-virtual {v3, v5, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    move v1, v0

    goto :goto_0

    :cond_6
    add-int/lit8 v1, v1, 0x1

    sub-int v6, v4, v1

    new-array v6, v6, [B

    invoke-virtual {p0}, La/a/a/bj;->l()[B

    move-result-object v7

    add-int v8, v0, v1

    const/4 v9, 0x0

    sub-int v1, v4, v1

    invoke-static {v7, v8, v6, v9, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v3, v5, v6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    add-int/2addr v0, v4

    goto :goto_4

    :cond_7
    :try_start_6
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-result-object v0

    goto :goto_2
.end method

.method public x()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->b()Z

    move-result v0

    return v0
.end method

.method public y()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->c()Z

    move-result v0

    return v0
.end method

.method public z()Z
    .locals 1

    iget-object v0, p0, La/a/a/bj;->s:La/a/a/bl;

    invoke-virtual {v0}, La/a/a/bl;->e()Z

    move-result v0

    return v0
.end method
