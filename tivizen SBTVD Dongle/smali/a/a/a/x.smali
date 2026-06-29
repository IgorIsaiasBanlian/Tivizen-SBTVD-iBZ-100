.class public La/a/a/x;
.super La/a/a/u;


# direct methods
.method constructor <init>(Ljava/lang/String;La/a/a/a/d;ZILjava/net/InetAddress;)V
    .locals 7

    sget-object v2, La/a/a/a/e;->C:La/a/a/a/e;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, La/a/a/u;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZILjava/net/InetAddress;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;La/a/a/a/d;ZI[B)V
    .locals 7

    sget-object v2, La/a/a/a/e;->C:La/a/a/a/e;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, La/a/a/u;-><init>(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;ZI[B)V

    return-void
.end method


# virtual methods
.method public a(Z)La/a/g;
    .locals 2

    invoke-super {p0, p1}, La/a/a/u;->a(Z)La/a/g;

    move-result-object v0

    check-cast v0, La/a/a/bj;

    iget-object v1, p0, La/a/a/x;->c:Ljava/net/InetAddress;

    check-cast v1, Ljava/net/Inet6Address;

    invoke-virtual {v0, v1}, La/a/a/bj;->a(Ljava/net/Inet6Address;)V

    return-object v0
.end method

.method a(La/a/a/j;)V
    .locals 6

    const/16 v5, 0x10

    const/4 v3, 0x0

    iget-object v0, p0, La/a/a/x;->c:Ljava/net/InetAddress;

    if-eqz v0, :cond_3

    iget-object v0, p0, La/a/a/x;->c:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v1

    iget-object v0, p0, La/a/a/x;->c:Ljava/net/InetAddress;

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_1

    new-array v0, v5, [B

    move v2, v3

    :goto_0
    if-ge v2, v5, :cond_2

    const/16 v4, 0xb

    if-ge v2, v4, :cond_0

    add-int/lit8 v4, v2, -0xc

    aget-byte v4, v1, v4

    aput-byte v4, v0, v2

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    aput-byte v3, v0, v2

    goto :goto_1

    :cond_1
    move-object v0, v1

    :cond_2
    array-length v1, v0

    invoke-virtual {p1, v0, v3, v1}, La/a/a/j;->a([BII)V

    :cond_3
    return-void
.end method
