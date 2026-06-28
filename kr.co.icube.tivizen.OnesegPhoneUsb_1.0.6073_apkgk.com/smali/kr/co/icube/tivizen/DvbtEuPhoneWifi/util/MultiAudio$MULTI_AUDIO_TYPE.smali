.class public final enum Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
.super Ljava/lang/Enum;
.source "MultiAudio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MULTI_AUDIO_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CLEAN_EFFECT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

.field private static final synthetic ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

.field public static final enum HEARING_IMPAIRED:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

.field public static final enum MAIN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

.field public static final enum VISUAL_IMPAIRED_COMMENTARY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;


# instance fields
.field code:B


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 63
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    const-string v1, "MAIN"

    invoke-direct {v0, v1, v2, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->MAIN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    const-string v1, "CLEAN_EFFECT"

    invoke-direct {v0, v1, v3, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->CLEAN_EFFECT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    const-string v1, "HEARING_IMPAIRED"

    invoke-direct {v0, v1, v4, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->HEARING_IMPAIRED:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    const-string v1, "VISUAL_IMPAIRED_COMMENTARY"

    invoke-direct {v0, v1, v5, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->VISUAL_IMPAIRED_COMMENTARY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    .line 62
    const/4 v0, 0x4

    new-array v0, v0, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->MAIN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    aput-object v1, v0, v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->CLEAN_EFFECT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    aput-object v1, v0, v3

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->HEARING_IMPAIRED:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    aput-object v1, v0, v4

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->VISUAL_IMPAIRED_COMMENTARY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    aput-object v1, v0, v5

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IB)V
    .locals 0
    .param p3, "code"    # B

    .prologue
    .line 67
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 68
    iput-byte p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->code:B

    .line 69
    return-void
.end method

.method public static getType(B)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
    .locals 5
    .param p0, "code"    # B

    .prologue
    .line 72
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    move-result-object v2

    array-length v3, v2

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v3, :cond_1

    .line 76
    const/4 v0, 0x0

    :cond_0
    return-object v0

    .line 72
    :cond_1
    aget-object v0, v2, v1

    .line 73
    .local v0, "t":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
    iget-byte v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->code:B

    if-eq v4, p0, :cond_0

    .line 72
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public static valueOf(Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    return-object v0
.end method

.method public static values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->ENUM$VALUES:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    array-length v1, v0

    new-array v2, v1, [Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
