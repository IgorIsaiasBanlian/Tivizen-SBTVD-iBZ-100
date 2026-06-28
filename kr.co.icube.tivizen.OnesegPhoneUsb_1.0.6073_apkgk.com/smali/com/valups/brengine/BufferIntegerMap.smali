.class public Lcom/valups/brengine/BufferIntegerMap;
.super Ljava/lang/Object;
.source "BufferIntegerMap.java"


# static fields
.field private static internalMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray",
            "<[B>;"
        }
    .end annotation
.end field

.field static nextIV:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 7
    const/4 v0, 0x1

    sput v0, Lcom/valups/brengine/BufferIntegerMap;->nextIV:I

    .line 8
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lcom/valups/brengine/BufferIntegerMap;->internalMap:Landroid/util/SparseArray;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addBuffer([B)I
    .locals 2
    .param p0, "buffer"    # [B

    .prologue
    .line 17
    sget v0, Lcom/valups/brengine/BufferIntegerMap;->nextIV:I

    .line 18
    .local v0, "iv":I
    invoke-static {v0, p0}, Lcom/valups/brengine/BufferIntegerMap;->addBuffer(I[B)V

    .line 19
    sget v1, Lcom/valups/brengine/BufferIntegerMap;->nextIV:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/valups/brengine/BufferIntegerMap;->nextIV:I

    .line 20
    return v0
.end method

.method public static addBuffer(I[B)V
    .locals 1
    .param p0, "iv"    # I
    .param p1, "buffer"    # [B

    .prologue
    .line 25
    sget-object v0, Lcom/valups/brengine/BufferIntegerMap;->internalMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p0, p1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 26
    return-void
.end method

.method public static getBuffer(I)[B
    .locals 1
    .param p0, "iv"    # I

    .prologue
    .line 30
    sget-object v0, Lcom/valups/brengine/BufferIntegerMap;->internalMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public static reset()V
    .locals 1

    .prologue
    .line 12
    sget-object v0, Lcom/valups/brengine/BufferIntegerMap;->internalMap:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 13
    return-void
.end method
