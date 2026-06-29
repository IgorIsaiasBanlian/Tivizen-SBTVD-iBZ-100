.class public Lcom/elgato/eyetv/a/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/elgato/eyetv/portablelib/d;
.implements Lcom/elgato/eyetv/s;


# instance fields
.field public a:Lcom/elgato/eyetv/a/e;

.field protected b:Lcom/elgato/eyetv/a/b;

.field protected c:I

.field protected d:I

.field protected e:Ljava/lang/Thread;

.field private f:I

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/net/Inet4Address;

.field private j:I

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

.field private n:Ljava/lang/Object;

.field private o:Lcom/elgato/eyetv/portablelib/swig/i;

.field private p:Ljava/lang/Object;

.field private q:Ljava/lang/Object;

.field private r:Z

.field private s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

.field private t:I

.field private u:[Lcom/elgato/eyetv/portablelib/a;

.field private v:Ljava/lang/Object;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/elgato/eyetv/a/e;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/a/e;-><init>(Lcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->i:Ljava/net/Inet4Address;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->k:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->l:Ljava/lang/String;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    iput-boolean v2, p0, Lcom/elgato/eyetv/a/a;->r:Z

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    const/4 v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/a/a;->t:I

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->u:[Lcom/elgato/eyetv/portablelib/a;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    iput v2, p0, Lcom/elgato/eyetv/a/a;->c:I

    iput v2, p0, Lcom/elgato/eyetv/a/a;->d:I

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->v:Ljava/lang/Object;

    invoke-virtual/range {p0 .. p6}, Lcom/elgato/eyetv/a/a;->a(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 7

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/elgato/eyetv/a/e;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/a/e;-><init>(Lcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->a:Lcom/elgato/eyetv/a/e;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->i:Ljava/net/Inet4Address;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->k:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->l:Ljava/lang/String;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    iput-boolean v2, p0, Lcom/elgato/eyetv/a/a;->r:Z

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    const/4 v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/a/a;->t:I

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->u:[Lcom/elgato/eyetv/portablelib/a;

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    iput v2, p0, Lcom/elgato/eyetv/a/a;->c:I

    iput v2, p0, Lcom/elgato/eyetv/a/a;->d:I

    iput-object v1, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->v:Ljava/lang/Object;

    const-string v0, "devicetype"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const-string v0, "name"

    const-string v2, "Unknown Device"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "address"

    const-string v3, "127.0.0.1"

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "port"

    const/16 v4, 0x1f90

    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v0, "manufacturer"

    const-string v5, ""

    invoke-virtual {p1, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "model"

    const-string v6, ""

    invoke-virtual {p1, v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/elgato/eyetv/a/a;->a(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private O()V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getFavoritesList()[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->updateChannelListOfFavorite(Lcom/elgato/eyetv/portablelib/FavoriteListEntry;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private P()V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->dumpChannelsLists()V

    :cond_0
    return-void
.end method

.method private Q()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/b;->interrupt()V

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/b;->join()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iput v2, p0, Lcom/elgato/eyetv/a/a;->c:I

    iput v2, p0, Lcom/elgato/eyetv/a/a;->d:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "EyeTVDevice"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method private R()V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->v:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2}, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/a/a;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/elgato/eyetv/a/a;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/a/a;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/a/a;->d(Z)V

    return-void
.end method

.method private b(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/a/a;->Q()V

    new-instance v0, Lcom/elgato/eyetv/a/b;

    invoke-direct {v0, p0, p1, p0}, Lcom/elgato/eyetv/a/b;-><init>(Lcom/elgato/eyetv/a/a;Landroid/content/Context;Lcom/elgato/eyetv/a/a;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->b:Lcom/elgato/eyetv/a/b;

    invoke-virtual {v0}, Lcom/elgato/eyetv/a/b;->start()V

    return-void
.end method

.method static synthetic b(Lcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/a/a;->P()V

    return-void
.end method

.method private c(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->L()Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/elgato/eyetv/portablelib/FavoriteListEntry;->c()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    :cond_0
    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/ChannelList;)V

    return-void
.end method

.method static synthetic c(Lcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/a/a;->O()V

    return-void
.end method

.method static synthetic d(Lcom/elgato/eyetv/a/a;)V
    .locals 0

    invoke-direct {p0}, Lcom/elgato/eyetv/a/a;->R()V

    return-void
.end method

.method private d(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/elgato/eyetv/a/a;->r:Z

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->k:Ljava/lang/String;

    return-object v0
.end method

.method public B()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->l:Ljava/lang/String;

    return-object v0
.end method

.method public C()Z
    .locals 2

    const/4 v0, 0x3

    iget v1, p0, Lcom/elgato/eyetv/a/a;->f:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public D()Z
    .locals 2

    const/4 v0, 0x2

    iget v1, p0, Lcom/elgato/eyetv/a/a;->f:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public E()Z
    .locals 2

    const/4 v0, 0x5

    iget v1, p0, Lcom/elgato/eyetv/a/a;->f:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public F()Z
    .locals 2

    const/4 v0, 0x4

    iget v1, p0, Lcom/elgato/eyetv/a/a;->f:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public G()Z
    .locals 2

    const/4 v0, 0x3

    iget v1, p0, Lcom/elgato/eyetv/a/a;->f:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public H()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/a/a;->c:I

    return v0
.end method

.method public I()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/a/a;->d:I

    return v0
.end method

.method public J()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/a/a;->r:Z

    return v0
.end method

.method public K()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    array-length v0, v0

    goto :goto_0
.end method

.method public L()Lcom/elgato/eyetv/portablelib/FavoriteListEntry;
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/elgato/eyetv/a/a;->t:I

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/elgato/eyetv/a/a;->t:I

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    array-length v1, v1

    if-lt v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    iget v1, p0, Lcom/elgato/eyetv/a/a;->t:I

    aget-object v0, v0, v1

    goto :goto_0
.end method

.method public M()V
    .locals 3

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->F()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->v:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->N()V

    new-instance v0, Lcom/elgato/eyetv/a/c;

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->i:Ljava/net/Inet4Address;

    invoke-direct {v0, p0, p0, v2}, Lcom/elgato/eyetv/a/c;-><init>(Lcom/elgato/eyetv/a/a;Lcom/elgato/eyetv/a/a;Ljava/net/Inet4Address;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public N()V
    .locals 3

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->v:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->e:Ljava/lang/Thread;

    :cond_0
    monitor-exit v1

    return-void

    :catch_0
    move-exception v0

    const-string v2, "EyeTVDevice"

    invoke-static {v2, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public a(IZ)I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPropertyScalarValue(IZ)I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/swig/k;)I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->b(Lcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->k:I

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/swig/k;Z)I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/i;->a(Lcom/elgato/eyetv/portablelib/swig/k;Z)I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->k:I

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public a(Landroid/content/Context;Lcom/elgato/eyetv/portablelib/swig/g;)Ljava/lang/String;
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x0

    const-string v0, ""

    invoke-virtual {p2}, Lcom/elgato/eyetv/portablelib/swig/g;->d()Lcom/elgato/eyetv/portablelib/swig/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/l;->b()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    invoke-virtual {v0, v5}, Lcom/elgato/eyetv/portablelib/swig/l;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->G()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_1_pin:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v1, v2, v5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    :cond_0
    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_1:I

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/l;->b()J

    move-result-wide v1

    const-wide/16 v3, 0x2

    cmp-long v1, v1, v3

    if-nez v1, :cond_5

    invoke-virtual {v0, v5}, Lcom/elgato/eyetv/portablelib/swig/l;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v6}, Lcom/elgato/eyetv/portablelib/swig/l;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->G()Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_1_pin:I

    :goto_2
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v1, v2, v5

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_1:I

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->G()Z

    move-result v0

    if-eqz v0, :cond_4

    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_2_pin:I

    :goto_3
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v5

    aput-object v2, v3, v6

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_2:I

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->G()Z

    move-result v0

    if-eqz v0, :cond_6

    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_more_pin:I

    :goto_4
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_more:I

    goto :goto_4
.end method

.method public a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getBatteryLevelStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "---"

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;)Ljava/util/Vector;
    .locals 4

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    if-eqz p1, :cond_0

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {p1}, Lcom/elgato/eyetv/portablelib/a;->i()Lcom/elgato/eyetv/portablelib/swig/k;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/elgato/eyetv/portablelib/swig/i;->a(Lcom/elgato/eyetv/portablelib/swig/k;)I

    move-result v2

    if-lez v2, :cond_0

    :goto_0
    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/i;->c()Lcom/elgato/eyetv/portablelib/swig/d;

    move-result-object v2

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/d;->b()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    :try_start_1
    monitor-exit v1

    :goto_1
    return-object v0

    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    goto :goto_1
.end method

.method public a()Lorg/json/JSONObject;
    .locals 3

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "devicetype"

    iget v2, p0, Lcom/elgato/eyetv/a/a;->f:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "name"

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "address"

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "port"

    iget v2, p0, Lcom/elgato/eyetv/a/a;->j:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object v0
.end method

.method public a(II)V
    .locals 0

    iput p1, p0, Lcom/elgato/eyetv/a/a;->c:I

    iput p2, p0, Lcom/elgato/eyetv/a/a;->d:I

    return-void
.end method

.method public a(III)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1, p2, p3}, Lcom/elgato/eyetv/portablelib/swig/i;->a(III)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(IJ)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1, p2, p3}, Lcom/elgato/eyetv/portablelib/swig/i;->a(IJ)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    iput p1, p0, Lcom/elgato/eyetv/a/a;->f:I

    iput-object p2, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    iput-object p3, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    iput p4, p0, Lcom/elgato/eyetv/a/a;->j:I

    iput-object p5, p0, Lcom/elgato/eyetv/a/a;->k:Ljava/lang/String;

    iput-object p6, p0, Lcom/elgato/eyetv/a/a;->l:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->F()Z

    move-result v0

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    invoke-static {v0}, Ljava/net/Inet4Address;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet4Address;

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->i:Ljava/net/Inet4Address;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "EyeTVDevice"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method

.method public a(Landroid/content/Context;I)V
    .locals 0

    iput p2, p0, Lcom/elgato/eyetv/a/a;->t:I

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/a/a;->c(Landroid/content/Context;)V

    return-void
.end method

.method public a(Lcom/elgato/eyetv/portablelib/c;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->setAutoscanListener(Lcom/elgato/eyetv/portablelib/c;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/e;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->setPropertyChangedListener(Lcom/elgato/eyetv/portablelib/e;)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(Z)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->b(Z)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a([Lcom/elgato/eyetv/portablelib/a;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/a/a;->u:[Lcom/elgato/eyetv/portablelib/a;

    return-void
.end method

.method public a(I)Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->hasProperty(I)Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(Landroid/content/Context;)Z
    .locals 6

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->b()Z

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget v0, p0, Lcom/elgato/eyetv/a/a;->f:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    packed-switch v0, :pswitch_data_0

    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->setChannelListener(Lcom/elgato/eyetv/portablelib/d;)V

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->isDeviceInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->initializeDevice()I

    move-result v0

    const-string v2, "EyeTVDevice"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "init device result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->D()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->E()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->F()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    invoke-static {p1}, Lcom/elgato/eyetv/c/a;->e(Landroid/content/Context;)V

    sget-object v0, Lcom/elgato/eyetv/c/a;->f:Lcom/elgato/eyetv/c/f;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c/f;->a()Lcom/elgato/eyetv/portablelib/ChannelList;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/elgato/eyetv/d/h;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/elgato/eyetv/portablelib/ChannelList;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    invoke-static {v0}, Lcom/elgato/eyetv/e;->a(Lcom/elgato/eyetv/portablelib/ChannelList;)V

    :cond_3
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->C()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/a/a;->c(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->J()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0, p1}, Lcom/elgato/eyetv/a/a;->b(Landroid/content/Context;)V

    :cond_4
    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    monitor-enter v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getPlayer()Lcom/elgato/eyetv/portablelib/swig/i;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    :goto_1
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    return v0

    :pswitch_0
    :try_start_6
    new-instance v0, Lcom/elgato/eyetv/portablelib/h;

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    const/16 v4, 0x26df

    iget-object v5, p0, Lcom/elgato/eyetv/a/a;->i:Ljava/net/Inet4Address;

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/elgato/eyetv/portablelib/h;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/net/Inet4Address;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    :try_start_7
    const-string v2, "EyeTVDevice"

    invoke-static {v2, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    throw v0

    :pswitch_1
    :try_start_8
    new-instance v0, Lcom/elgato/eyetv/portablelib/f;

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    invoke-direct {v0, v2, v3}, Lcom/elgato/eyetv/portablelib/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    goto/16 :goto_0

    :pswitch_2
    new-instance v0, Lcom/elgato/eyetv/portablelib/b;

    invoke-direct {v0}, Lcom/elgato/eyetv/portablelib/b;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    goto/16 :goto_0

    :pswitch_3
    new-instance v0, Lcom/elgato/eyetv/portablelib/g;

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    const/16 v4, 0x22a

    iget-object v5, p0, Lcom/elgato/eyetv/a/a;->i:Ljava/net/Inet4Address;

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/elgato/eyetv/portablelib/g;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/net/Inet4Address;)V

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    throw v0

    :catchall_2
    move-exception v0

    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :try_start_b
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    :cond_6
    const/4 v0, 0x0

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public a(Landroid/graphics/Rect;Z)Z
    .locals 7

    iget-object v6, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v6

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-static {}, Lcom/elgato/eyetv/a;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/i;->a(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/d/h;->b(Ljava/util/Locale;)I

    move-result v0

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/portablelib/swig/i;->b(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    sget-object v1, Lcom/elgato/eyetv/c/a;->d:Lcom/elgato/eyetv/c/h;

    invoke-virtual {v1}, Lcom/elgato/eyetv/c/h;->a()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/elgato/eyetv/portablelib/swig/i;->a(J)V

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    sget-boolean v1, Lcom/elgato/eyetv/a;->a:Z

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/portablelib/swig/i;->a(Z)I

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/d/h;->a(Ljava/util/Locale;)I

    move-result v4

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    move v3, p2

    move v5, v4

    invoke-virtual/range {v0 .. v5}, Lcom/elgato/eyetv/portablelib/swig/i;->a(IIZII)I

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->j()I

    const/4 v0, 0x1

    monitor-exit v6

    :goto_0
    return v0

    :cond_0
    monitor-exit v6

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(Lcom/elgato/eyetv/a/a;)Z
    .locals 3

    if-eqz p1, :cond_0

    iget v0, p0, Lcom/elgato/eyetv/a/a;->f:I

    invoke-virtual {p1}, Lcom/elgato/eyetv/a/a;->x()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/elgato/eyetv/a/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const-string v0, "EyeTVDevice"

    const-string v1, "Device is not the same"

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EyeTVDevice"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "this="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "EyeTVDevice"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "device="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p1, :cond_1

    const-string p1, "null"

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public a(Ljava/lang/String;ILcom/elgato/eyetv/portablelib/swig/h;)Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1, p2, p3}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->startAutoscanAsync(Ljava/lang/String;ILcom/elgato/eyetv/portablelib/swig/h;)Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public b(I)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->c(I)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public b(IZ)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1, p2}, Lcom/elgato/eyetv/portablelib/swig/i;->a(IZ)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public b(Z)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->c(Z)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public b()Z
    .locals 4

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/a/a;->N()V

    invoke-direct {p0}, Lcom/elgato/eyetv/a/a;->Q()V

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->setChannelListener(Lcom/elgato/eyetv/portablelib/d;)V

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0

    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :try_start_7
    throw v0

    :catchall_2
    move-exception v0

    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    throw v0
.end method

.method public b(Ljava/lang/String;)Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->stealDevice(Ljava/lang/String;)Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public c(I)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->d(I)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public c()Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    monitor-exit v1

    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public c(Z)Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->d(Z)Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public d()Ljava/lang/String;
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getSerialNumber()Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "---"

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public d(I)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0, p1}, Lcom/elgato/eyetv/portablelib/swig/i;->e(I)V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public e(I)Lcom/elgato/eyetv/portablelib/FavoriteListEntry;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    array-length v0, v0

    if-lt p1, v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->s:[Lcom/elgato/eyetv/portablelib/FavoriteListEntry;

    aget-object v0, v0, p1

    goto :goto_0
.end method

.method public e()Ljava/lang/String;
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getFirmwareVersion()Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "---"

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public f()Ljava/lang/String;
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getTunerTypes()Ljava/lang/String;

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "---"

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public g()Lcom/elgato/eyetv/portablelib/swig/g;
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->n:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->m:Lcom/elgato/eyetv/portablelib/PLGenericDevice;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;->getInUseInformations()Lcom/elgato/eyetv/portablelib/swig/g;

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public h()Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->b()Z

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->i()I

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->k()I

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->g()I

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->f()I

    const/4 v0, 0x1

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public i()I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->h()I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->k:I

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public j()I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->i()I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->k:I

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public k()I
    .locals 3

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/elgato/eyetv/portablelib/swig/i;->a(I)I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->k:I

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public l()Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->d()Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public m()I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->q:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->e()I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, -0x4

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public n()Lcom/elgato/eyetv/a/d;
    .locals 4

    new-instance v0, Lcom/elgato/eyetv/a/d;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/a/d;-><init>(Lcom/elgato/eyetv/a/a;)V

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/i;->m()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/elgato/eyetv/a/d;->a:J

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/i;->n()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/elgato/eyetv/a/d;->b:J

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v2}, Lcom/elgato/eyetv/portablelib/swig/i;->l()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/elgato/eyetv/a/d;->c:J

    :cond_0
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public o()J
    .locals 3

    iget-object v2, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->o()J

    move-result-wide v0

    monitor-exit v2

    :goto_0
    return-wide v0

    :cond_0
    monitor-exit v2

    const-wide/16 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public p()Z
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->p()Z

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public q()V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->q()V

    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public r()I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->r()I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, Lcom/elgato/eyetv/portablelib/swig/c;->a:Lcom/elgato/eyetv/portablelib/swig/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/c;->a()I

    move-result v0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public s()[I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->s()[I

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public t()[I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->t()[I

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    const-string v0, "EyeTVDevice: devicetype=%d, name=%s, address=%s, port=%d"

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    iget v3, p0, Lcom/elgato/eyetv/a/a;->f:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget v3, p0, Lcom/elgato/eyetv/a/a;->j:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u()I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->u()I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public v()[I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->v()[I

    move-result-object v0

    monitor-exit v1

    :goto_0
    return-object v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public w()I
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/a/a;->p:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->o:Lcom/elgato/eyetv/portablelib/swig/i;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/swig/i;->w()I

    move-result v0

    monitor-exit v1

    :goto_0
    return v0

    :cond_0
    monitor-exit v1

    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public x()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/a/a;->f:I

    return v0
.end method

.method public y()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->g:Ljava/lang/String;

    return-object v0
.end method

.method public z()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/a/a;->h:Ljava/lang/String;

    return-object v0
.end method
