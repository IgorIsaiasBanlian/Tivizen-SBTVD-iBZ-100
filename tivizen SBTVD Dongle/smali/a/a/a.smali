.class public abstract La/a/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/net/InetAddress;)La/a/a;
    .locals 2

    new-instance v0, La/a/a/am;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, La/a/a/am;-><init>(Ljava/net/InetAddress;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;La/a/i;)V
.end method

.method public abstract b(Ljava/lang/String;La/a/i;)V
.end method
