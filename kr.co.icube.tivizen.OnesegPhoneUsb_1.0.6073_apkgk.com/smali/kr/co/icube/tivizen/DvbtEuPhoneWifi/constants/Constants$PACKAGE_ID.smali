.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PACKAGE_ID"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

.field public static final enum EU_DVBT_USB:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

.field public static final enum EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 9
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    const-string v1, "EU_DVBT_WIFI"

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;-><init>(Ljava/lang/String;I)V

    .line 10
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    .line 11
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    const-string v1, "EU_DVBT_USB"

    invoke-direct {v0, v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_USB:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    .line 9
    const/4 v0, 0x2

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_USB:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    aput-object v1, v0, v3

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
