.class public final enum Lcom/elgato/eyetv/ui/controls/w;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcom/elgato/eyetv/ui/controls/w;

.field public static final enum b:Lcom/elgato/eyetv/ui/controls/w;

.field public static final enum c:Lcom/elgato/eyetv/ui/controls/w;

.field private static final synthetic e:[Lcom/elgato/eyetv/ui/controls/w;


# instance fields
.field private d:Lcom/elgato/eyetv/ui/controls/t;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const/4 v12, 0x2

    const/4 v11, 0x1

    const/16 v3, 0x8

    const/4 v2, 0x0

    new-instance v0, Lcom/elgato/eyetv/ui/controls/w;

    const-string v1, "Add"

    sget v6, Lcom/elgato/eyetv/l;->button_add:I

    move v4, v2

    move v5, v3

    invoke-direct/range {v0 .. v6}, Lcom/elgato/eyetv/ui/controls/w;-><init>(Ljava/lang/String;IIIII)V

    sput-object v0, Lcom/elgato/eyetv/ui/controls/w;->a:Lcom/elgato/eyetv/ui/controls/w;

    new-instance v4, Lcom/elgato/eyetv/ui/controls/w;

    const-string v5, "Remove"

    sget v10, Lcom/elgato/eyetv/l;->button_remove:I

    move v6, v11

    move v7, v3

    move v8, v2

    move v9, v3

    invoke-direct/range {v4 .. v10}, Lcom/elgato/eyetv/ui/controls/w;-><init>(Ljava/lang/String;IIIII)V

    sput-object v4, Lcom/elgato/eyetv/ui/controls/w;->b:Lcom/elgato/eyetv/ui/controls/w;

    new-instance v4, Lcom/elgato/eyetv/ui/controls/w;

    const-string v5, "Confirmation"

    sget v10, Lcom/elgato/eyetv/l;->button_remove_rotated:I

    move v6, v12

    move v7, v3

    move v8, v2

    move v9, v2

    invoke-direct/range {v4 .. v10}, Lcom/elgato/eyetv/ui/controls/w;-><init>(Ljava/lang/String;IIIII)V

    sput-object v4, Lcom/elgato/eyetv/ui/controls/w;->c:Lcom/elgato/eyetv/ui/controls/w;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/elgato/eyetv/ui/controls/w;

    sget-object v1, Lcom/elgato/eyetv/ui/controls/w;->a:Lcom/elgato/eyetv/ui/controls/w;

    aput-object v1, v0, v2

    sget-object v1, Lcom/elgato/eyetv/ui/controls/w;->b:Lcom/elgato/eyetv/ui/controls/w;

    aput-object v1, v0, v11

    sget-object v1, Lcom/elgato/eyetv/ui/controls/w;->c:Lcom/elgato/eyetv/ui/controls/w;

    aput-object v1, v0, v12

    sput-object v0, Lcom/elgato/eyetv/ui/controls/w;->e:[Lcom/elgato/eyetv/ui/controls/w;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIII)V
    .locals 1

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lcom/elgato/eyetv/ui/controls/t;

    invoke-direct {v0, p3, p4, p5, p6}, Lcom/elgato/eyetv/ui/controls/t;-><init>(IIII)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/controls/w;->d:Lcom/elgato/eyetv/ui/controls/t;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/elgato/eyetv/ui/controls/w;
    .locals 1

    const-class v0, Lcom/elgato/eyetv/ui/controls/w;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/ui/controls/w;

    return-object v0
.end method

.method public static values()[Lcom/elgato/eyetv/ui/controls/w;
    .locals 1

    sget-object v0, Lcom/elgato/eyetv/ui/controls/w;->e:[Lcom/elgato/eyetv/ui/controls/w;

    invoke-virtual {v0}, [Lcom/elgato/eyetv/ui/controls/w;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/controls/w;

    return-object v0
.end method


# virtual methods
.method public a()Lcom/elgato/eyetv/ui/controls/t;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/w;->d:Lcom/elgato/eyetv/ui/controls/t;

    return-object v0
.end method
