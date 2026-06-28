.class public final enum Lkr/co/icube/baristar/BNAppInfo$ConnectionType;
.super Ljava/lang/Enum;
.source "BNAppInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/BNAppInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ConnectionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/baristar/BNAppInfo$ConnectionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

.field public static final enum TYPE_MOBILE:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

.field public static final enum TYPE_UNKNOWN:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

.field public static final enum TYPE_WIFI:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 16
    new-instance v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    const-string v1, "TYPE_MOBILE"

    invoke-direct {v0, v1, v2}, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_MOBILE:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    new-instance v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    const-string v1, "TYPE_WIFI"

    invoke-direct {v0, v1, v3}, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_WIFI:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    new-instance v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    const-string v1, "TYPE_UNKNOWN"

    invoke-direct {v0, v1, v4}, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_UNKNOWN:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    const/4 v0, 0x3

    new-array v0, v0, [Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    sget-object v1, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_MOBILE:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_WIFI:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    aput-object v1, v0, v3

    sget-object v1, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->TYPE_UNKNOWN:Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    aput-object v1, v0, v4

    sput-object v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->ENUM$VALUES:[Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/baristar/BNAppInfo$ConnectionType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/baristar/BNAppInfo$ConnectionType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/baristar/BNAppInfo$ConnectionType;->ENUM$VALUES:[Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/baristar/BNAppInfo$ConnectionType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
