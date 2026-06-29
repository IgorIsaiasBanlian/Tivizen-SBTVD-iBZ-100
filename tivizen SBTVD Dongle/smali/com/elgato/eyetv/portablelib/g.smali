.class public Lcom/elgato/eyetv/portablelib/g;
.super Lcom/elgato/eyetv/portablelib/PLGenericDevice;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/net/Inet4Address;)V
    .locals 7

    invoke-virtual {p4}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object v0

    const/4 v1, 0x0

    aget-byte v3, v0, v1

    invoke-virtual {p4}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object v0

    const/4 v1, 0x1

    aget-byte v4, v0, v1

    invoke-virtual {p4}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object v0

    const/4 v1, 0x2

    aget-byte v5, v0, v1

    invoke-virtual {p4}, Ljava/net/Inet4Address;->getAddress()[B

    move-result-object v0

    const/4 v1, 0x3

    aget-byte v6, v0, v1

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    invoke-static/range {v0 .. v6}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->b(Ljava/lang/String;Ljava/lang/String;IBBBB)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/elgato/eyetv/portablelib/PLGenericDevice;-><init>(J)V

    invoke-static {p0}, Lcom/elgato/eyetv/portablelib/g;->getCPtr(Lcom/elgato/eyetv/portablelib/swig/e;)J

    move-result-wide v0

    invoke-static {v0, v1, p0}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->a(JLjava/lang/Object;)V

    return-void
.end method
