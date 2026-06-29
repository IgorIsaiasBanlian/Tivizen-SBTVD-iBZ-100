.class La/a/a/bm;
.super Ljava/lang/Thread;


# static fields
.field static a:Ljava/util/logging/Logger;


# instance fields
.field private final b:La/a/a/am;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/bm;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/bm;->a:Ljava/util/logging/Logger;

    return-void
.end method

.method constructor <init>(La/a/a/am;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SocketListener("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, La/a/a/bm;->setDaemon(Z)V

    iput-object p1, p0, La/a/a/bm;->b:La/a/a/am;

    return-void

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method


# virtual methods
.method public run()V
    .locals 7

    const/16 v0, 0x230c

    :try_start_0
    new-array v1, v0, [B

    new-instance v2, Ljava/net/DatagramPacket;

    array-length v0, v1

    invoke-direct {v2, v1, v0}, Ljava/net/DatagramPacket;-><init>([BI)V

    :cond_0
    :goto_0
    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->r()Z

    move-result v0

    if-nez v0, :cond_1

    array-length v0, v1

    invoke-virtual {v2, v0}, Ljava/net/DatagramPacket;->setLength(I)V

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->J()Ljava/net/MulticastSocket;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/net/MulticastSocket;->receive(Ljava/net/DatagramPacket;)V

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->r()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->s()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->t()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    :goto_1
    sget-object v0, La/a/a/bm;->a:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, La/a/a/bm;->a:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bm;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".run() exiting."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    :try_start_1
    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-virtual {v0, v2}, La/a/a/aj;->a(Ljava/net/DatagramPacket;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, La/a/a/d;

    invoke-direct {v0, v2}, La/a/a/d;-><init>(Ljava/net/DatagramPacket;)V

    invoke-virtual {v0}, La/a/a/d;->p()Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v3, La/a/a/bm;->a:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, La/a/a/bm;->a:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bm;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".run() JmDNS in:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    :cond_4
    invoke-virtual {v0}, La/a/a/d;->t()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getPort()I

    move-result v3

    sget v4, La/a/a/a/a;->a:I

    if-eq v3, v4, :cond_5

    iget-object v3, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v4

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getPort()I

    move-result v5

    invoke-virtual {v3, v0, v4, v5}, La/a/a/am;->a(La/a/a/d;Ljava/net/InetAddress;I)V

    :cond_5
    iget-object v3, p0, La/a/a/bm;->b:La/a/a/am;

    iget-object v4, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v4}, La/a/a/am;->K()Ljava/net/InetAddress;

    move-result-object v4

    sget v5, La/a/a/a/a;->a:I

    invoke-virtual {v3, v0, v4, v5}, La/a/a/am;->a(La/a/a/d;Ljava/net/InetAddress;I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    sget-object v3, La/a/a/bm;->a:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bm;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".run() exception "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0

    :catch_1
    move-exception v0

    iget-object v1, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v1}, La/a/a/am;->q()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v1}, La/a/a/am;->r()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v1}, La/a/a/am;->s()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v1}, La/a/a/am;->t()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, La/a/a/bm;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bm;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".run() exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v0}, La/a/a/am;->z()V

    goto/16 :goto_1

    :cond_6
    :try_start_3
    iget-object v3, p0, La/a/a/bm;->b:La/a/a/am;

    invoke-virtual {v3, v0}, La/a/a/am;->a(La/a/a/d;)V

    goto/16 :goto_0

    :cond_7
    sget-object v3, La/a/a/bm;->a:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, La/a/a/bm;->a:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/bm;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".run() JmDNS in message with error code:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_0
.end method
