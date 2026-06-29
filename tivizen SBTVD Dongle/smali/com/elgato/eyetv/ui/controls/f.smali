.class public final enum Lcom/elgato/eyetv/ui/controls/f;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/elgato/eyetv/ui/controls/f;

.field public static final enum b:Lcom/elgato/eyetv/ui/controls/f;

.field public static final enum c:Lcom/elgato/eyetv/ui/controls/f;

.field private static final synthetic e:[Lcom/elgato/eyetv/ui/controls/f;


# instance fields
.field private d:Lcom/elgato/eyetv/ui/controls/t;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/elgato/eyetv/ui/controls/f;

    const-string v1, "Edit"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x8

    sget v6, Lcom/elgato/eyetv/l;->button_remove:I

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/f;-><init>(Ljava/lang/String;IIIII)V

    sput-object v0, Lcom/elgato/eyetv/ui/controls/f;->a:Lcom/elgato/eyetv/ui/controls/f;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/f;

    const-string v1, "Common"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/16 v5, 0x8

    sget v6, Lcom/elgato/eyetv/l;->button_remove:I

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/f;-><init>(Ljava/lang/String;IIIII)V

    sput-object v0, Lcom/elgato/eyetv/ui/controls/f;->b:Lcom/elgato/eyetv/ui/controls/f;

    new-instance v0, Lcom/elgato/eyetv/ui/controls/f;

    const-string v1, "Confirmation"

    const/4 v2, 0x2

    const/16 v3, 0x8

    const/4 v4, 0x0

    const/4 v5, 0x0

    sget v6, Lcom/elgato/eyetv/l;->button_remove_rotated:I

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/f;-><init>(Ljava/lang/String;IIIII)V

    sput-object v0, Lcom/elgato/eyetv/ui/controls/f;->c:Lcom/elgato/eyetv/ui/controls/f;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/elgato/eyetv/ui/controls/f;

    const/4 v1, 0x0

    sget-object v2, Lcom/elgato/eyetv/ui/controls/f;->a:Lcom/elgato/eyetv/ui/controls/f;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/elgato/eyetv/ui/controls/f;->b:Lcom/elgato/eyetv/ui/controls/f;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/elgato/eyetv/ui/controls/f;->c:Lcom/elgato/eyetv/ui/controls/f;

    aput-object v2, v0, v1

    sput-object v0, Lcom/elgato/eyetv/ui/controls/f;->e:[Lcom/elgato/eyetv/ui/controls/f;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIII)V
    .locals 1

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lcom/elgato/eyetv/ui/controls/t;

    invoke-direct {v0, p3, p4, p5, p6}, Lcom/elgato/eyetv/ui/controls/t;-><init>(IIII)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/f;->d:Lcom/elgato/eyetv/ui/controls/t;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/elgato/eyetv/ui/controls/f;
    .locals 1

    const-class v0, Lcom/elgato/eyetv/ui/controls/f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/f;

    return-object v0
.end method

.method public static values()[Lcom/elgato/eyetv/ui/controls/f;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/ui/controls/f;->e:[Lcom/elgato/eyetv/ui/controls/f;

    invoke-virtual {v0}, [Lcom/elgato/eyetv/ui/controls/f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/controls/f;

    return-object v0
.end method


# virtual methods
.method public a()Lcom/elgato/eyetv/ui/controls/t;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/f;->d:Lcom/elgato/eyetv/ui/controls/t;

    return-object v0
.end method
