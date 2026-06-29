.class public final La/a/a/d;
.super La/a/a/h;


# static fields
.field public static a:Z

.field private static g:Ljava/util/logging/Logger;

.field private static final l:[C


# instance fields
.field private final h:Ljava/net/DatagramPacket;

.field private final i:J

.field private final j:La/a/a/f;

.field private k:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, La/a/a/d;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, La/a/a/d;->g:Ljava/util/logging/Logger;

    const/4 v0, 0x1

    sput-boolean v0, La/a/a/d;->a:Z

    const/16 v0, 0x10

    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, La/a/a/d;->l:[C

    return-void

    nop

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method private constructor <init>(IIZLjava/net/DatagramPacket;J)V
    .locals 3

    invoke-direct {p0, p1, p2, p3}, La/a/a/h;-><init>(IIZ)V

    iput-object p4, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    new-instance v0, La/a/a/f;

    invoke-virtual {p4}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v1

    invoke-virtual {p4}, Ljava/net/DatagramPacket;->getLength()I

    move-result v2

    invoke-direct {v0, v1, v2}, La/a/a/f;-><init>([BI)V

    iput-object v0, p0, La/a/a/d;->j:La/a/a/f;

    iput-wide p5, p0, La/a/a/d;->i:J

    return-void
.end method

.method public constructor <init>(Ljava/net/DatagramPacket;)V
    .locals 10

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getPort()I

    move-result v0

    sget v3, La/a/a/a/a;->a:I

    if-ne v0, v3, :cond_0

    move v0, v1

    :goto_0
    invoke-direct {p0, v2, v2, v0}, La/a/a/h;-><init>(IIZ)V

    iput-object p1, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    new-instance v0, La/a/a/f;

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v4

    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v5

    invoke-direct {v0, v4, v5}, La/a/a/f;-><init>([BI)V

    iput-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, La/a/a/d;->i:J

    const/16 v0, 0x5b4

    iput v0, p0, La/a/a/d;->k:I

    :try_start_0
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v0

    invoke-virtual {p0, v0}, La/a/a/d;->a(I)V

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v0

    invoke-virtual {p0, v0}, La/a/a/d;->b(I)V

    invoke-virtual {p0}, La/a/a/d;->q()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Received a message with a non standard operation code. Currently unsupported in the specification."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    sget-object v2, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "DNSIncoming() dump "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0, v1}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "\n exception "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v1, Ljava/io/IOException;

    const-string v2, "DNSIncoming corrupted message"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/io/IOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    :try_start_1
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v4

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v5

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v6

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v7

    if-lez v4, :cond_2

    move v0, v2

    :goto_1
    if-ge v0, v4, :cond_2

    iget-object v8, p0, La/a/a/d;->c:Ljava/util/List;

    invoke-direct {p0}, La/a/a/d;->x()La/a/a/k;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    if-lez v5, :cond_4

    move v0, v2

    :goto_2
    if-ge v0, v5, :cond_4

    invoke-direct {p0, v3}, La/a/a/d;->a(Ljava/net/InetAddress;)La/a/a/t;

    move-result-object v4

    if-eqz v4, :cond_3

    iget-object v8, p0, La/a/a/d;->d:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    if-lez v6, :cond_6

    move v0, v2

    :goto_3
    if-ge v0, v6, :cond_6

    invoke-direct {p0, v3}, La/a/a/d;->a(Ljava/net/InetAddress;)La/a/a/t;

    move-result-object v4

    if-eqz v4, :cond_5

    iget-object v5, p0, La/a/a/d;->e:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_6
    if-lez v7, :cond_8

    :goto_4
    if-ge v2, v7, :cond_8

    invoke-direct {p0, v3}, La/a/a/d;->a(Ljava/net/InetAddress;)La/a/a/t;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v4, p0, La/a/a/d;->f:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->available()I

    move-result v0

    if-lez v0, :cond_9

    new-instance v0, Ljava/io/IOException;

    const-string v2, "Received a message with the wrong length."

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_9
    return-void
.end method

.method private a(Ljava/net/InetAddress;)La/a/a/t;
    .locals 13

    const/4 v11, 0x2

    const/4 v9, 0x1

    const/4 v7, 0x0

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->c()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v0

    invoke-static {v0}, La/a/a/a/e;->a(I)La/a/a/a/e;

    move-result-object v0

    sget-object v2, La/a/a/a/e;->a:La/a/a/a/e;

    if-ne v0, v2, :cond_0

    sget-object v2, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not find record type. domain: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0, v9}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v2}, La/a/a/f;->a()I

    move-result v5

    sget-object v2, La/a/a/a/e;->P:La/a/a/a/e;

    if-ne v0, v2, :cond_5

    sget-object v2, La/a/a/a/d;->a:La/a/a/a/d;

    :goto_0
    sget-object v3, La/a/a/a/d;->a:La/a/a/a/d;

    if-ne v2, v3, :cond_1

    sget-object v3, La/a/a/a/e;->P:La/a/a/a/e;

    if-eq v0, v3, :cond_1

    sget-object v3, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v4, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Could not find record class. domain: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " type: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {p0, v9}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v2, v5}, La/a/a/a/d;->a(I)Z

    move-result v3

    iget-object v4, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v4}, La/a/a/f;->b()I

    move-result v4

    iget-object v6, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v6}, La/a/a/f;->a()I

    move-result v6

    const/4 v8, 0x0

    sget-object v9, La/a/a/e;->c:[I

    invoke-virtual {v0}, La/a/a/a/e;->ordinal()I

    move-result v10

    aget v9, v9, v10

    packed-switch v9, :pswitch_data_0

    sget-object v1, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    invoke-virtual {v1, v2}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, La/a/a/d;->g:Ljava/util/logging/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DNSIncoming() unknown type:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/logging/Logger;->finer(Ljava/lang/String;)V

    :cond_2
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    int-to-long v1, v6

    invoke-virtual {v0, v1, v2}, La/a/a/f;->skip(J)J

    :cond_3
    move-object v0, v8

    :goto_1
    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, La/a/a/t;->a(Ljava/net/InetAddress;)V

    :cond_4
    return-object v0

    :cond_5
    invoke-static {v5}, La/a/a/a/d;->b(I)La/a/a/a/d;

    move-result-object v2

    goto/16 :goto_0

    :pswitch_0
    new-instance v0, La/a/a/w;

    iget-object v5, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v5, v6}, La/a/a/f;->a(I)[B

    move-result-object v5

    invoke-direct/range {v0 .. v5}, La/a/a/w;-><init>(Ljava/lang/String;La/a/a/a/d;ZI[B)V

    goto :goto_1

    :pswitch_1
    new-instance v0, La/a/a/x;

    iget-object v5, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v5, v6}, La/a/a/f;->a(I)[B

    move-result-object v5

    invoke-direct/range {v0 .. v5}, La/a/a/x;-><init>(Ljava/lang/String;La/a/a/a/d;ZI[B)V

    goto :goto_1

    :pswitch_2
    const-string v0, ""

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->c()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    new-instance v0, La/a/a/y;

    invoke-direct/range {v0 .. v5}, La/a/a/y;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;)V

    goto :goto_1

    :cond_6
    sget-object v0, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PTR record of class: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", there was a problem reading the service name of the answer for domain:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    move-object v0, v8

    goto :goto_1

    :pswitch_3
    new-instance v0, La/a/a/aa;

    iget-object v5, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v5, v6}, La/a/a/f;->a(I)[B

    move-result-object v5

    invoke-direct/range {v0 .. v5}, La/a/a/aa;-><init>(Ljava/lang/String;La/a/a/a/d;ZI[B)V

    goto :goto_1

    :pswitch_4
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v5

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v6

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v7

    const-string v0, ""

    sget-boolean v0, La/a/a/d;->a:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->c()Ljava/lang/String;

    move-result-object v8

    :goto_2
    new-instance v0, La/a/a/z;

    invoke-direct/range {v0 .. v8}, La/a/a/z;-><init>(Ljava/lang/String;La/a/a/a/d;ZIIIILjava/lang/String;)V

    goto/16 :goto_1

    :cond_7
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->d()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :pswitch_5
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0, v6}, La/a/a/f;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_8

    invoke-virtual {v8, v7, v6}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    if-lez v6, :cond_9

    add-int/lit8 v0, v6, 0x1

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    new-instance v0, La/a/a/v;

    invoke-direct/range {v0 .. v6}, La/a/a/v;-><init>(Ljava/lang/String;La/a/a/a/d;ZILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_8
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_9
    const-string v0, ""

    goto :goto_4

    :pswitch_6
    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v0

    invoke-static {v0, v4}, La/a/a/a/f;->a(II)La/a/a/a/f;

    move-result-object v0

    const/high16 v1, 0xff0000

    and-int/2addr v1, v4

    shr-int/lit8 v1, v1, 0x10

    if-nez v1, :cond_11

    iput v5, p0, La/a/a/d;->k:I

    :cond_a
    :goto_5
    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->available()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->available()I

    move-result v0

    if-lt v0, v11, :cond_d

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v1

    invoke-static {v1}, La/a/a/a/c;->a(I)La/a/a/a/c;

    move-result-object v2

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->available()I

    move-result v0

    if-lt v0, v11, :cond_e

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->a()I

    move-result v3

    new-array v0, v7, [B

    iget-object v4, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v4}, La/a/a/f;->available()I

    move-result v4

    if-lt v4, v3, :cond_b

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0, v3}, La/a/a/f;->a(I)[B

    move-result-object v0

    :cond_b
    sget-object v3, La/a/a/e;->b:[I

    invoke-virtual {v2}, La/a/a/a/c;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_1

    goto :goto_5

    :pswitch_7
    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    :try_start_0
    aget-byte v6, v0, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v4, 0x1

    :try_start_1
    aget-byte v5, v0, v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v4, 0x6

    :try_start_2
    new-array v4, v4, [B

    const/4 v9, 0x0

    const/4 v10, 0x2

    aget-byte v10, v0, v10

    aput-byte v10, v4, v9

    const/4 v9, 0x1

    const/4 v10, 0x3

    aget-byte v10, v0, v10

    aput-byte v10, v4, v9

    const/4 v9, 0x2

    const/4 v10, 0x4

    aget-byte v10, v0, v10

    aput-byte v10, v4, v9

    const/4 v9, 0x3

    const/4 v10, 0x5

    aget-byte v10, v0, v10

    aput-byte v10, v4, v9

    const/4 v9, 0x4

    const/4 v10, 0x6

    aget-byte v10, v0, v10

    aput-byte v10, v4, v9

    const/4 v9, 0x5

    const/4 v10, 0x7

    aget-byte v10, v0, v10

    aput-byte v10, v4, v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :try_start_3
    array-length v1, v0

    const/16 v3, 0x8

    if-le v1, v3, :cond_13

    const/4 v1, 0x6

    new-array v3, v1, [B

    const/4 v1, 0x0

    const/16 v9, 0x8

    aget-byte v9, v0, v9

    aput-byte v9, v3, v1

    const/4 v1, 0x1

    const/16 v9, 0x9

    aget-byte v9, v0, v9

    aput-byte v9, v3, v1

    const/4 v1, 0x2

    const/16 v9, 0xa

    aget-byte v9, v0, v9

    aput-byte v9, v3, v1

    const/4 v1, 0x3

    const/16 v9, 0xb

    aget-byte v9, v0, v9

    aput-byte v9, v3, v1

    const/4 v1, 0x4

    const/16 v9, 0xc

    aget-byte v9, v0, v9

    aput-byte v9, v3, v1

    const/4 v1, 0x5

    const/16 v9, 0xd

    aget-byte v9, v0, v9

    aput-byte v9, v3, v1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    :goto_6
    :try_start_4
    array-length v1, v0

    const/16 v9, 0x12

    if-ne v1, v9, :cond_c

    const/4 v1, 0x4

    new-array v1, v1, [B

    const/4 v9, 0x0

    const/16 v10, 0xe

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x1

    const/16 v10, 0xf

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x2

    const/16 v10, 0x10

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x3

    const/16 v10, 0x11

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    move-object v2, v1

    :cond_c
    :try_start_5
    array-length v1, v0

    const/16 v9, 0x16

    if-ne v1, v9, :cond_12

    const/16 v1, 0x8

    new-array v1, v1, [B

    const/4 v9, 0x0

    const/16 v10, 0xe

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x1

    const/16 v10, 0xf

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x2

    const/16 v10, 0x10

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x3

    const/16 v10, 0x11

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x4

    const/16 v10, 0x12

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x5

    const/16 v10, 0x13

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x6

    const/16 v10, 0x14

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9

    const/4 v9, 0x7

    const/16 v10, 0x15

    aget-byte v10, v0, v10

    aput-byte v10, v1, v9
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    move-object v0, v1

    :goto_7
    move-object v1, v3

    move-object v2, v4

    move v3, v5

    move v4, v6

    :goto_8
    sget-object v5, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v6, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v5, v6}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v5

    if-eqz v5, :cond_a

    sget-object v5, La/a/a/d;->g:Ljava/util/logging/Logger;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Unhandled Owner OPT version: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " sequence: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " MAC address: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0, v2}, La/a/a/d;->b([B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eq v1, v2, :cond_f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " wakeup MAC address: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, v1}, La/a/a/d;->b([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_9
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " password: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, v0}, La/a/a/d;->b([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_a
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_d
    sget-object v0, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v2, "There was a problem reading the OPT record. Ignoring."

    invoke-virtual {v0, v1, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    move-object v0, v8

    goto/16 :goto_1

    :cond_e
    sget-object v0, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    const-string v2, "There was a problem reading the OPT record. Ignoring."

    invoke-virtual {v0, v1, v2}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    move-object v0, v8

    goto/16 :goto_1

    :catch_0
    move-exception v4

    move v4, v7

    move v5, v7

    move-object v12, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v12

    :goto_b
    sget-object v6, La/a/a/d;->g:Ljava/util/logging/Logger;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Malformed OPT answer. Option code: Owner data: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-direct {p0, v0}, La/a/a/d;->b([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move v3, v4

    move v4, v5

    goto/16 :goto_8

    :cond_f
    const-string v1, ""

    goto :goto_9

    :cond_10
    const-string v0, ""

    goto :goto_a

    :pswitch_8
    sget-object v1, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    invoke-virtual {v1, v3}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "There was an OPT answer. Option code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " data: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, v0}, La/a/a/d;->b([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    goto/16 :goto_5

    :pswitch_9
    sget-object v2, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "There was an OPT answer. Not currently handled. Option code: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " data: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v0}, La/a/a/d;->b([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_11
    sget-object v2, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "There was an OPT answer. Wrong version number: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " result code: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    move-object v0, v8

    goto/16 :goto_1

    :catch_1
    move-exception v4

    move v4, v7

    move v5, v6

    move-object v12, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v12

    goto/16 :goto_b

    :catch_2
    move-exception v4

    move v4, v5

    move v5, v6

    move-object v12, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v12

    goto/16 :goto_b

    :catch_3
    move-exception v1

    move-object v1, v2

    move-object v3, v4

    move-object v2, v4

    move v4, v5

    move v5, v6

    goto/16 :goto_b

    :catch_4
    move-exception v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    goto/16 :goto_b

    :catch_5
    move-exception v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    goto/16 :goto_b

    :cond_12
    move-object v0, v2

    goto/16 :goto_7

    :cond_13
    move-object v3, v4

    goto/16 :goto_6

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_7
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method

.method private b([B)Ljava/lang/String;
    .locals 5

    new-instance v1, Ljava/lang/StringBuilder;

    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v0, 0x0

    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_0

    aget-byte v2, p1, v0

    and-int/lit16 v2, v2, 0xff

    sget-object v3, La/a/a/d;->l:[C

    div-int/lit8 v4, v2, 0x10

    aget-char v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v3, La/a/a/d;->l:[C

    rem-int/lit8 v2, v2, 0x10

    aget-char v2, v3, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private x()La/a/a/k;
    .locals 6

    iget-object v0, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v0}, La/a/a/f;->c()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v1}, La/a/a/f;->a()I

    move-result v1

    invoke-static {v1}, La/a/a/a/e;->a(I)La/a/a/a/e;

    move-result-object v1

    sget-object v2, La/a/a/a/e;->a:La/a/a/a/e;

    if-ne v1, v2, :cond_0

    sget-object v2, La/a/a/d;->g:Ljava/util/logging/Logger;

    sget-object v3, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not find record type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {p0, v5}, La/a/a/d;->a(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, La/a/a/d;->j:La/a/a/f;

    invoke-virtual {v2}, La/a/a/f;->a()I

    move-result v2

    invoke-static {v2}, La/a/a/a/d;->b(I)La/a/a/a/d;

    move-result-object v3

    invoke-virtual {v3, v2}, La/a/a/a/d;->a(I)Z

    move-result v2

    invoke-static {v0, v1, v3, v2}, La/a/a/k;->a(Ljava/lang/String;La/a/a/a/e;La/a/a/a/d;Z)La/a/a/k;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()La/a/a/d;
    .locals 7

    new-instance v0, La/a/a/d;

    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v1

    invoke-virtual {p0}, La/a/a/d;->d()I

    move-result v2

    invoke-virtual {p0}, La/a/a/d;->f()Z

    move-result v3

    iget-object v4, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    iget-wide v5, p0, La/a/a/d;->i:J

    invoke-direct/range {v0 .. v6}, La/a/a/d;-><init>(IIZLjava/net/DatagramPacket;J)V

    iget v1, p0, La/a/a/d;->k:I

    iput v1, v0, La/a/a/d;->k:I

    iget-object v1, v0, La/a/a/d;->c:Ljava/util/List;

    iget-object v2, p0, La/a/a/d;->c:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, La/a/a/d;->d:Ljava/util/List;

    iget-object v2, p0, La/a/a/d;->d:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, La/a/a/d;->e:Ljava/util/List;

    iget-object v2, p0, La/a/a/d;->e:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, La/a/a/d;->f:Ljava/util/List;

    iget-object v2, p0, La/a/a/d;->f:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method a(Z)Ljava/lang/String;
    .locals 5

    const/4 v4, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/d;->w()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    iget-object v1, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {v1}, Ljava/net/DatagramPacket;->getLength()I

    move-result v1

    new-array v1, v1, [B

    iget-object v2, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    array-length v3, v1

    invoke-static {v2, v4, v1, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p0, v1}, La/a/a/d;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method a(La/a/a/d;)V
    .locals 2

    invoke-virtual {p0}, La/a/a/d;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, La/a/a/d;->r()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, La/a/a/d;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/d;->c:Ljava/util/List;

    invoke-virtual {p1}, La/a/a/d;->g()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, La/a/a/d;->d:Ljava/util/List;

    invoke-virtual {p1}, La/a/a/d;->j()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, La/a/a/d;->e:Ljava/util/List;

    invoke-virtual {p1}, La/a/a/d;->l()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, La/a/a/d;->f:Ljava/util/List;

    invoke-virtual {p1}, La/a/a/d;->n()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public b()I
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, La/a/a/d;->i:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, La/a/a/d;->k:I

    return v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, La/a/a/d;->a()La/a/a/d;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, La/a/a/d;->t()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "dns[query,"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const/16 v0, 0x3a

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getPort()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", length="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->h:Ljava/net/DatagramPacket;

    invoke-virtual {v0}, Ljava/net/DatagramPacket;->getLength()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", id=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->d()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, ", flags=0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v0

    const v2, 0x8000

    and-int/2addr v0, v2

    if-eqz v0, :cond_1

    const-string v0, ":r"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v0

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_2

    const-string v0, ":aa"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {p0}, La/a/a/d;->e()I

    move-result v0

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_3

    const-string v0, ":tc"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {p0}, La/a/a/d;->h()I

    move-result v0

    if-lez v0, :cond_4

    const-string v0, ", questions="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->h()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {p0}, La/a/a/d;->k()I

    move-result v0

    if-lez v0, :cond_5

    const-string v0, ", answers="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->k()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {p0}, La/a/a/d;->m()I

    move-result v0

    if-lez v0, :cond_6

    const-string v0, ", authorities="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->m()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_6
    invoke-virtual {p0}, La/a/a/d;->o()I

    move-result v0

    if-lez v0, :cond_7

    const-string v0, ", additionals="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, La/a/a/d;->o()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_7
    invoke-virtual {p0}, La/a/a/d;->h()I

    move-result v0

    if-lez v0, :cond_9

    const-string v0, "\nquestions:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/k;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_8
    const-string v0, "dns[response,"

    goto/16 :goto_0

    :cond_9
    invoke-virtual {p0}, La/a/a/d;->k()I

    move-result v0

    if-lez v0, :cond_a

    const-string v0, "\nanswers:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_a
    invoke-virtual {p0}, La/a/a/d;->m()I

    move-result v0

    if-lez v0, :cond_b

    const-string v0, "\nauthorities:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_b
    invoke-virtual {p0}, La/a/a/d;->o()I

    move-result v0

    if-lez v0, :cond_c

    const-string v0, "\nadditionals:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, La/a/a/d;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La/a/a/t;

    const-string v3, "\n\t"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_4

    :cond_c
    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
