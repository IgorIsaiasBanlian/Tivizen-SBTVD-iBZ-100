.class public abstract La/a/a/b/a/a;
.super La/a/a/b/a;


# static fields
.field private static b:Ljava/util/logging/Logger;


# instance fields
.field protected a:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/b/a/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/b/a/a;->b:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>(La/a/a/am;)V
    .locals 1

    invoke-direct {p0, p1}, La/a/a/b/a;-><init>(La/a/a/am;)V

    const/4 v0, 0x0

    iput v0, p0, La/a/a/b/a/a;->a:I

    return-void
.end method


# virtual methods
.method protected abstract a(La/a/a/i;)La/a/a/i;
.end method

.method public a(Ljava/util/Timer;)V
    .locals 6

    const-wide/16 v2, 0xe1

    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->r()Z

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p1

    move-object v1, p0

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_0
    return-void
.end method

.method protected abstract b(La/a/a/i;)La/a/a/i;
.end method

.method protected abstract c()Ljava/lang/String;
.end method

.method public run()V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->r()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    invoke-virtual {p0}, La/a/a/b/a/a;->cancel()Z

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget v0, p0, La/a/a/b/a/a;->a:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, La/a/a/b/a/a;->a:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_5

    sget-object v0, La/a/a/b/a/a;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, La/a/a/b/a/a;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/b/a/a;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".run() JmDNS "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, La/a/a/b/a/a;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_3
    new-instance v0, La/a/a/i;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, La/a/a/i;-><init>(I)V

    invoke-virtual {p0, v0}, La/a/a/b/a/a;->a(La/a/a/i;)La/a/a/i;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/am;->p()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, v0}, La/a/a/b/a/a;->b(La/a/a/i;)La/a/a/i;

    move-result-object v0

    :cond_4
    invoke-virtual {v0}, La/a/a/i;->v()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v1

    invoke-virtual {v1, v0}, La/a/a/am;->a(La/a/a/i;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/b/a/a;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/b/a/a;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".run() exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0}, La/a/a/b/a/a;->a()La/a/a/am;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/am;->z()V

    goto/16 :goto_0

    :cond_5
    :try_start_1
    invoke-virtual {p0}, La/a/a/b/a/a;->cancel()Z
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, La/a/a/b/a;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " count: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, La/a/a/b/a/a;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
