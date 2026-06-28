.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;
.super Ljava/lang/Enum;
.source "ReceiverType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

.field public static final enum MERON:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

.field public static final enum NORMAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

.field public static final enum SATIP_DVBS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

.field public static final enum SATIP_DVBT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 4
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    const-string v1, "NORMAL"

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->NORMAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    const-string v1, "MERON"

    invoke-direct {v0, v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->MERON:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    const-string v1, "SATIP_DVBS"

    invoke-direct {v0, v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->SATIP_DVBS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    const-string v1, "SATIP_DVBT"

    invoke-direct {v0, v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->SATIP_DVBT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    .line 3
    const/4 v0, 0x4

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->NORMAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->MERON:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    aput-object v1, v0, v3

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->SATIP_DVBS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    aput-object v1, v0, v4

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->SATIP_DVBT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    aput-object v1, v0, v5

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
