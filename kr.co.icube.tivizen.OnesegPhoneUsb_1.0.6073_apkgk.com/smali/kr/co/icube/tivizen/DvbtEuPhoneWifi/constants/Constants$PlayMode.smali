.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PlayMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CHANNEL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

.field public static final enum FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 4
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    const-string v1, "CHANNEL"

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;-><init>(Ljava/lang/String;I)V

    .line 5
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->CHANNEL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    .line 6
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    const-string v1, "FILE"

    invoke-direct {v0, v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    .line 4
    const/4 v0, 0x2

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->CHANNEL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    aput-object v1, v0, v3

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
