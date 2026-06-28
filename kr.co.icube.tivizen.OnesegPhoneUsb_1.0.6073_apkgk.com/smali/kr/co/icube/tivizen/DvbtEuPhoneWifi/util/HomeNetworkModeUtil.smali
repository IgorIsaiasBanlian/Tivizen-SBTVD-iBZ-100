.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;
.super Ljava/lang/Object;
.source "HomeNetworkModeUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$HomeNetworkModeUtil$ENC_TYPE:[I

.field private static final instance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;


# direct methods
.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$HomeNetworkModeUtil$ENC_TYPE()[I
    .locals 3

    .prologue
    .line 3
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$HomeNetworkModeUtil$ENC_TYPE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->NONE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WPA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->WPA2:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$HomeNetworkModeUtil$ENC_TYPE:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_2

    :catch_3
    move-exception v1

    goto :goto_1
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 5
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;-><init>()V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->instance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    return-void
.end method

.method public static getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;
    .locals 1

    .prologue
    .line 11
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->instance:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;

    return-object v0
.end method


# virtual methods
.method public validatePassword(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;
    .locals 3
    .param p1, "type"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;
    .param p2, "password"    # Ljava/lang/String;

    .prologue
    .line 28
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$util$HomeNetworkModeUtil$ENC_TYPE()[I

    move-result-object v1

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 56
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_5

    .line 58
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->INVALID_PASSWORD_LENGTH_WPA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    .line 61
    :goto_0
    return-object v1

    .line 30
    :pswitch_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->OK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    goto :goto_0

    .line 33
    :pswitch_1
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    .line 34
    .local v0, "len":I
    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    const/16 v1, 0xd

    if-eq v0, v1, :cond_0

    const/16 v1, 0x1d

    if-ne v0, v1, :cond_1

    .line 35
    :cond_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->OK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    goto :goto_0

    .line 36
    :cond_1
    const/16 v1, 0xa

    if-eq v0, v1, :cond_2

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_2

    const/16 v1, 0x3a

    if-ne v0, v1, :cond_4

    .line 44
    :cond_2
    const-string v1, "[a-fA-F0-9]+"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 45
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->WRONG_FORMAT_HEX_REQUIRED:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    goto :goto_0

    .line 48
    :cond_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->OK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    goto :goto_0

    .line 51
    :cond_4
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->INVALID_PASSWORD_LENGTH_WEP:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    goto :goto_0

    .line 61
    .end local v0    # "len":I
    :cond_5
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->OK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    goto :goto_0

    .line 28
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
