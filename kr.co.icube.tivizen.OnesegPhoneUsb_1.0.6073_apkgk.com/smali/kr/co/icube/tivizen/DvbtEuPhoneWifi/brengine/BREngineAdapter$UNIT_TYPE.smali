.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;
.super Ljava/lang/Enum;
.source "BREngineAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UNIT_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

.field public static final enum DVBT_USB_GLAD_GM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

.field public static final enum DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

.field public static final enum DVBT_WIFI_PORT9981:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 45
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    const-string v1, "DVBT_WIFI_PORT9961"

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;-><init>(Ljava/lang/String;I)V

    .line 46
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 47
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    const-string v1, "DVBT_WIFI_PORT9981"

    invoke-direct {v0, v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9981:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 48
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    const-string v1, "DVBT_USB_GLAD_GM"

    invoke-direct {v0, v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_USB_GLAD_GM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 49
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    const-string v1, "DVBT_FILE"

    invoke-direct {v0, v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 44
    const/4 v0, 0x4

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9981:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    aput-object v1, v0, v3

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_USB_GLAD_GM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    aput-object v1, v0, v4

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    aput-object v1, v0, v5

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
