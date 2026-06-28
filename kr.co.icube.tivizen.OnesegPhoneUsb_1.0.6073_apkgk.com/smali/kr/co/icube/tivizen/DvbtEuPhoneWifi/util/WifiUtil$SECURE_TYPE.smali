.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
.super Ljava/lang/Enum;
.source "WifiUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SECURE_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum EAP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

.field public static final enum OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

.field public static final enum PSK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

.field public static final enum WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;


# instance fields
.field private keyword:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 20
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    const-string v1, "OPEN"

    const-string v2, ""

    invoke-direct {v0, v1, v3, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    const-string v1, "WEP"

    const-string v2, "WEP"

    invoke-direct {v0, v1, v4, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    const-string v1, "PSK"

    const-string v2, "PSK"

    invoke-direct {v0, v1, v5, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->PSK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    const-string v1, "EAP"

    const-string v2, "EAP"

    invoke-direct {v0, v1, v6, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->EAP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    .line 19
    const/4 v0, 0x4

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->OPEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    aput-object v1, v0, v3

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    aput-object v1, v0, v4

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->PSK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    aput-object v1, v0, v5

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->EAP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    aput-object v1, v0, v6

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p3, "keyword"    # Ljava/lang/String;

    .prologue
    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 26
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->keyword:Ljava/lang/String;

    .line 27
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public getKeyword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 30
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil$SECURE_TYPE;->keyword:Ljava/lang/String;

    return-object v0
.end method
