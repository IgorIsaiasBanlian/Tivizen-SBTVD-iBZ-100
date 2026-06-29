.class public La/a/a/aj;
.super Ljava/lang/Object;

# interfaces
.implements La/a/a/ab;


# static fields
.field private static d:Ljava/util/logging/Logger;


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/net/InetAddress;

.field protected c:Ljava/net/NetworkInterface;

.field private final e:La/a/a/al;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/aj;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/aj;->d:Ljava/util/logging/Logger;

    return-void
.end method

.method private constructor <init>(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/am;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, La/a/a/al;

    invoke-direct {v0, p3}, La/a/a/al;-><init>(La/a/a/am;)V

    iput-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    iput-object p1, p0, La/a/a/aj;->b:Ljava/net/InetAddress;

    iput-object p2, p0, La/a/a/aj;->a:Ljava/lang/String;

    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {p1}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v0

    iput-object v0, p0, La/a/a/aj;->c:Ljava/net/NetworkInterface;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/aj;->d:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "LocalHostInfo() exception "

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public static a(Ljava/net/InetAddress;La/a/a/am;Ljava/lang/String;)La/a/a/aj;
    .locals 7

    const/4 v6, 0x0

    if-eqz p2, :cond_6

    move-object v0, p2

    :goto_0
    if-nez p0, :cond_c

    :try_start_0
    const-string v1, "net.mdns.interface"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    :cond_0
    :goto_1
    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, La/a/a/aj;->d:Ljava/util/logging/Logger;

    const-string v3, "Could not find any address beside the loopback."

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    :cond_1
    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostName()Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-string v2, "in-addr.arpa"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_3
    if-eqz p2, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->length()I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-lez v0, :cond_8

    :goto_3
    move-object v0, v1

    :cond_4
    :goto_4
    const-string v1, ".local"

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_5

    invoke-virtual {p2, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    :cond_5
    const/16 v1, 0x2e

    const/16 v2, 0x2d

    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".local."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, La/a/a/aj;

    invoke-direct {v2, v0, v1, p1}, La/a/a/aj;-><init>(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/am;)V

    return-object v2

    :cond_6
    const-string v0, ""

    goto :goto_0

    :cond_7
    :try_start_1
    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, La/a/d;->b()La/a/c;

    move-result-object v2

    invoke-interface {v2}, La/a/c;->a()[Ljava/net/InetAddress;

    move-result-object v2

    array-length v3, v2

    if-lez v3, :cond_0

    const/4 v1, 0x0

    aget-object v1, v2, v1

    goto :goto_1

    :cond_8
    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    move-result-object p2

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    const-string v0, "null"

    :cond_9
    sget-object v2, La/a/a/aj;->d:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not intialize the host network interface on "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "because of an error: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {}, La/a/a/aj;->q()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-gtz v1, :cond_4

    :cond_a
    const-string p2, "computer"

    goto/16 :goto_4

    :cond_b
    move-object p2, v0

    goto/16 :goto_3

    :cond_c
    move-object v1, p0

    goto/16 :goto_2
.end method

.method private a(ZI)La/a/a/u;
    .locals 6

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    invoke-virtual {v0}, Ljava/net/Inet6Address;->isIPv4CompatibleAddress()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    new-instance v0, La/a/a/w;

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v5

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, La/a/a/w;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/net/InetAddress;)V

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private b(ZI)La/a/a/u;
    .locals 6

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    new-instance v0, La/a/a/x;

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v5

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, La/a/a/x;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/net/InetAddress;)V

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private c(ZI)La/a/a/y;
    .locals 6

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_0

    new-instance v0, La/a/a/y;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".in-addr.arpa."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v5

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    check-cast v0, Ljava/net/Inet6Address;

    invoke-virtual {v0}, Ljava/net/Inet6Address;->isIPv4CompatibleAddress()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0xc

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xd

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xe

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xf

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v0, La/a/a/y;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".in-addr.arpa."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v5

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto/16 :goto_0
.end method

.method private d(ZI)La/a/a/y;
    .locals 6

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    new-instance v0, La/a/a/y;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".ip6.arpa."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, La/a/a/a/d;->b:La/a/a/a/d;

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v5

    move v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static q()Ljava/net/InetAddress;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method


# virtual methods
.method a(La/a/a/a/e;ZI)La/a/a/u;
    .locals 2

    sget-object v0, La/a/a/ak;->a:[I

    invoke-virtual {p1}, La/a/a/a/e;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :pswitch_0
    invoke-direct {p0, p2, p3}, La/a/a/aj;->a(ZI)La/a/a/u;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, p2, p3}, La/a/a/aj;->b(ZI)La/a/a/u;

    move-result-object v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/aj;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(La/a/a/a/d;ZI)Ljava/util/Collection;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p2, p3}, La/a/a/aj;->a(ZI)La/a/a/u;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, La/a/a/t;->a(La/a/a/a/d;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    invoke-direct {p0, p2, p3}, La/a/a/aj;->b(ZI)La/a/a/u;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1}, La/a/a/t;->a(La/a/a/a/d;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method

.method public a(La/a/a/b/a;La/a/a/a/g;)V
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0, p1, p2}, La/a/a/al;->a(La/a/a/b/a;La/a/a/a/g;)V

    return-void
.end method

.method public a(J)Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0, p1, p2}, La/a/a/al;->a(J)Z

    move-result v0

    return v0
.end method

.method public a(La/a/a/b/a;)Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0, p1}, La/a/a/al;->a(La/a/a/b/a;)Z

    move-result v0

    return v0
.end method

.method public a(La/a/a/u;)Z
    .locals 4

    const/4 v0, 0x0

    invoke-virtual {p1}, La/a/a/u;->e()La/a/a/a/e;

    move-result-object v1

    invoke-virtual {p1}, La/a/a/u;->g()Z

    move-result v2

    const/16 v3, 0xe10

    invoke-virtual {p0, v1, v2, v3}, La/a/a/aj;->a(La/a/a/a/e;ZI)La/a/a/u;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, p1}, La/a/a/u;->b(La/a/a/t;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p1}, La/a/a/u;->e(La/a/a/t;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p1}, La/a/a/u;->a(La/a/a/t;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method a(Ljava/net/DatagramPacket;)Z
    .locals 4

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->isMCLinkLocal()Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    invoke-virtual {v2}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v3

    if-nez v3, :cond_1

    move v0, v1

    :cond_1
    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v2

    if-nez v2, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method b(La/a/a/a/e;ZI)La/a/a/y;
    .locals 2

    sget-object v0, La/a/a/ak;->a:[I

    invoke-virtual {p1}, La/a/a/a/e;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :pswitch_0
    invoke-direct {p0, p2, p3}, La/a/a/aj;->c(ZI)La/a/a/y;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, p2, p3}, La/a/a/aj;->d(ZI)La/a/a/y;

    move-result-object v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public b()Ljava/net/InetAddress;
    .locals 1

    iget-object v0, p0, La/a/a/aj;->b:Ljava/net/InetAddress;

    return-object v0
.end method

.method public b(La/a/a/b/a;)V
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0, p1}, La/a/a/al;->b(La/a/a/b/a;)V

    return-void
.end method

.method public b(J)Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->b:Ljava/net/InetAddress;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0, p1, p2}, La/a/a/al;->b(J)Z

    move-result v0

    goto :goto_0
.end method

.method public b(La/a/a/b/a;La/a/a/a/g;)Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0, p1, p2}, La/a/a/al;->b(La/a/a/b/a;La/a/a/a/g;)Z

    move-result v0

    return v0
.end method

.method c()Ljava/net/Inet4Address;
    .locals 1

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet4Address;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/aj;->b:Ljava/net/InetAddress;

    check-cast v0, Ljava/net/Inet4Address;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method d()Ljava/net/Inet6Address;
    .locals 1

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/aj;->b:Ljava/net/InetAddress;

    check-cast v0, Ljava/net/Inet6Address;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public e()Ljava/net/NetworkInterface;
    .locals 1

    iget-object v0, p0, La/a/a/aj;->c:Ljava/net/NetworkInterface;

    return-object v0
.end method

.method declared-synchronized f()Ljava/lang/String;
    .locals 4

    monitor-enter p0

    :try_start_0
    invoke-static {}, La/a/a/be;->a()La/a/a/bb;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v1

    iget-object v2, p0, La/a/a/aj;->a:Ljava/lang/String;

    sget-object v3, La/a/a/bf;->a:La/a/a/bf;

    invoke-interface {v0, v1, v2, v3}, La/a/a/bb;->a(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/bf;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, La/a/a/aj;->a:Ljava/lang/String;

    iget-object v0, p0, La/a/a/aj;->a:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public g()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->b()Z

    move-result v0

    return v0
.end method

.method public h()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->c()Z

    move-result v0

    return v0
.end method

.method public i()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->d()Z

    move-result v0

    return v0
.end method

.method public j()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->e()Z

    move-result v0

    return v0
.end method

.method public k()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->f()Z

    move-result v0

    return v0
.end method

.method public l()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->h()Z

    move-result v0

    return v0
.end method

.method public m()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->i()Z

    move-result v0

    return v0
.end method

.method public n()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->j()Z

    move-result v0

    return v0
.end method

.method public o()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->k()Z

    move-result v0

    return v0
.end method

.method public p()Z
    .locals 1

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v0}, La/a/a/al;->l()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v0, 0x400

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "local host info["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/aj;->e()Ljava/net/NetworkInterface;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, La/a/a/aj;->e()Ljava/net/NetworkInterface;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/NetworkInterface;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/aj;->e:La/a/a/al;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "no name"

    goto :goto_0

    :cond_1
    const-string v0, "???"

    goto :goto_1

    :cond_2
    const-string v0, "no address"

    goto :goto_2
.end method
