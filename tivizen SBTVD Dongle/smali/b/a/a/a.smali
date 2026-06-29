.class public Lb/a/a/a;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field l:Ljava/util/List;

.field m:Ljava/util/List;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb/a/a/a;->l:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lb/a/a/a;->m:Ljava/util/List;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lb/a/a/a;
    .locals 3

    new-instance v0, Lb/a/a/a;

    invoke-direct {v0}, Lb/a/a/a;-><init>()V

    new-instance v1, Lb/a/a/b;

    invoke-direct {v1, v0}, Lb/a/a/b;-><init>(Lb/a/a/a;)V

    invoke-static {}, Lb/a/a/a/a;->a()Lb/a/a/a/a;

    move-result-object v2

    invoke-virtual {v2, p0, v1}, Lb/a/a/a/a;->a(Ljava/lang/String;Lorg/xml/sax/helpers/DefaultHandler;)V

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lb/a/a/a;->b:Ljava/lang/String;

    return-object v0
.end method
