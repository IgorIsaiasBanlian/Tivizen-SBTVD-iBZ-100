.class public La/a/a/w;
.super La/a/a/u;


# direct methods
.method constructor <init>(Ljava/lang/String;La/a/a/a/d;ZILjava/net/InetAddress;)V
    .locals 7

    sget-object v2, La/a/a/a/e;->b:La/a/a/a/e;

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

    sget-object v2, La/a/a/a/e;->b:La/a/a/a/e;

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

    iget-object v1, p0, La/a/a/w;->c:Ljava/net/InetAddress;

    check-cast v1, Ljava/net/Inet4Address;

    invoke-virtual {v0, v1}, La/a/a/bj;->a(Ljava/net/Inet4Address;)V

    return-object v0
.end method

.method a(La/a/a/j;)V
    .locals 5

    const/4 v4, 0x4

    const/4 v3, 0x0

    iget-object v0, p0, La/a/a/w;->c:Ljava/net/InetAddress;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/w;->c:Ljava/net/InetAddress;

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    iget-object v1, p0, La/a/a/w;->c:Ljava/net/InetAddress;

    instance-of v1, v1, Ljava/net/Inet4Address;

    if-eqz v1, :cond_1

    :goto_0
    array-length v1, v0

    invoke-virtual {p1, v0, v3, v1}, La/a/a/j;->a([BII)V

    :cond_0
    return-void

    :cond_1
    new-array v1, v4, [B

    const/16 v2, 0xc

    invoke-static {v0, v2, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v0, v1

    goto :goto_0
.end method
