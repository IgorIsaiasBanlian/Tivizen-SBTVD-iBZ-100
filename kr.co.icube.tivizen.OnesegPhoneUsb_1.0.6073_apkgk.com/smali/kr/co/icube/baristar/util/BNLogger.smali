.class public final Lkr/co/icube/baristar/util/BNLogger;
.super Ljava/lang/Object;
.source "BNLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    }
.end annotation


# static fields
.field public static prefix:Ljava/lang/String;

.field private static useErrorLog:Z

.field private static useInfoLog:Z

.field private static useTraceLog:Z

.field private static useWarnLog:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 123
    const-string v0, "@#@# "

    sput-object v0, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    .line 125
    sput-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    .line 128
    sput-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    .line 131
    sput-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useWarnLog:Z

    .line 134
    sput-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useErrorLog:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 9
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 202
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    if-nez v1, :cond_0

    .line 221
    :goto_0
    return-void

    .line 206
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 208
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    if-eqz p1, :cond_1

    array-length v1, p1

    if-gtz v1, :cond_2

    .line 210
    :cond_1
    const-string v1, "\t>> FUNC CALL   << - %s.%s (%s, %d)"

    new-array v2, v8, [Ljava/lang/Object;

    .line 211
    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v3, v2, v4

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v3, v2, v5

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v3, v2, v6

    iget v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    .line 210
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 217
    :cond_2
    const-string v1, "\t>> FUNC CALL   << - %s.%s (%s, %d) [%s]"

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    .line 218
    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v3, v2, v4

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v3, v2, v5

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v3, v2, v6

    iget v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-static {p1}, Lkr/co/icube/baristar/util/BNLogger;->combineArgumentString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v8

    .line 217
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 216
    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static varargs FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 9
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 251
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    if-nez v1, :cond_0

    .line 268
    :goto_0
    return-void

    .line 254
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 256
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    if-eqz p1, :cond_1

    array-length v1, p1

    if-gtz v1, :cond_2

    .line 258
    :cond_1
    const-string v1, "\t__ FUNC RETURN << - %s.%s (%s, %d)"

    new-array v2, v8, [Ljava/lang/Object;

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v3, v2, v4

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v3, v2, v5

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v3, v2, v6

    iget v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 264
    :cond_2
    const-string v1, "\t__ FUNC RETURN << - %s.%s (%s, %d) [%s]"

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    .line 265
    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v3, v2, v4

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v3, v2, v5

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v3, v2, v6

    iget v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    invoke-static {p1}, Lkr/co/icube/baristar/util/BNLogger;->combineArgumentString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v8

    .line 264
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 263
    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static FUNCTION_RETURN_NEXT(Ljava/lang/String;)V
    .locals 5
    .param p0, "tag"    # Ljava/lang/String;

    .prologue
    .line 275
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    if-nez v1, :cond_0

    .line 281
    :goto_0
    return-void

    .line 278
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 280
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    const-string v1, "\t__ FUNC RETURN NEXT << - %s.%s (%s, %d)"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    iget v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static varargs FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 10
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 228
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    if-nez v1, :cond_0

    .line 245
    :goto_0
    return-void

    .line 231
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 233
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    if-eqz p1, :cond_1

    array-length v1, p1

    if-gtz v1, :cond_2

    .line 235
    :cond_1
    const-string v1, "\tFUNC START >> - %s.%s (%s, %d)"

    new-array v2, v9, [Ljava/lang/Object;

    .line 236
    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v3, v2, v5

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v3, v2, v6

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v3, v2, v7

    iget v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    .line 235
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 241
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\t FUNC START  >> - %s.%s (%s, %d) [%s]"

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    .line 242
    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v4, v3, v5

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v4, v3, v6

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v4, v3, v7

    iget v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v8

    invoke-static {p1}, Lkr/co/icube/baristar/util/BNLogger;->combineArgumentString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v9

    .line 241
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private static varargs combineArgumentString([Ljava/lang/Object;)Ljava/lang/String;
    .locals 6
    .param p0, "args"    # [Ljava/lang/Object;

    .prologue
    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x64

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 184
    .local v1, "sb":Ljava/lang/StringBuilder;
    array-length v3, p0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v3, :cond_0

    .line 195
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 184
    :cond_0
    aget-object v0, p0, v2

    .line 186
    .local v0, "obj":Ljava/lang/Object;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_1

    .line 187
    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    :cond_1
    if-nez v0, :cond_2

    .line 190
    const-string v4, "[null]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 192
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method

.method public static e(Ljava/lang/String;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;

    .prologue
    .line 347
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    if-nez v1, :cond_0

    .line 354
    :goto_0
    return-void

    .line 350
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 353
    .local v0, "ret":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[%s] (%s, %d)"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static varargs e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msgFormat"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .prologue
    .line 390
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useErrorLog:Z

    if-nez v1, :cond_0

    .line 396
    :goto_0
    return-void

    .line 393
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 395
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%s [%s.%s - %s, %d]"

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x4

    iget v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static getCodePosition()Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    .locals 1

    .prologue
    .line 161
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    return-object v0
.end method

.method private static getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    .locals 5

    .prologue
    .line 167
    new-instance v2, Ljava/lang/Throwable;

    invoke-direct {v2}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    const/4 v3, 0x2

    aget-object v1, v2, v3

    .line 169
    .local v1, "traceInfo":Ljava/lang/StackTraceElement;
    new-instance v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    invoke-direct {v0}, Lkr/co/icube/baristar/util/BNLogger$CodePosition;-><init>()V

    .line 171
    .local v0, "res":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    .line 172
    iget-object v2, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    iget-object v3, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    const/16 v4, 0x2e

    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    .line 173
    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    .line 174
    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    .line 175
    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v2

    iput v2, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    .line 177
    return-object v0
.end method

.method public static getHashStr(Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .param p0, "arg"    # Ljava/lang/Object;

    .prologue
    .line 140
    if-nez p0, :cond_0

    .line 141
    const-string v0, "null"

    .line 143
    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static i(Ljava/lang/String;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;

    .prologue
    .line 311
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    if-nez v1, :cond_0

    .line 318
    :goto_0
    return-void

    .line 314
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 317
    .local v0, "ret":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[%s] (%s, %d)"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static varargs i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msgFormat"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .prologue
    .line 358
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    if-nez v1, :cond_0

    .line 364
    :goto_0
    return-void

    .line 361
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 363
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[%s]"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static setUseErrorLog(Z)V
    .locals 0
    .param p0, "enable"    # Z

    .prologue
    .line 135
    sput-boolean p0, Lkr/co/icube/baristar/util/BNLogger;->useErrorLog:Z

    return-void
.end method

.method public static setUseInfoLog(Z)V
    .locals 0
    .param p0, "enable"    # Z

    .prologue
    .line 129
    sput-boolean p0, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    return-void
.end method

.method public static setUseTraceLog(Z)V
    .locals 0
    .param p0, "enable"    # Z

    .prologue
    .line 126
    sput-boolean p0, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    return-void
.end method

.method public static setUseWarnLog(Z)V
    .locals 0
    .param p0, "enable"    # Z

    .prologue
    .line 132
    sput-boolean p0, Lkr/co/icube/baristar/util/BNLogger;->useWarnLog:Z

    return-void
.end method

.method public static varargs tracei(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 9
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .prologue
    const/4 v3, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 289
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useTraceLog:Z

    if-nez v1, :cond_0

    .line 304
    :goto_0
    return-void

    .line 292
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 294
    .local v0, "ret":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    if-eqz p1, :cond_1

    array-length v1, p1

    if-gtz v1, :cond_2

    .line 296
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[FUNCTION START] %s.%s (%s, %d)"

    new-array v3, v3, [Ljava/lang/Object;

    .line 297
    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v4, v3, v5

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v4, v3, v6

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v4, v3, v7

    iget v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v8

    .line 296
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 301
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[FUNCTION START] %s.%s (%s, %d)"

    new-array v3, v3, [Ljava/lang/Object;

    .line 302
    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v4, v3, v5

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v4, v3, v6

    iget-object v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v4, v3, v7

    iget v4, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v8

    .line 301
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static v(Ljava/lang/String;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;

    .prologue
    .line 323
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    if-nez v1, :cond_0

    .line 330
    :goto_0
    return-void

    .line 326
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 329
    .local v0, "ret":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[%s] (%s, %d)"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static varargs v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 2
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msgFormat"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .prologue
    .line 369
    sget-boolean v0, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    if-nez v0, :cond_0

    .line 373
    :goto_0
    return-void

    .line 372
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static w(Ljava/lang/String;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;

    .prologue
    .line 335
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useInfoLog:Z

    if-nez v1, :cond_0

    .line 342
    :goto_0
    return-void

    .line 338
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 341
    .local v0, "ret":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "[%s] (%s, %d)"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static varargs w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 6
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "msgFormat"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .prologue
    .line 378
    sget-boolean v1, Lkr/co/icube/baristar/util/BNLogger;->useWarnLog:Z

    if-nez v1, :cond_0

    .line 384
    :goto_0
    return-void

    .line 381
    :cond_0
    invoke-static {}, Lkr/co/icube/baristar/util/BNLogger;->getCodePositionInternal()Lkr/co/icube/baristar/util/BNLogger$CodePosition;

    move-result-object v0

    .line 383
    .local v0, "callerPos":Lkr/co/icube/baristar/util/BNLogger$CodePosition;
    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lkr/co/icube/baristar/util/BNLogger;->prefix:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%s [%s.%s - %s, %d]"

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->className:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x2

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->methodName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x3

    iget-object v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->fileName:Ljava/lang/String;

    aput-object v5, v3, v4

    const/4 v4, 0x4

    iget v5, v0, Lkr/co/icube/baristar/util/BNLogger$CodePosition;->lineNumber:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
