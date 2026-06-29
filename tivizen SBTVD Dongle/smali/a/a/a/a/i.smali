.class final enum La/a/a/a/i;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:La/a/a/a/i;

.field public static final enum b:La/a/a/a/i;

.field public static final enum c:La/a/a/a/i;

.field public static final enum d:La/a/a/a/i;

.field public static final enum e:La/a/a/a/i;

.field public static final enum f:La/a/a/a/i;

.field public static final enum g:La/a/a/a/i;

.field private static final synthetic h:[La/a/a/a/i;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, La/a/a/a/i;

    const-string v1, "probing"

    invoke-direct {v0, v1, v3}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->a:La/a/a/a/i;

    new-instance v0, La/a/a/a/i;

    const-string v1, "announcing"

    invoke-direct {v0, v1, v4}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->b:La/a/a/a/i;

    new-instance v0, La/a/a/a/i;

    const-string v1, "announced"

    invoke-direct {v0, v1, v5}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->c:La/a/a/a/i;

    new-instance v0, La/a/a/a/i;

    const-string v1, "canceling"

    invoke-direct {v0, v1, v6}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->d:La/a/a/a/i;

    new-instance v0, La/a/a/a/i;

    const-string v1, "canceled"

    invoke-direct {v0, v1, v7}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->e:La/a/a/a/i;

    new-instance v0, La/a/a/a/i;

    const-string v1, "closing"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->f:La/a/a/a/i;

    new-instance v0, La/a/a/a/i;

    const-string v1, "closed"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, La/a/a/a/i;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/a/a/i;->g:La/a/a/a/i;

    const/4 v0, 0x7

    new-array v0, v0, [La/a/a/a/i;

    sget-object v1, La/a/a/a/i;->a:La/a/a/a/i;

    aput-object v1, v0, v3

    sget-object v1, La/a/a/a/i;->b:La/a/a/a/i;

    aput-object v1, v0, v4

    sget-object v1, La/a/a/a/i;->c:La/a/a/a/i;

    aput-object v1, v0, v5

    sget-object v1, La/a/a/a/i;->d:La/a/a/a/i;

    aput-object v1, v0, v6

    sget-object v1, La/a/a/a/i;->e:La/a/a/a/i;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, La/a/a/a/i;->f:La/a/a/a/i;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, La/a/a/a/i;->g:La/a/a/a/i;

    aput-object v2, v0, v1

    sput-object v0, La/a/a/a/i;->h:[La/a/a/a/i;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)La/a/a/a/i;
    .locals 1

    const-class v0, La/a/a/a/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, La/a/a/a/i;

    return-object v0
.end method

.method public static values()[La/a/a/a/i;
    .locals 1

    sget-object v0, La/a/a/a/i;->h:[La/a/a/a/i;

    invoke-virtual {v0}, [La/a/a/a/i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La/a/a/a/i;

    return-object v0
.end method
