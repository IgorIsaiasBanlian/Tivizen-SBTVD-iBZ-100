.class public La/a/a/k;
.super La/a/a/c;


# static fields
.field private static b:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/k;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/k;->b:Ljava/util/logging/Logger;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, La/a/a/c;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    return-void
.end method

.method public static a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;
    .locals 2

    sget-object v0, La/a/a/l;->a:[I

    invoke-virtual {p1}, La/a/a/a/e;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    new-instance v0, La/a/a/k;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/k;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    :goto_0
    return-object v0

    :pswitch_0
    new-instance v0, La/a/a/n;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/n;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_1
    new-instance v0, La/a/a/o;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/o;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_2
    new-instance v0, La/a/a/o;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/o;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_3
    new-instance v0, La/a/a/m;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/m;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_4
    new-instance v0, La/a/a/p;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/p;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_5
    new-instance v0, La/a/a/q;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/q;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_6
    new-instance v0, La/a/a/r;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/r;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    :pswitch_7
    new-instance v0, La/a/a/s;

    invoke-direct {v0, p0, p1, p2, p3}, La/a/a/s;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
    .end packed-switch
.end method


# virtual methods
.method public a(La/a/a/am;Ljava/util/Set;)V
    .locals 0

    return-void
.end method

.method protected a(La/a/a/am;Ljava/util/Set;La/a/a/bj;)V
    .locals 4

    const/16 v3, 0xe10

    const/4 v2, 0x1

    if-eqz p3, :cond_2

    invoke-virtual {p3}, La/a/a/bj;->C()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, La/a/a/k;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/k;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, La/a/a/bj;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/k;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, La/a/a/bj;->t()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/k;->f()La/a/a/a/d;

    move-result-object v1

    invoke-virtual {v0, v1, v2, v3}, La/a/a/aj;->a(La/a/a/a/d;ZI)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, La/a/a/k;->f()La/a/a/a/d;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v1

    invoke-virtual {p3, v0, v2, v3, v1}, La/a/a/bj;->a(La/a/a/a/d;ZILa/a/a/aj;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_1
    sget-object v0, La/a/a/k;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, La/a/a/k;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " DNSQuestion("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/k;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ").addAnswersForServiceInfo(): info: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public a(Ljava/lang/StringBuilder;)V
    .locals 0

    return-void
.end method

.method public a(J)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public a(La/a/a/am;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method f(La/a/a/c;)Z
    .locals 2

    invoke-virtual {p0, p1}, La/a/a/k;->c(La/a/a/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, La/a/a/k;->d(La/a/a/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/k;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/c;->b()Ljava/lang/String;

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
