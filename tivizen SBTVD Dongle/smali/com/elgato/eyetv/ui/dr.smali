.class public final enum Lcom/elgato/eyetv/ui/dr;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/elgato/eyetv/ui/dr;

.field public static final enum b:Lcom/elgato/eyetv/ui/dr;

.field public static final enum c:Lcom/elgato/eyetv/ui/dr;

.field public static final enum d:Lcom/elgato/eyetv/ui/dr;

.field public static final enum e:Lcom/elgato/eyetv/ui/dr;

.field public static final enum f:Lcom/elgato/eyetv/ui/dr;

.field private static final synthetic g:[Lcom/elgato/eyetv/ui/dr;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/elgato/eyetv/ui/dr;

    const-string v1, "DATE_NEWEST_FIRST"

    invoke-direct {v0, v1, v3}, Lcom/elgato/eyetv/ui/dr;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->a:Lcom/elgato/eyetv/ui/dr;

    new-instance v0, Lcom/elgato/eyetv/ui/dr;

    const-string v1, "DATE_OLDEST_FIRST"

    invoke-direct {v0, v1, v4}, Lcom/elgato/eyetv/ui/dr;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->b:Lcom/elgato/eyetv/ui/dr;

    new-instance v0, Lcom/elgato/eyetv/ui/dr;

    const-string v1, "TITLE_AZ"

    invoke-direct {v0, v1, v5}, Lcom/elgato/eyetv/ui/dr;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->c:Lcom/elgato/eyetv/ui/dr;

    new-instance v0, Lcom/elgato/eyetv/ui/dr;

    const-string v1, "TITLE_ZA"

    invoke-direct {v0, v1, v6}, Lcom/elgato/eyetv/ui/dr;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->d:Lcom/elgato/eyetv/ui/dr;

    new-instance v0, Lcom/elgato/eyetv/ui/dr;

    const-string v1, "DURATION_SHORTEST_FIRST"

    invoke-direct {v0, v1, v7}, Lcom/elgato/eyetv/ui/dr;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->e:Lcom/elgato/eyetv/ui/dr;

    new-instance v0, Lcom/elgato/eyetv/ui/dr;

    const-string v1, "DURATION_LONGEST_FIRST"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/ui/dr;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->f:Lcom/elgato/eyetv/ui/dr;

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/elgato/eyetv/ui/dr;

    sget-object v1, Lcom/elgato/eyetv/ui/dr;->a:Lcom/elgato/eyetv/ui/dr;

    aput-object v1, v0, v3

    sget-object v1, Lcom/elgato/eyetv/ui/dr;->b:Lcom/elgato/eyetv/ui/dr;

    aput-object v1, v0, v4

    sget-object v1, Lcom/elgato/eyetv/ui/dr;->c:Lcom/elgato/eyetv/ui/dr;

    aput-object v1, v0, v5

    sget-object v1, Lcom/elgato/eyetv/ui/dr;->d:Lcom/elgato/eyetv/ui/dr;

    aput-object v1, v0, v6

    sget-object v1, Lcom/elgato/eyetv/ui/dr;->e:Lcom/elgato/eyetv/ui/dr;

    aput-object v1, v0, v7

    const/4 v1, 0x5

    sget-object v2, Lcom/elgato/eyetv/ui/dr;->f:Lcom/elgato/eyetv/ui/dr;

    aput-object v2, v0, v1

    sput-object v0, Lcom/elgato/eyetv/ui/dr;->g:[Lcom/elgato/eyetv/ui/dr;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/elgato/eyetv/ui/dr;
    .locals 1

    const-class v0, Lcom/elgato/eyetv/ui/dr;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/dr;

    return-object v0
.end method

.method public static values()[Lcom/elgato/eyetv/ui/dr;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/ui/dr;->g:[Lcom/elgato/eyetv/ui/dr;

    invoke-virtual {v0}, [Lcom/elgato/eyetv/ui/dr;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/dr;

    return-object v0
.end method
