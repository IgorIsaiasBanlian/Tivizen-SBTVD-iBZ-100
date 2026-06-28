.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
.super Ljava/lang/Enum;
.source "TvnbPreference.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChannelModeType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

.field public static final enum MANUAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 56
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    const-string v1, "AUTO"

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    const-string v1, "MANUAL"

    invoke-direct {v0, v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->MANUAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    .line 55
    const/4 v0, 0x2

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->MANUAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    aput-object v1, v0, v3

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .prologue
    .line 55
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
