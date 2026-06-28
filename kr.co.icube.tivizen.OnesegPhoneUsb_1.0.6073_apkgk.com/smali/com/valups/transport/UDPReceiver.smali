.class public Lcom/valups/transport/UDPReceiver;
.super Ljava/lang/Object;
.source "UDPReceiver.java"


# static fields
.field public static final COMMAND_LOCAL_PORT:S = 0x138as

.field public static final COMMAND_PORT:S = 0x138as

.field public static final STREAM_PORT:S = 0x1389s

.field public static final TAG:Ljava/lang/String; = "UDPReceiver"


# instance fields
.field protected sockCommand:Ljava/net/DatagramSocket;

.field protected sockStream:Ljava/net/DatagramSocket;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public connect()Z
    .locals 3

    .prologue
    .line 26
    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    const/16 v2, 0x138a

    invoke-direct {v1, v2}, Ljava/net/DatagramSocket;-><init>(I)V

    iput-object v1, p0, Lcom/valups/transport/UDPReceiver;->sockCommand:Ljava/net/DatagramSocket;

    .line 27
    new-instance v1, Ljava/net/DatagramSocket;

    const/16 v2, 0x1389

    invoke-direct {v1, v2}, Ljava/net/DatagramSocket;-><init>(I)V

    iput-object v1, p0, Lcom/valups/transport/UDPReceiver;->sockStream:Ljava/net/DatagramSocket;

    .line 28
    iget-object v1, p0, Lcom/valups/transport/UDPReceiver;->sockCommand:Ljava/net/DatagramSocket;

    const/16 v2, 0xc8

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 29
    iget-object v1, p0, Lcom/valups/transport/UDPReceiver;->sockStream:Ljava/net/DatagramSocket;

    const/16 v2, 0xc8

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    const-string v1, "UDPReceiver"

    const-string v2, "connect OK"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    const/4 v1, 0x1

    :goto_0
    return v1

    .line 30
    :catch_0
    move-exception v0

    .line 31
    .local v0, "e":Ljava/net/SocketException;
    invoke-virtual {v0}, Ljava/net/SocketException;->printStackTrace()V

    .line 32
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public disconnect()V
    .locals 2

    .prologue
    .line 81
    const-string v0, "UDPReceiver"

    const-string v1, "disconnect"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object v0, p0, Lcom/valups/transport/UDPReceiver;->sockCommand:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 83
    iget-object v0, p0, Lcom/valups/transport/UDPReceiver;->sockStream:Ljava/net/DatagramSocket;

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 84
    return-void
.end method

.method public readCommandPacket()Ljava/net/DatagramPacket;
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/16 v4, 0x2000

    .line 40
    new-instance v1, Ljava/net/DatagramPacket;

    new-array v3, v4, [B

    invoke-direct {v1, v3, v4}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 42
    .local v1, "packet":Ljava/net/DatagramPacket;
    :try_start_0
    iget-object v3, p0, Lcom/valups/transport/UDPReceiver;->sockCommand:Ljava/net/DatagramSocket;

    invoke-virtual {v3, v1}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 50
    .end local v1    # "packet":Ljava/net/DatagramPacket;
    :goto_0
    return-object v1

    .line 43
    .restart local v1    # "packet":Ljava/net/DatagramPacket;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/net/SocketTimeoutException;
    move-object v1, v2

    .line 44
    goto :goto_0

    .line 45
    .end local v0    # "e":Ljava/net/SocketTimeoutException;
    :catch_1
    move-exception v0

    .line 46
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    move-object v1, v2

    .line 47
    goto :goto_0
.end method

.method public readStreamPacket()Ljava/net/DatagramPacket;
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/16 v4, 0x2000

    .line 55
    new-instance v1, Ljava/net/DatagramPacket;

    new-array v3, v4, [B

    invoke-direct {v1, v3, v4}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 57
    .local v1, "packet":Ljava/net/DatagramPacket;
    :try_start_0
    iget-object v3, p0, Lcom/valups/transport/UDPReceiver;->sockStream:Ljava/net/DatagramSocket;

    invoke-virtual {v3, v1}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 65
    .end local v1    # "packet":Ljava/net/DatagramPacket;
    :goto_0
    return-object v1

    .line 59
    .restart local v1    # "packet":Ljava/net/DatagramPacket;
    :catch_0
    move-exception v0

    .local v0, "e":Ljava/net/SocketTimeoutException;
    move-object v1, v2

    .line 60
    goto :goto_0

    .line 61
    .end local v0    # "e":Ljava/net/SocketTimeoutException;
    :catch_1
    move-exception v0

    .line 62
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    move-object v1, v2

    .line 63
    goto :goto_0
.end method

.method public writePacket([B)V
    .locals 5
    .param p1, "data"    # [B

    .prologue
    .line 72
    :try_start_0
    new-instance v1, Ljava/net/DatagramPacket;

    array-length v2, p1

    const-string v3, "192.168.1.1"

    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v3

    const/16 v4, 0x138a

    invoke-direct {v1, p1, v2, v3, v4}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 73
    .local v1, "packet":Ljava/net/DatagramPacket;
    iget-object v2, p0, Lcom/valups/transport/UDPReceiver;->sockCommand:Ljava/net/DatagramSocket;

    invoke-virtual {v2, v1}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    .end local v1    # "packet":Ljava/net/DatagramPacket;
    :goto_0
    return-void

    .line 74
    :catch_0
    move-exception v0

    .line 76
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method
