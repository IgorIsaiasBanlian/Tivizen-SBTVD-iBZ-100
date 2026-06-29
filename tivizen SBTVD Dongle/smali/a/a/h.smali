.class public final enum La/a/h;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:La/a/h;

.field public static final enum b:La/a/h;

.field public static final enum c:La/a/h;

.field public static final enum d:La/a/h;

.field public static final enum e:La/a/h;

.field private static final synthetic f:[La/a/h;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, La/a/h;

    const-string v1, "Domain"

    invoke-direct {v0, v1, v2}, La/a/h;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/h;->a:La/a/h;

    new-instance v0, La/a/h;

    const-string v1, "Protocol"

    invoke-direct {v0, v1, v3}, La/a/h;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/h;->b:La/a/h;

    new-instance v0, La/a/h;

    const-string v1, "Application"

    invoke-direct {v0, v1, v4}, La/a/h;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/h;->c:La/a/h;

    new-instance v0, La/a/h;

    const-string v1, "Instance"

    invoke-direct {v0, v1, v5}, La/a/h;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/h;->d:La/a/h;

    new-instance v0, La/a/h;

    const-string v1, "Subtype"

    invoke-direct {v0, v1, v6}, La/a/h;-><init>(Ljava/lang/String;I)V

    sput-object v0, La/a/h;->e:La/a/h;

    const/4 v0, 0x5

    new-array v0, v0, [La/a/h;

    sget-object v1, La/a/h;->a:La/a/h;

    aput-object v1, v0, v2

    sget-object v1, La/a/h;->b:La/a/h;

    aput-object v1, v0, v3

    sget-object v1, La/a/h;->c:La/a/h;

    aput-object v1, v0, v4

    sget-object v1, La/a/h;->d:La/a/h;

    aput-object v1, v0, v5

    sget-object v1, La/a/h;->e:La/a/h;

    aput-object v1, v0, v6

    sput-object v0, La/a/h;->f:[La/a/h;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)La/a/h;
    .locals 1

    const-class v0, La/a/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, La/a/h;

    return-object v0
.end method

.method public static values()[La/a/h;
    .locals 1

    sget-object v0, La/a/h;->f:[La/a/h;

    invoke-virtual {v0}, [La/a/h;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La/a/h;

    return-object v0
.end method
