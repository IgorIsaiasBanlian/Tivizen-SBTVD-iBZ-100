.class public final Lcom/elgato/eyetv/portablelib/swig/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/elgato/eyetv/portablelib/swig/b;

.field public static final b:Lcom/elgato/eyetv/portablelib/swig/b;

.field public static final c:Lcom/elgato/eyetv/portablelib/swig/b;

.field public static final d:Lcom/elgato/eyetv/portablelib/swig/b;

.field public static final e:Lcom/elgato/eyetv/portablelib/swig/b;

.field private static f:[Lcom/elgato/eyetv/portablelib/swig/b;

.field private static g:I


# instance fields
.field private final h:I

.field private final i:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x0

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/b;

    const-string v1, "kCTSPlayerTrickPlayMode_None"

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCTSPlayerTrickPlayMode_None_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->a:Lcom/elgato/eyetv/portablelib/swig/b;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/b;

    const-string v1, "kCTSPlayerTrickPlayMode_Scrub"

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->b:Lcom/elgato/eyetv/portablelib/swig/b;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/b;

    const-string v1, "kCTSPlayerTrickPlayMode_Scan"

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->c:Lcom/elgato/eyetv/portablelib/swig/b;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/b;

    const-string v1, "kCTSPlayerTrickPlayMode_Skip"

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->d:Lcom/elgato/eyetv/portablelib/swig/b;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/b;

    const-string v1, "kCTSPlayerTrickPlayMode_Invalid"

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->e:Lcom/elgato/eyetv/portablelib/swig/b;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/elgato/eyetv/portablelib/swig/b;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/b;->a:Lcom/elgato/eyetv/portablelib/swig/b;

    aput-object v1, v0, v3

    const/4 v1, 0x1

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/b;->b:Lcom/elgato/eyetv/portablelib/swig/b;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/b;->c:Lcom/elgato/eyetv/portablelib/swig/b;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/b;->d:Lcom/elgato/eyetv/portablelib/swig/b;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/b;->e:Lcom/elgato/eyetv/portablelib/swig/b;

    aput-object v2, v0, v1

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/b;->f:[Lcom/elgato/eyetv/portablelib/swig/b;

    sput v3, Lcom/elgato/eyetv/portablelib/swig/b;->g:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/swig/b;->i:Ljava/lang/String;

    sget v0, Lcom/elgato/eyetv/portablelib/swig/b;->g:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/elgato/eyetv/portablelib/swig/b;->g:I

    iput v0, p0, Lcom/elgato/eyetv/portablelib/swig/b;->h:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/swig/b;->i:Ljava/lang/String;

    iput p2, p0, Lcom/elgato/eyetv/portablelib/swig/b;->h:I

    add-int/lit8 v0, p2, 0x1

    sput v0, Lcom/elgato/eyetv/portablelib/swig/b;->g:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/portablelib/swig/b;->h:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/swig/b;->i:Ljava/lang/String;

    return-object v0
.end method
