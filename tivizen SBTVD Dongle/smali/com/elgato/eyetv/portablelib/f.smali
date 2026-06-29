.class public Lcom/elgato/eyetv/portablelib/f;
.super Lcom/elgato/eyetv/portablelib/PLGenericDevice;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {p1, p2}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->a(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;-><init>(J)V

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/f;->getCPtr(Lcom/elgato/eyetv/portablelib/swig/e;)J

    move-result-wide v0

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->a(JLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getFirmwareVersion()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/elgato/eyetv/portablelib/swig/m;->G:I

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/elgato/eyetv/portablelib/f;->getPropertyStringValue(IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
