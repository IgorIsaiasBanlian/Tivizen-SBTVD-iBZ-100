.class public Lb/a/a/c/c;
.super Ljava/lang/Object;


# instance fields
.field a:Ljava/net/SocketAddress;

.field b:Ljava/net/MulticastSocket;

.field c:Ljava/net/NetworkInterface;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-static {}, Ljava/net/InetAddress;->getLocalHost()Ljava/net/InetAddress;

    move-result-object v0

    invoke-direct {p0, v0}, Lb/a/a/c/c;-><init>(Ljava/net/InetAddress;)V

    return-void
.end method

.method public constructor <init>(Ljava/net/InetAddress;)V
    .locals 4

    const/16 v3, 0x76c

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "SSDPSocket"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Local address: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/net/InetSocketAddress;

    const-string v1, "239.255.255.250"

    invoke-direct {v0, v1, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lb/a/a/c/c;->a:Ljava/net/SocketAddress;

    new-instance v0, Ljava/net/MulticastSocket;

    new-instance v1, Ljava/net/InetSocketAddress;

    invoke-direct {v1, p1, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-direct {v0, v1}, Ljava/net/MulticastSocket;-><init>(Ljava/net/SocketAddress;)V

    iput-object v0, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    invoke-static {p1}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v0

    iput-object v0, p0, Lb/a/a/c/c;->c:Ljava/net/NetworkInterface;

    iget-object v0, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    iget-object v1, p0, Lb/a/a/c/c;->a:Ljava/net/SocketAddress;

    iget-object v2, p0, Lb/a/a/c/c;->c:Ljava/net/NetworkInterface;

    invoke-virtual {v0, v1, v2}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/net/DatagramPacket;
    .locals 3

    const/16 v0, 0x400

    new-array v0, v0, [B

    new-instance v1, Ljava/net/DatagramPacket;

    array-length v2, v0

    invoke-direct {v1, v0, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    iget-object v0, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->receive(Ljava/net/DatagramPacket;)V

    return-object v1
.end method

.method public a(Ljava/lang/String;)V
    .locals 4

    new-instance v0, Ljava/net/DatagramPacket;

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lb/a/a/c/c;->a:Ljava/net/SocketAddress;

    invoke-direct {v0, v1, v2, v3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/SocketAddress;)V

    iget-object v1, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    invoke-virtual {v1, v0}, Ljava/net/MulticastSocket;->send(Ljava/net/DatagramPacket;)V

    return-void
.end method

.method public b()V
    .locals 3

    iget-object v0, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    iget-object v1, p0, Lb/a/a/c/c;->a:Ljava/net/SocketAddress;

    iget-object v2, p0, Lb/a/a/c/c;->c:Ljava/net/NetworkInterface;

    invoke-virtual {v0, v1, v2}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    iget-object v0, p0, Lb/a/a/c/c;->b:Ljava/net/MulticastSocket;

    invoke-virtual {v0}, Ljava/net/MulticastSocket;->close()V

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "SSDPSocket"

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    goto :goto_0
.end method
