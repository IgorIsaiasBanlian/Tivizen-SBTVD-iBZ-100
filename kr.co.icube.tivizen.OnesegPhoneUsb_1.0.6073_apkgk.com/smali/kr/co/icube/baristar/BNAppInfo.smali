.class public Lkr/co/icube/baristar/BNAppInfo;
.super Ljava/lang/Object;
.source "BNAppInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/baristar/BNAppInfo$ConnectionType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static singleton:Lkr/co/icube/baristar/BNAppInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 13
    const-class v0, Lkr/co/icube/baristar/BNAppInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/baristar/BNAppInfo;->TAG:Ljava/lang/String;

    .line 21
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static instance()Lkr/co/icube/baristar/BNAppInfo;
    .locals 1

    .prologue
    .line 25
    sget-object v0, Lkr/co/icube/baristar/BNAppInfo;->singleton:Lkr/co/icube/baristar/BNAppInfo;

    if-nez v0, :cond_0

    .line 27
    new-instance v0, Lkr/co/icube/baristar/BNAppInfo;

    invoke-direct {v0}, Lkr/co/icube/baristar/BNAppInfo;-><init>()V

    sput-object v0, Lkr/co/icube/baristar/BNAppInfo;->singleton:Lkr/co/icube/baristar/BNAppInfo;

    .line 30
    :cond_0
    sget-object v0, Lkr/co/icube/baristar/BNAppInfo;->singleton:Lkr/co/icube/baristar/BNAppInfo;

    return-object v0
.end method


# virtual methods
.method public getBaseConnectionType()Lkr/co/icube/baristar/BNAppInfo$ConnectionType;
    .locals 6

    .prologue
    .line 61
    invoke-static {}, Lkr/co/icube/baristar/BNAppDelegate;->getInstance()Lkr/co/icube/baristar/BNAppDelegate;

    move-result-object v2

    .line 62
    .local v2, "delegate":Lkr/co/icube/baristar/BNAppDelegate;
    const-string v4, "connectivity"

    invoke-virtual {v2, v4}, Lkr/co/icube/baristar/BNAppDelegate;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 63
    .local v0, "connection":Landroid/net/ConnectivityManager;
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v3

    .line 65
    .local v3, "netInfo":Landroid/net/NetworkInfo;
    const/4 v1, 0x0

    .line 66
    .local v1, "connectionType":Lkr/co/icube/baristar/BNAppInfo$ConnectionType;
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getType()I

    move-result v4

    if-nez v4, :cond_0

    .line 68
    sget-object v1, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_MOBILE:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    .line 79
    :goto_0
    return-object v1

    .line 70
    :cond_0
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->getType()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 72
    sget-object v1, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_WIFI:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    .line 73
    goto :goto_0

    .line 76
    :cond_1
    sget-object v1, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_UNKNOWN:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    goto :goto_0
.end method

.method public getBaseVersion()Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 43
    invoke-static {}, Lkr/co/icube/baristar/BNAppDelegate;->getInstance()Lkr/co/icube/baristar/BNAppDelegate;

    move-result-object v0

    .line 44
    .local v0, "delegate":Lkr/co/icube/baristar/BNAppDelegate;
    invoke-virtual {v0}, Lkr/co/icube/baristar/BNAppDelegate;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 46
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    const/4 v3, 0x0

    .line 49
    .local v3, "res":Ljava/lang/String;
    :try_start_0
    invoke-virtual {p0}, Lkr/co/icube/baristar/BNAppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget-object v3, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    :goto_0
    return-object v3

    .line 51
    :catch_0
    move-exception v1

    .line 53
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    sget-object v4, Lkr/co/icube/baristar/BNAppInfo;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 2

    .prologue
    .line 36
    invoke-static {}, Lkr/co/icube/baristar/BNAppDelegate;->getInstance()Lkr/co/icube/baristar/BNAppDelegate;

    move-result-object v0

    .line 38
    .local v0, "delegate":Lkr/co/icube/baristar/BNAppDelegate;
    invoke-virtual {v0}, Lkr/co/icube/baristar/BNAppDelegate;->getPackageName()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
