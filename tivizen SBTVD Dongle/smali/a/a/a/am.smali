.class public La/a/a/am;
.super La/a/a;

# interfaces
.implements La/a/a/ab;
.implements La/a/a/ae;


# static fields
.field private static b:Ljava/util/logging/Logger;

.field private static final q:Ljava/util/Random;


# instance fields
.field protected a:Ljava/lang/Thread;

.field private volatile c:Ljava/net/InetAddress;

.field private volatile d:Ljava/net/MulticastSocket;

.field private final e:Ljava/util/List;

.field private final f:Ljava/util/concurrent/ConcurrentMap;

.field private final g:Ljava/util/Set;

.field private final h:La/a/a/a;

.field private final i:Ljava/util/concurrent/ConcurrentMap;

.field private final j:Ljava/util/concurrent/ConcurrentMap;

.field private volatile k:La/a/b;

.field private l:La/a/a/aj;

.field private m:Ljava/lang/Thread;

.field private n:I

.field private o:J

.field private final p:Ljava/util/concurrent/ExecutorService;

.field private final r:Ljava/util/concurrent/locks/ReentrantLock;

.field private s:La/a/a/d;

.field private final t:Ljava/util/concurrent/ConcurrentMap;

.field private final u:Ljava/lang/String;

.field private final v:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/am;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, La/a/a/am;->q:Ljava/util/Random;

    return-void
.end method

.method public constructor <init>(Ljava/net/InetAddress;Ljava/lang/String;)V
    .locals 3

    const/16 v2, 0x14

    invoke-direct {p0}, La/a/a;-><init>()V

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, La/a/a/am;->r:Ljava/util/concurrent/locks/ReentrantLock;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La/a/a/am;->v:Ljava/lang/Object;

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "JmDNS instance created"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_0
    new-instance v0, La/a/a/a;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, La/a/a/a;-><init>(I)V

    iput-object v0, p0, La/a/a/am;->h:La/a/a/a;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, La/a/a/am;->e:Ljava/util/List;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, La/a/a/am;->g:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V

    iput-object v0, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p1, p0, p2}, La/a/a/aj;->a(Ljava/net/InetAddress;La/a/a/am;Ljava/lang/String;)La/a/a/aj;

    move-result-object v0

    iput-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    if-eqz p2, :cond_1

    :goto_0
    iput-object p2, p0, La/a/a/am;->u:Ljava/lang/String;

    invoke-virtual {p0}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-direct {p0, v0}, La/a/a/am;->a(La/a/a/aj;)V

    invoke-virtual {p0}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, La/a/a/am;->a(Ljava/util/Collection;)V

    invoke-virtual {p0}, La/a/a/am;->i()V

    return-void

    :cond_1
    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object p2

    goto :goto_0
.end method

.method public static F()Ljava/util/Random;
    .locals 1

    sget-object v0, La/a/a/am;->q:Ljava/util/Random;

    return-object v0
.end method

.method private M()V
    .locals 5

    const/4 v4, 0x0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "closeMulticastSocket()"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    if-eqz v0, :cond_3

    :try_start_0
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    iget-object v1, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->leaveGroup(Ljava/net/InetAddress;)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    :try_start_1
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    invoke-virtual {v0}, Ljava/net/MulticastSocket;->close()V

    :goto_1
    iget-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    if-eqz v0, :cond_4

    iget-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_4

    monitor-enter p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    if-eqz v0, :cond_2

    iget-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "closeMulticastSocket(): waiting for jmDNS monitor"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_1
    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    :goto_2
    :try_start_3
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v3, "closeMulticastSocket() Close socket exception "

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_3
    iput-object v4, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    :cond_3
    return-void

    :cond_4
    const/4 v0, 0x0

    :try_start_5
    iput-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    goto :goto_0
.end method

.method private N()V
    .locals 4

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "disposeServiceCollectors()"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/a/av;

    if-eqz v1, :cond_1

    invoke-virtual {p0, v0, v1}, La/a/a/am;->b(Ljava/lang/String;La/a/i;)V

    iget-object v3, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v3, v0, v1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private a(La/a/a/aj;)V
    .locals 4

    iget-object v0, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    if-nez v0, :cond_0

    invoke-virtual {p1}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    instance-of v0, v0, Ljava/net/Inet6Address;

    if-eqz v0, :cond_3

    const-string v0, "FF02::FB"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    :cond_0
    :goto_0
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    if-eqz v0, :cond_1

    invoke-direct {p0}, La/a/a/am;->M()V

    :cond_1
    new-instance v0, Ljava/net/MulticastSocket;

    sget v1, La/a/a/a/a;->a:I

    invoke-direct {v0, v1}, Ljava/net/MulticastSocket;-><init>(I)V

    iput-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, La/a/a/aj;->e()Ljava/net/NetworkInterface;

    move-result-object v0

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    invoke-virtual {p1}, La/a/a/aj;->e()Ljava/net/NetworkInterface;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->setNetworkInterface(Ljava/net/NetworkInterface;)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_1
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->setTimeToLive(I)V

    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    iget-object v1, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/InetAddress;)V

    return-void

    :cond_3
    const-string v0, "224.0.0.251"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/net/SocketException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    const-string v0, "null"

    :cond_4
    sget-object v1, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "openMulticastSocket() Set network interface exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto :goto_1
.end method

.method private a(Ljava/lang/String;La/a/i;Z)V
    .locals 9

    new-instance v2, La/a/a/az;

    invoke-direct {v2, p2, p3}, La/a/a/az;-><init>(La/a/i;Z)V

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v3}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_6

    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {v0, v3, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    new-instance v1, La/a/a/av;

    invoke-direct {v1, p1}, La/a/a/av;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v3, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v3}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/i;

    const/4 v1, 0x1

    invoke-direct {p0, v3, v0, v1}, La/a/a/am;->a(Ljava/lang/String;La/a/i;Z)V

    :cond_0
    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v3}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_2

    monitor-enter v1

    :try_start_0
    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/a;->a()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    check-cast v0, La/a/a/t;

    invoke-virtual {v0}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v5

    sget-object v6, La/a/a/a/e;->H:La/a/a/a/e;

    if-ne v5, v6, :cond_3

    invoke-virtual {v0}, La/a/a/t;->d()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v5, La/a/a/bi;

    invoke-virtual {v0}, La/a/a/t;->c()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, La/a/a/t;->c()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, La/a/a/t;->b()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, La/a/a/am;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0}, La/a/a/t;->p()La/a/g;

    move-result-object v0

    invoke-direct {v5, p0, v6, v7, v0}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_4
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/f;

    invoke-virtual {v2, v0}, La/a/a/az;->a(La/a/f;)V

    goto :goto_2

    :cond_5
    invoke-virtual {p0, p1}, La/a/a/am;->a(Ljava/lang/String;)V

    return-void

    :cond_6
    move-object v1, v0

    goto :goto_0
.end method

.method private a(Ljava/util/Collection;)V
    .locals 5

    iget-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    if-nez v0, :cond_0

    new-instance v0, La/a/a/bm;

    invoke-direct {v0, p0}, La/a/a/bm;-><init>(La/a/a/am;)V

    iput-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    iget-object v0, p0, La/a/a/am;->m:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    invoke-virtual {p0}, La/a/a/am;->e()V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    :try_start_0
    new-instance v2, La/a/a/bj;

    invoke-direct {v2, v0}, La/a/a/bj;-><init>(La/a/g;)V

    invoke-virtual {p0, v2}, La/a/a/am;->a(La/a/g;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v4, "start() Registration exception "

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private b(La/a/a/bj;)Z
    .locals 10

    const/4 v3, 0x0

    const/4 v2, 0x1

    invoke-virtual {p1}, La/a/a/bj;->u()Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    :cond_0
    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/bj;->u()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/a;->a(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    sget-object v1, La/a/a/a/e;->H:La/a/a/a/e;

    invoke-virtual {v0}, La/a/a/c;->e()La/a/a/a/e;

    move-result-object v8

    invoke-virtual {v1, v8}, La/a/a/a/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v5, v6}, La/a/a/c;->a(J)Z

    move-result v1

    if-nez v1, :cond_1

    move-object v1, v0

    check-cast v1, La/a/a/z;

    invoke-virtual {v1}, La/a/a/z;->v()I

    move-result v8

    invoke-virtual {p1}, La/a/a/bj;->i()I

    move-result v9

    if-ne v8, v9, :cond_2

    invoke-virtual {v1}, La/a/a/z;->s()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v9}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    :cond_2
    sget-object v7, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v8, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v7, v8}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v7

    if-eqz v7, :cond_3

    sget-object v7, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "makeServiceNameUnique() JmDNS.makeServiceNameUnique srv collision:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " s.server="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, La/a/a/z;->s()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v8, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v8}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " equals:"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, La/a/a/z;->s()Ljava/lang/String;

    move-result-object v1

    iget-object v8, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v8}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_3
    invoke-static {}, La/a/a/be;->a()La/a/a/bb;

    move-result-object v0

    iget-object v1, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v1}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {p1}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v7

    sget-object v8, La/a/a/bf;->b:La/a/a/bf;

    invoke-interface {v0, v1, v7, v8}, La/a/a/bb;->a(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/bf;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, La/a/a/bj;->b(Ljava/lang/String;)V

    move v1, v2

    :goto_0
    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, La/a/a/bj;->u()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    if-eqz v0, :cond_4

    if-eq v0, p1, :cond_4

    invoke-static {}, La/a/a/be;->a()La/a/a/bb;

    move-result-object v0

    iget-object v1, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v1}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {p1}, La/a/a/bj;->c()Ljava/lang/String;

    move-result-object v7

    sget-object v8, La/a/a/bf;->b:La/a/a/bf;

    invoke-interface {v0, v1, v7, v8}, La/a/a/bb;->a(Ljava/net/InetAddress;Ljava/lang/String;La/a/a/bf;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, La/a/a/bj;->b(Ljava/lang/String;)V

    move v1, v2

    :cond_4
    if-nez v1, :cond_0

    invoke-virtual {p1}, La/a/a/bj;->u()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    :goto_1
    return v2

    :cond_5
    move v2, v3

    goto :goto_1

    :cond_6
    move v1, v3

    goto :goto_0
.end method


# virtual methods
.method A()V
    .locals 5

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "recover() Cleanning up"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_0
    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "RECOVERING"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/am;->a()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, La/a/a/am;->C()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0}, La/a/a/am;->y()V

    invoke-direct {p0}, La/a/a/am;->N()V

    const-wide/16 v2, 0x1388

    invoke-virtual {p0, v2, v3}, La/a/a/am;->b(J)Z

    invoke-virtual {p0}, La/a/a/am;->b()V

    invoke-direct {p0}, La/a/a/am;->M()V

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {v0}, La/a/a/a;->clear()V

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "recover() All is clean"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, La/a/a/am;->r()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/g;

    check-cast v0, La/a/a/bj;

    invoke-virtual {v0}, La/a/a/bj;->z()Z

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, La/a/a/am;->m()Z

    :try_start_0
    invoke-virtual {p0}, La/a/a/am;->w()La/a/a/aj;

    move-result-object v0

    invoke-direct {p0, v0}, La/a/a/am;->a(La/a/a/aj;)V

    invoke-direct {p0, v1}, La/a/a/am;->a(Ljava/util/Collection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "recover() We are back!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    :cond_3
    :goto_2
    return-void

    :catch_0
    move-exception v0

    sget-object v1, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "recover() Start services exception "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_4
    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "recover() Could not recover we are Down!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/am;->L()La/a/b;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, La/a/a/am;->L()La/a/b;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v2

    invoke-interface {v0, v2, v1}, La/a/b;->a(La/a/a;Ljava/util/Collection;)V

    goto :goto_2
.end method

.method public B()V
    .locals 10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v1

    invoke-virtual {v1}, La/a/a/a;->a()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/a/c;

    :try_start_0
    move-object v0, v1

    check-cast v0, La/a/a/t;

    move-object v2, v0

    invoke-virtual {v2, v3, v4}, La/a/a/t;->a(J)Z

    move-result v6

    if-eqz v6, :cond_1

    sget-object v6, La/a/a/au;->a:La/a/a/au;

    invoke-virtual {p0, v3, v4, v2, v6}, La/a/a/am;->a(JLa/a/a/t;La/a/a/au;)V

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v6

    invoke-virtual {v6, v2}, La/a/a/a;->b(La/a/a/c;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    sget-object v6, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v7, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".Error while reaping records: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v7, v1, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v1, La/a/a/am;->b:Ljava/util/logging/Logger;

    invoke-virtual {p0}, La/a/a/am;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->severe(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-virtual {v2, v3, v4}, La/a/a/t;->c(J)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p0, v2}, La/a/a/am;->a(La/a/a/t;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_2
    return-void
.end method

.method public C()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    return-object v0
.end method

.method public D()J
    .locals 2

    iget-wide v0, p0, La/a/a/am;->o:J

    return-wide v0
.end method

.method public E()I
    .locals 1

    iget v0, p0, La/a/a/am;->n:I

    return v0
.end method

.method public G()V
    .locals 1

    iget-object v0, p0, La/a/a/am;->r:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    return-void
.end method

.method public H()V
    .locals 1

    iget-object v0, p0, La/a/a/am;->r:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void
.end method

.method public I()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    return-object v0
.end method

.method public J()Ljava/net/MulticastSocket;
    .locals 1

    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    return-object v0
.end method

.method public K()Ljava/net/InetAddress;
    .locals 1

    iget-object v0, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    return-object v0
.end method

.method public L()La/a/b;
    .locals 1

    iget-object v0, p0, La/a/a/am;->k:La/a/b;

    return-object v0
.end method

.method a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)La/a/a/bj;
    .locals 3

    invoke-virtual {p0}, La/a/a/am;->B()V

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1}, La/a/a/am;->b(Ljava/lang/String;)Z

    iget-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    new-instance v2, La/a/a/av;

    invoke-direct {v2, p1}, La/a/a/av;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/i;

    const/4 v2, 0x1

    invoke-direct {p0, v1, v0, v2}, La/a/a/am;->a(Ljava/lang/String;La/a/i;Z)V

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, La/a/a/am;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)La/a/a/bj;

    move-result-object v0

    invoke-virtual {p0, v0}, La/a/a/am;->a(La/a/a/bj;)V

    return-object v0
.end method

.method public a()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->a()V

    return-void
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, La/a/a/am;->n:I

    return-void
.end method

.method public a(JLa/a/a/t;La/a/a/au;)V
    .locals 5

    iget-object v1, p0, La/a/a/am;->e:Ljava/util/List;

    monitor-enter v1

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, La/a/a/am;->e:Ljava/util/List;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/g;

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v2

    invoke-interface {v0, v2, p1, p2, p3}, La/a/a/g;->a(La/a/a/a;JLa/a/a/c;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_0
    sget-object v0, La/a/a/a/e;->m:La/a/a/a/e;

    invoke-virtual {p3}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/a/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p3, p0}, La/a/a/t;->b(La/a/a/am;)La/a/f;

    move-result-object v0

    invoke-virtual {v0}, La/a/f;->d()La/a/g;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, La/a/f;->d()La/a/g;

    move-result-object v1

    invoke-virtual {v1}, La/a/g;->a()Z

    move-result v1

    if-nez v1, :cond_7

    :cond_1
    invoke-virtual {v0}, La/a/f;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, La/a/f;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v2, v3, v4}, La/a/a/am;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)La/a/a/bj;

    move-result-object v2

    invoke-virtual {v2}, La/a/g;->a()Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, La/a/a/bi;

    invoke-virtual {v0}, La/a/f;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, La/a/f;->c()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v3, v0, v2}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    :goto_1
    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v1}, La/a/f;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_4

    monitor-enter v0

    :try_start_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v0, v2

    :goto_2
    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".updating record for event: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " list "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " operation: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    sget-object v2, La/a/a/at;->a:[I

    invoke-virtual {p4}, La/a/a/au;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    :cond_3
    return-void

    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1

    :cond_4
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_2

    :pswitch_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/az;

    invoke-virtual {v0}, La/a/a/az;->b()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v0, v1}, La/a/a/az;->a(La/a/f;)V

    goto :goto_3

    :cond_5
    iget-object v3, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v4, La/a/a/aq;

    invoke-direct {v4, p0, v0, v1}, La/a/a/aq;-><init>(La/a/a/am;La/a/a/az;La/a/f;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_3

    :pswitch_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/az;

    invoke-virtual {v0}, La/a/a/az;->b()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v0, v1}, La/a/a/az;->b(La/a/f;)V

    goto :goto_4

    :cond_6
    iget-object v3, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v4, La/a/a/ar;

    invoke-direct {v4, p0, v0, v1}, La/a/a/ar;-><init>(La/a/a/am;La/a/a/az;La/a/f;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_4

    :cond_7
    move-object v1, v0

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public a(La/a/a/b/a;La/a/a/a/g;)V
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0, p1, p2}, La/a/a/aj;->a(La/a/a/b/a;La/a/a/a/g;)V

    return-void
.end method

.method public a(La/a/a/bj;)V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0, p1}, La/a/a/ae;->a(La/a/a/bj;)V

    return-void
.end method

.method a(La/a/a/d;)V
    .locals 8

    const/4 v0, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1}, La/a/a/d;->i()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v1, v0

    move v2, v0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, v0, v3, v4}, La/a/a/am;->a(La/a/a/t;J)V

    sget-object v6, La/a/a/a/e;->b:La/a/a/a/e;

    invoke-virtual {v0}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v7

    invoke-virtual {v6, v7}, La/a/a/a/e;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    sget-object v6, La/a/a/a/e;->C:La/a/a/a/e;

    invoke-virtual {v0}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v7

    invoke-virtual {v6, v7}, La/a/a/a/e;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    :cond_0
    invoke-virtual {v0, p0}, La/a/a/t;->a(La/a/a/am;)Z

    move-result v0

    or-int/2addr v2, v0

    move v0, v1

    move v1, v2

    :goto_1
    move v2, v1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0, p0}, La/a/a/t;->a(La/a/a/am;)Z

    move-result v0

    or-int/2addr v0, v1

    move v1, v2

    goto :goto_1

    :cond_2
    if-nez v2, :cond_3

    if-eqz v1, :cond_4

    :cond_3
    invoke-virtual {p0}, La/a/a/am;->e()V

    :cond_4
    return-void
.end method

.method public a(La/a/a/d;I)V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0, p1, p2}, La/a/a/ae;->a(La/a/a/d;I)V

    return-void
.end method

.method a(La/a/a/d;Ljava/net/InetAddress;I)V
    .locals 5

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".handle query: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x78

    add-long v2, v1, v3

    invoke-virtual {p1}, La/a/a/d;->i()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v0

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {v0, p0, v2, v3}, La/a/a/t;->a(La/a/a/am;J)Z

    move-result v0

    or-int/2addr v0, v1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, La/a/a/am;->G()V

    :try_start_0
    iget-object v0, p0, La/a/a/am;->s:La/a/a/d;

    if-eqz v0, :cond_2

    iget-object v0, p0, La/a/a/am;->s:La/a/a/d;

    invoke-virtual {v0, p1}, La/a/a/d;->a(La/a/a/d;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    invoke-virtual {p0}, La/a/a/am;->H()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1}, La/a/a/d;->j()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    invoke-virtual {p0, v0, v2, v3}, La/a/a/am;->a(La/a/a/t;J)V

    goto :goto_2

    :cond_2
    :try_start_1
    invoke-virtual {p1}, La/a/a/d;->a()La/a/a/d;

    move-result-object v0

    invoke-virtual {p1}, La/a/a/d;->r()Z

    move-result v2

    if-eqz v2, :cond_3

    iput-object v0, p0, La/a/a/am;->s:La/a/a/d;

    :cond_3
    invoke-virtual {p0, v0, p3}, La/a/a/am;->a(La/a/a/d;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/am;->H()V

    throw v0

    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {p0}, La/a/a/am;->e()V

    :cond_5
    return-void
.end method

.method public a(La/a/a/g;)V
    .locals 1

    iget-object v0, p0, La/a/a/am;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(La/a/a/g;La/a/a/k;)V
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v0, p0, La/a/a/am;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p2, :cond_1

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {p2}, La/a/a/k;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, La/a/a/a;->a(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/c;

    invoke-virtual {p2, v0}, La/a/a/k;->f(La/a/a/c;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v1, v2}, La/a/a/c;->a(J)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v4

    invoke-interface {p1, v4, v1, v2, v0}, La/a/a/g;->a(La/a/a/a;JLa/a/a/c;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(La/a/a/i;)V
    .locals 6

    invoke-virtual {p1}, La/a/a/i;->v()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, La/a/a/i;->b()[B

    move-result-object v0

    new-instance v1, Ljava/net/DatagramPacket;

    array-length v2, v0

    iget-object v3, p0, La/a/a/am;->c:Ljava/net/InetAddress;

    sget v4, La/a/a/a/a;->a:I

    invoke-direct {v1, v0, v2, v3, v4}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    new-instance v0, La/a/a/d;

    invoke-direct {v0, v1}, La/a/a/d;-><init>(Ljava/net/DatagramPacket;)V

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->FINEST:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "send("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") JmDNS out:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/logging/Logger;->finest(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, La/a/a/am;->d:Ljava/net/MulticastSocket;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/net/MulticastSocket;->isClosed()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Ljava/net/MulticastSocket;->send(Ljava/net/DatagramPacket;)V

    :cond_1
    return-void

    :catch_0
    move-exception v0

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "send("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ") - JmDNS can not parse what it sends!!!"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/logging/Logger;->throwing(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public a(La/a/a/t;)V
    .locals 3

    invoke-virtual {p1}, La/a/a/t;->p()La/a/g;

    move-result-object v0

    iget-object v1, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v0}, La/a/g;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, La/a/g;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, La/a/a/am;->a(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method a(La/a/a/t;J)V
    .locals 7

    sget-object v2, La/a/a/au;->e:La/a/a/au;

    invoke-virtual {p1, p2, p3}, La/a/a/t;->a(J)Z

    move-result v3

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " handle response: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, La/a/a/t;->i()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p1}, La/a/a/t;->j()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p1}, La/a/a/t;->g()Z

    move-result v1

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v0

    invoke-virtual {v0, p1}, La/a/a/a;->a(La/a/a/c;)La/a/a/c;

    move-result-object v0

    check-cast v0, La/a/a/t;

    sget-object v4, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v5, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v4, v5}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " handle response cached record: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_1
    if-eqz v1, :cond_3

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v1

    invoke-virtual {p1}, La/a/a/t;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, La/a/a/a;->a(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/a/c;

    invoke-virtual {p1}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v5

    invoke-virtual {v1}, La/a/a/c;->e()La/a/a/a/e;

    move-result-object v6

    invoke-virtual {v5, v6}, La/a/a/a/e;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {p1}, La/a/a/t;->f()La/a/a/a/d;

    move-result-object v5

    invoke-virtual {v1}, La/a/a/c;->f()La/a/a/a/d;

    move-result-object v6

    invoke-virtual {v5, v6}, La/a/a/a/d;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    if-eq v1, v0, :cond_2

    check-cast v1, La/a/a/t;

    invoke-virtual {v1, p2, p3}, La/a/a/t;->d(J)V

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_a

    if-eqz v3, :cond_6

    invoke-virtual {p1}, La/a/a/t;->r()I

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, La/a/a/au;->e:La/a/a/au;

    invoke-virtual {v0, p2, p3}, La/a/a/t;->d(J)V

    move-object v0, p1

    :goto_1
    invoke-virtual {v0}, La/a/a/t;->e()La/a/a/a/e;

    move-result-object v2

    sget-object v4, La/a/a/a/e;->m:La/a/a/a/e;

    if-ne v2, v4, :cond_c

    const/4 v2, 0x0

    invoke-virtual {v0}, La/a/a/t;->i()Z

    move-result v4

    if-eqz v4, :cond_b

    if-nez v3, :cond_4

    check-cast v0, La/a/a/y;

    invoke-virtual {v0}, La/a/a/y;->s()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, La/a/a/am;->b(Ljava/lang/String;)Z

    :cond_4
    :goto_2
    return-void

    :cond_5
    sget-object v1, La/a/a/au;->a:La/a/a/au;

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v2

    invoke-virtual {v2, v0}, La/a/a/a;->b(La/a/a/c;)Z

    move-object v0, p1

    goto :goto_1

    :cond_6
    invoke-virtual {p1, v0}, La/a/a/t;->a(La/a/a/t;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p1, v0}, La/a/a/t;->b(La/a/a/c;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p1}, La/a/a/t;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_9

    :cond_7
    invoke-virtual {p1}, La/a/a/t;->o()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, La/a/a/au;->b:La/a/a/au;

    move-object v1, v0

    move-object v0, p1

    goto :goto_1

    :cond_8
    sget-object v0, La/a/a/au;->c:La/a/a/au;

    move-object v1, v0

    move-object v0, p1

    goto :goto_1

    :cond_9
    invoke-virtual {v0, p1}, La/a/a/t;->d(La/a/a/t;)V

    move-object v1, v2

    goto :goto_1

    :cond_a
    if-nez v3, :cond_d

    sget-object v0, La/a/a/au;->c:La/a/a/au;

    move-object v1, v0

    move-object v0, p1

    goto :goto_1

    :cond_b
    invoke-virtual {v0}, La/a/a/t;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, La/a/a/am;->b(Ljava/lang/String;)Z

    move-result v3

    or-int/2addr v2, v3

    if-eqz v2, :cond_c

    sget-object v2, La/a/a/au;->e:La/a/a/au;

    if-ne v1, v2, :cond_c

    sget-object v1, La/a/a/au;->d:La/a/a/au;

    :cond_c
    sget-object v2, La/a/a/au;->e:La/a/a/au;

    if-eq v1, v2, :cond_4

    invoke-virtual {p0, p2, p3, v0, v1}, La/a/a/am;->a(JLa/a/a/t;La/a/a/au;)V

    goto :goto_2

    :cond_d
    move-object v1, v2

    move-object v0, p1

    goto :goto_1
.end method

.method a(La/a/f;)V
    .locals 4

    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, La/a/f;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, La/a/f;->d()La/a/g;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, La/a/f;->d()La/a/g;

    move-result-object v1

    invoke-virtual {v1}, La/a/g;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/az;

    iget-object v2, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v3, La/a/a/an;

    invoke-direct {v3, p0, v0, p1}, La/a/a/an;-><init>(La/a/a/am;La/a/a/az;La/a/f;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_0
    return-void
.end method

.method public a(La/a/g;)V
    .locals 4

    const-wide/16 v2, 0x1770

    invoke-virtual {p0}, La/a/a/am;->s()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/am;->t()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This DNS is closed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    check-cast p1, La/a/a/bj;

    invoke-virtual {p1}, La/a/a/bj;->E()La/a/a/am;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, La/a/a/bj;->E()La/a/a/am;

    move-result-object v0

    if-eq v0, p0, :cond_2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "A service information can only be registered with a single instamce of JmDNS."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, La/a/a/bj;->u()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "A service information can only be registered once."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-virtual {p1, p0}, La/a/a/bj;->a(La/a/a/am;)V

    invoke-virtual {p1}, La/a/a/bj;->t()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, La/a/a/am;->b(Ljava/lang/String;)Z

    invoke-virtual {p1}, La/a/a/bj;->z()Z

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, La/a/a/bj;->c(Ljava/lang/String;)V

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->c()Ljava/net/Inet4Address;

    move-result-object v0

    invoke-virtual {p1, v0}, La/a/a/bj;->a(Ljava/net/Inet4Address;)V

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->d()Ljava/net/Inet6Address;

    move-result-object v0

    invoke-virtual {p1, v0}, La/a/a/bj;->a(Ljava/net/Inet6Address;)V

    invoke-virtual {p0, v2, v3}, La/a/a/am;->a(J)Z

    invoke-direct {p0, p1}, La/a/a/am;->b(La/a/a/bj;)Z

    :goto_0
    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {p1}, La/a/a/bj;->u()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-direct {p0, p1}, La/a/a/am;->b(La/a/a/bj;)Z

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, La/a/a/am;->e()V

    invoke-virtual {p1, v2, v3}, La/a/a/bj;->a(J)Z

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerService() JmDNS registered service as "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0, p1}, La/a/a/ae;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;La/a/i;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, La/a/a/am;->a(Ljava/lang/String;La/a/i;Z)V

    return-void
.end method

.method public a(J)Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0, p1, p2}, La/a/a/aj;->a(J)Z

    move-result v0

    return v0
.end method

.method public a(La/a/a/b/a;)Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0, p1}, La/a/a/aj;->a(La/a/a/b/a;)Z

    move-result v0

    return v0
.end method

.method b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)La/a/a/bj;
    .locals 10

    new-instance v0, La/a/a/bj;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    check-cast v8, [B

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v7, p4

    invoke-direct/range {v0 .. v8}, La/a/a/bj;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIZ[B)V

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v7

    new-instance v1, La/a/a/y;

    sget-object v3, La/a/a/a/d;->g:La/a/a/a/d;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v6

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    invoke-virtual {v7, v1}, La/a/a/a;->a(La/a/a/c;)La/a/a/c;

    move-result-object v1

    instance-of v2, v1, La/a/a/t;

    if-eqz v2, :cond_8

    check-cast v1, La/a/a/t;

    invoke-virtual {v1, p4}, La/a/a/t;->a(Z)La/a/g;

    move-result-object v1

    check-cast v1, La/a/a/bj;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, La/a/a/bj;->v()Ljava/util/Map;

    move-result-object v2

    const/4 v5, 0x0

    const-string v4, ""

    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v3

    invoke-virtual {v0}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v6

    sget-object v7, La/a/a/a/e;->H:La/a/a/a/e;

    sget-object v8, La/a/a/a/d;->g:La/a/a/a/d;

    invoke-virtual {v3, v6, v7, v8}, La/a/a/a;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)La/a/a/c;

    move-result-object v3

    instance-of v6, v3, La/a/a/t;

    if-eqz v6, :cond_9

    check-cast v3, La/a/a/t;

    invoke-virtual {v3, p4}, La/a/a/t;->a(Z)La/a/g;

    move-result-object v8

    if-eqz v8, :cond_9

    new-instance v1, La/a/a/bj;

    invoke-virtual {v8}, La/a/g;->i()I

    move-result v3

    invoke-virtual {v8}, La/a/g;->k()I

    move-result v4

    invoke-virtual {v8}, La/a/g;->j()I

    move-result v5

    const/4 v7, 0x0

    check-cast v7, [B

    move v6, p4

    invoke-direct/range {v1 .. v7}, La/a/a/bj;-><init>(Ljava/util/Map;IIIZ[B)V

    invoke-virtual {v8}, La/a/g;->l()[B

    move-result-object v3

    invoke-virtual {v8}, La/a/g;->e()Ljava/lang/String;

    move-result-object v2

    move-object v4, v1

    :goto_0
    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v1

    sget-object v5, La/a/a/a/e;->b:La/a/a/a/e;

    sget-object v6, La/a/a/a/d;->g:La/a/a/a/d;

    invoke-virtual {v1, v2, v5, v6}, La/a/a/a;->b(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/a/c;

    instance-of v6, v1, La/a/a/t;

    if-eqz v6, :cond_0

    check-cast v1, La/a/a/t;

    invoke-virtual {v1, p4}, La/a/a/t;->a(Z)La/a/g;

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v6}, La/a/g;->g()[Ljava/net/Inet4Address;

    move-result-object v7

    array-length v8, v7

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v8, :cond_1

    aget-object v9, v7, v1

    invoke-virtual {v4, v9}, La/a/a/bj;->a(Ljava/net/Inet4Address;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1
    invoke-virtual {v6}, La/a/g;->l()[B

    move-result-object v1

    invoke-virtual {v4, v1}, La/a/a/bj;->a([B)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v1

    sget-object v5, La/a/a/a/e;->C:La/a/a/a/e;

    sget-object v6, La/a/a/a/d;->g:La/a/a/a/d;

    invoke-virtual {v1, v2, v5, v6}, La/a/a/a;->b(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/a/c;

    instance-of v5, v1, La/a/a/t;

    if-eqz v5, :cond_3

    check-cast v1, La/a/a/t;

    invoke-virtual {v1, p4}, La/a/a/t;->a(Z)La/a/g;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, La/a/g;->h()[Ljava/net/Inet6Address;

    move-result-object v6

    array-length v7, v6

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v7, :cond_4

    aget-object v8, v6, v1

    invoke-virtual {v4, v8}, La/a/a/bj;->a(Ljava/net/Inet6Address;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_4
    invoke-virtual {v5}, La/a/g;->l()[B

    move-result-object v1

    invoke-virtual {v4, v1}, La/a/a/bj;->a([B)V

    goto :goto_3

    :cond_5
    invoke-virtual {p0}, La/a/a/am;->u()La/a/a/a;

    move-result-object v1

    invoke-virtual {v4}, La/a/a/bj;->d()Ljava/lang/String;

    move-result-object v2

    sget-object v5, La/a/a/a/e;->q:La/a/a/a/e;

    sget-object v6, La/a/a/a/d;->g:La/a/a/a/d;

    invoke-virtual {v1, v2, v5, v6}, La/a/a/a;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;)La/a/a/c;

    move-result-object v1

    instance-of v2, v1, La/a/a/t;

    if-eqz v2, :cond_6

    check-cast v1, La/a/a/t;

    invoke-virtual {v1, p4}, La/a/a/t;->a(Z)La/a/g;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, La/a/g;->l()[B

    move-result-object v1

    invoke-virtual {v4, v1}, La/a/a/bj;->a([B)V

    :cond_6
    invoke-virtual {v4}, La/a/a/bj;->l()[B

    move-result-object v1

    array-length v1, v1

    if-nez v1, :cond_7

    invoke-virtual {v4, v3}, La/a/a/bj;->a([B)V

    :cond_7
    invoke-virtual {v4}, La/a/a/bj;->a()Z

    move-result v1

    if-eqz v1, :cond_8

    move-object v0, v4

    :cond_8
    return-object v0

    :cond_9
    move-object v2, v4

    move-object v3, v5

    move-object v4, v1

    goto/16 :goto_0
.end method

.method public b()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->b()V

    return-void
.end method

.method public b(La/a/a/b/a;)V
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0, p1}, La/a/a/aj;->b(La/a/a/b/a;)V

    return-void
.end method

.method public b(La/a/a/d;)V
    .locals 1

    invoke-virtual {p0}, La/a/a/am;->G()V

    :try_start_0
    iget-object v0, p0, La/a/a/am;->s:La/a/a/d;

    if-ne v0, p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, La/a/a/am;->s:La/a/a/d;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    invoke-virtual {p0}, La/a/a/am;->H()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, La/a/a/am;->H()V

    throw v0
.end method

.method public b(Ljava/lang/String;La/a/i;)V
    .locals 4

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    monitor-enter v0

    :try_start_0
    new-instance v2, La/a/a/az;

    const/4 v3, 0x0

    invoke-direct {v2, p2, v3}, La/a/a/az;-><init>(La/a/i;Z)V

    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, v1, v0}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_0
    monitor-exit v0

    :cond_1
    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public b(J)Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0, p1, p2}, La/a/a/aj;->b(J)Z

    move-result v0

    return v0
.end method

.method public b(La/a/a/b/a;La/a/a/a/g;)Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0, p1, p2}, La/a/a/aj;->b(La/a/a/b/a;La/a/a/a/g;)Z

    move-result v0

    return v0
.end method

.method public b(Ljava/lang/String;)Z
    .locals 13

    const/4 v11, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    invoke-static {p1}, La/a/a/bj;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    sget-object v0, La/a/h;->a:La/a/h;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, La/a/h;->b:La/a/h;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, La/a/h;->c:La/a/h;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v4, La/a/h;->e:La/a/h;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "."

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "."

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    sget-object v1, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v8, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v1, v8}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v8, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, ".registering service type: "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v9, " as: "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, " subtype: "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v7}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dns-sd"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "in-addr.arpa"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ip6.arpa"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    new-instance v1, La/a/a/aw;

    invoke-direct {v1, v4}, La/a/a/aw;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v7, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    move v1, v6

    :goto_3
    if-eqz v1, :cond_6

    iget-object v0, p0, La/a/a/am;->g:Ljava/util/Set;

    iget-object v2, p0, La/a/a/am;->g:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [La/a/a/ba;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La/a/a/ba;

    new-instance v8, La/a/a/bi;

    const-string v2, ""

    invoke-direct {v8, p0, v4, v2, v11}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    array-length v9, v0

    move v2, v5

    :goto_4
    if-ge v2, v9, :cond_6

    aget-object v10, v0, v2

    iget-object v11, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v12, La/a/a/ao;

    invoke-direct {v12, p0, v10, v8}, La/a/a/ao;-><init>(La/a/a/am;La/a/a/ba;La/a/f;)V

    invoke-interface {v11, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1
    const-string v4, ""

    goto/16 :goto_0

    :cond_2
    const-string v1, ""

    goto/16 :goto_1

    :cond_3
    const-string v1, ""

    goto :goto_2

    :cond_4
    move v1, v5

    goto :goto_3

    :cond_5
    move v1, v5

    :cond_6
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    iget-object v0, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, v7}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/aw;

    if-eqz v0, :cond_9

    invoke-virtual {v0, v3}, La/a/a/aw;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    monitor-enter v0

    :try_start_0
    invoke-virtual {v0, v3}, La/a/a/aw;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v0, v3}, La/a/a/aw;->b(Ljava/lang/String;)Z

    iget-object v1, p0, La/a/a/am;->g:Ljava/util/Set;

    iget-object v2, p0, La/a/a/am;->g:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [La/a/a/ba;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [La/a/a/ba;

    new-instance v2, La/a/a/bi;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "._sub."

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    const/4 v7, 0x0

    invoke-direct {v2, p0, v3, v4, v7}, La/a/a/bi;-><init>(La/a/a/am;Ljava/lang/String;Ljava/lang/String;La/a/g;)V

    array-length v3, v1

    :goto_5
    if-ge v5, v3, :cond_7

    aget-object v4, v1, v5

    iget-object v7, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    new-instance v8, La/a/a/ap;

    invoke-direct {v8, p0, v4, v2}, La/a/a/ap;-><init>(La/a/a/am;La/a/a/ba;La/a/f;)V

    invoke-interface {v7, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_7
    move v1, v6

    :cond_8
    monitor-exit v0

    :cond_9
    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public c()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->c()V

    return-void
.end method

.method public c(J)V
    .locals 0

    iput-wide p1, p0, La/a/a/am;->o:J

    return-void
.end method

.method public close()V
    .locals 3

    invoke-virtual {p0}, La/a/a/am;->s()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cancelling JmDNS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, La/a/a/am;->l()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "Canceling the timer"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/am;->c()V

    invoke-virtual {p0}, La/a/a/am;->y()V

    invoke-direct {p0}, La/a/a/am;->N()V

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wait for JmDNS cancel: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_2
    const-wide/16 v0, 0x1388

    invoke-virtual {p0, v0, v1}, La/a/a/am;->b(J)Z

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "Canceling the state timer"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/am;->d()V

    iget-object v0, p0, La/a/a/am;->p:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    invoke-direct {p0}, La/a/a/am;->M()V

    iget-object v0, p0, La/a/a/am;->a:Ljava/lang/Thread;

    if-eqz v0, :cond_3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    iget-object v1, p0, La/a/a/am;->a:Ljava/lang/Thread;

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->removeShutdownHook(Ljava/lang/Thread;)Z

    :cond_3
    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->c(La/a/a/am;)V

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "JmDNS closed."

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_4
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, La/a/a/am;->a(La/a/a/b/a;)Z

    goto/16 :goto_0
.end method

.method public d()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->d()V

    return-void
.end method

.method public e()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->e()V

    return-void
.end method

.method public f()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->f()V

    return-void
.end method

.method public g()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->g()V

    return-void
.end method

.method public h()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->h()V

    return-void
.end method

.method public i()V
    .locals 2

    invoke-static {}, La/a/a/ah;->a()La/a/a/ah;

    move-result-object v0

    invoke-virtual {p0}, La/a/a/am;->n()La/a/a/am;

    move-result-object v1

    invoke-virtual {v0, v1}, La/a/a/ah;->b(La/a/a/am;)La/a/a/ae;

    move-result-object v0

    invoke-interface {v0}, La/a/a/ae;->i()V

    return-void
.end method

.method public j()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->g()Z

    move-result v0

    return v0
.end method

.method public k()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->h()Z

    move-result v0

    return v0
.end method

.method public l()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->i()Z

    move-result v0

    return v0
.end method

.method public m()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->j()Z

    move-result v0

    return v0
.end method

.method public n()La/a/a/am;
    .locals 0

    return-object p0
.end method

.method public o()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->k()Z

    move-result v0

    return v0
.end method

.method public p()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->l()Z

    move-result v0

    return v0
.end method

.method public q()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->m()Z

    move-result v0

    return v0
.end method

.method public r()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->n()Z

    move-result v0

    return v0
.end method

.method public s()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->o()Z

    move-result v0

    return v0
.end method

.method public t()Z
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->p()Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v0, 0x800

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\t---- Local Host -----"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\t"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "\n\t---- Services -----"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "\n\t\tService: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v3, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\t---- Types ----"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, La/a/a/am;->j:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v3, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/aw;

    const-string v3, "\n\t\tType: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, La/a/a/aw;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, La/a/a/aw;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v0, "no subtypes"

    :cond_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/am;->h:La/a/a/a;

    invoke-virtual {v0}, La/a/a/a;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\t---- Service Collectors ----"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "\n\t\tService Collector: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, La/a/a/am;->t:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v3, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\t---- Service Listeners ----"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v3, "\n\t\tService Listener: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, La/a/a/am;->f:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v3, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public u()La/a/a/a;
    .locals 1

    iget-object v0, p0, La/a/a/am;->h:La/a/a/a;

    return-object v0
.end method

.method public v()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, La/a/a/am;->u:Ljava/lang/String;

    return-object v0
.end method

.method public w()La/a/a/aj;
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    return-object v0
.end method

.method public x()Ljava/net/InetAddress;
    .locals 1

    iget-object v0, p0, La/a/a/am;->l:La/a/a/aj;

    invoke-virtual {v0}, La/a/a/aj;->b()Ljava/net/InetAddress;

    move-result-object v0

    return-object v0
.end method

.method public y()V
    .locals 6

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    const-string v1, "unregisterAllServices()"

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v2, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/bj;

    if-eqz v0, :cond_1

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cancelling service info: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v0}, La/a/a/bj;->y()Z

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, La/a/a/am;->h()V

    iget-object v0, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La/a/a/bj;

    if-eqz v1, :cond_4

    sget-object v3, La/a/a/am;->b:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wait for service info cancel: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_5
    const-wide/16 v3, 0x1388

    invoke-virtual {v1, v3, v4}, La/a/a/bj;->b(J)Z

    iget-object v3, p0, La/a/a/am;->i:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v3, v0, v1}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    return-void
.end method

.method public z()V
    .locals 4

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "recover()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    invoke-virtual {p0}, La/a/a/am;->s()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/am;->t()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/am;->q()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, La/a/a/am;->r()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v1, p0, La/a/a/am;->v:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {p0}, La/a/a/am;->k()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, La/a/a/am;->b:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "recover() thread "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    new-instance v0, La/a/a/as;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/am;->v()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".recover()"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, p0, v2}, La/a/a/as;-><init>(La/a/a/am;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
