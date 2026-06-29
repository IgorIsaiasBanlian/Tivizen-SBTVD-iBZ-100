.class public final Lcom/elgato/eyetv/portablelib/swig/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/elgato/eyetv/portablelib/swig/c;

.field public static final b:Lcom/elgato/eyetv/portablelib/swig/c;

.field public static final c:Lcom/elgato/eyetv/portablelib/swig/c;

.field public static final d:Lcom/elgato/eyetv/portablelib/swig/c;

.field public static final e:Lcom/elgato/eyetv/portablelib/swig/c;

.field public static final f:Lcom/elgato/eyetv/portablelib/swig/c;

.field private static g:[Lcom/elgato/eyetv/portablelib/swig/c;

.field private static h:I


# instance fields
.field private final i:I

.field private final j:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x0

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/c;

    const-string v1, "kZoomTypeBlackBars"

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kZoomTypeBlackBars_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->a:Lcom/elgato/eyetv/portablelib/swig/c;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/c;

    const-string v1, "kZoomTypeNoBlackBars"

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kZoomTypeNoBlackBars_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->b:Lcom/elgato/eyetv/portablelib/swig/c;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/c;

    const-string v1, "kZoomType1x"

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kZoomType1x_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->c:Lcom/elgato/eyetv/portablelib/swig/c;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/c;

    const-string v1, "kZoomType15x"

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kZoomType15x_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->d:Lcom/elgato/eyetv/portablelib/swig/c;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/c;

    const-string v1, "kZoomType2x"

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kZoomType2x_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/c;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->e:Lcom/elgato/eyetv/portablelib/swig/c;

    new-instance v0, Lcom/elgato/eyetv/portablelib/swig/c;

    const-string v1, "kMaxZoomTypes"

    invoke-direct {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/c;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->f:Lcom/elgato/eyetv/portablelib/swig/c;

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/elgato/eyetv/portablelib/swig/c;

    sget-object v1, Lcom/elgato/eyetv/portablelib/swig/c;->a:Lcom/elgato/eyetv/portablelib/swig/c;

    aput-object v1, v0, v3

    const/4 v1, 0x1

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/c;->b:Lcom/elgato/eyetv/portablelib/swig/c;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/c;->c:Lcom/elgato/eyetv/portablelib/swig/c;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/c;->d:Lcom/elgato/eyetv/portablelib/swig/c;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/c;->e:Lcom/elgato/eyetv/portablelib/swig/c;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/elgato/eyetv/portablelib/swig/c;->f:Lcom/elgato/eyetv/portablelib/swig/c;

    aput-object v2, v0, v1

    sput-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->g:[Lcom/elgato/eyetv/portablelib/swig/c;

    sput v3, Lcom/elgato/eyetv/portablelib/swig/c;->h:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/swig/c;->j:Ljava/lang/String;

    sget v0, Lcom/elgato/eyetv/portablelib/swig/c;->h:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/elgato/eyetv/portablelib/swig/c;->h:I

    iput v0, p0, Lcom/elgato/eyetv/portablelib/swig/c;->i:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/portablelib/swig/c;->j:Ljava/lang/String;

    iput p2, p0, Lcom/elgato/eyetv/portablelib/swig/c;->i:I

    add-int/lit8 v0, p2, 0x1

    sput v0, Lcom/elgato/eyetv/portablelib/swig/c;->h:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/portablelib/swig/c;->i:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/portablelib/swig/c;->j:Ljava/lang/String;

    return-object v0
.end method
