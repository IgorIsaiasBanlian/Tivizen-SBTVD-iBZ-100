.class public Lcom/elgato/eyetv/d;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Lcom/elgato/eyetv/portablelib/ChannelList;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/elgato/eyetv/portablelib/ChannelList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/d;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/elgato/eyetv/d;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/elgato/eyetv/d;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/elgato/eyetv/d;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/elgato/eyetv/d;->e:Lcom/elgato/eyetv/portablelib/ChannelList;

    return-void
.end method


# virtual methods
.method public a()Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/d;->e:Lcom/elgato/eyetv/portablelib/ChannelList;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/d;->e:Lcom/elgato/eyetv/portablelib/ChannelList;

    invoke-virtual {v0}, Lcom/elgato/eyetv/portablelib/ChannelList;->a()I

    move-result v0

    if-gtz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method
