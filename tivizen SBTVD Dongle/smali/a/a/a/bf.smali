.class public final enum La/a/a/bf;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:La/a/a/bf;

.field public static final enum b:La/a/a/bf;

.field private static final synthetic c:[La/a/a/bf;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, La/a/a/bf;

    const-string v1, "HOST"

    invoke-direct {v0, v1, v2}, La/a/a/bf;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/bf;->a:La/a/a/bf;

    new-instance v0, La/a/a/bf;

    const-string v1, "SERVICE"

    invoke-direct {v0, v1, v3}, La/a/a/bf;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/bf;->b:La/a/a/bf;

    const/4 v0, 0x2

    new-array v0, v0, [La/a/a/bf;

    sget-object v1, La/a/a/bf;->a:La/a/a/bf;

    aput-object v1, v0, v2

    sget-object v1, La/a/a/bf;->b:La/a/a/bf;

    aput-object v1, v0, v3

    sput-object v0, La/a/a/bf;->c:[La/a/a/bf;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)La/a/a/bf;
    .locals 1

    const-class v0, La/a/a/bf;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, La/a/a/bf;

    return-object v0
.end method

.method public static values()[La/a/a/bf;
    .locals 1

    sget-object v0, La/a/a/bf;->c:[La/a/a/bf;

    invoke-virtual {v0}, [La/a/a/bf;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La/a/a/bf;

    return-object v0
.end method
