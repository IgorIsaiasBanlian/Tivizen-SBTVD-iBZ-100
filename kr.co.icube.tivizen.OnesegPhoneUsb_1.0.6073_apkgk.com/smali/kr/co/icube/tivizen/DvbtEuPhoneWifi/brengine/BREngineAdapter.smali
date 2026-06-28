.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;
.super Ljava/lang/Object;
.source "BREngineAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;
    }
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$brengine$BREngineAdapter$UNIT_TYPE:[I

.field private static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$constants$ReceiverType:[I

.field public static isFoundOthers:Z

.field public static scanResultList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field public static selectedSSID:Ljava/lang/String;

.field public static skipFirmwareCheck:Z

.field public static unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

.field public static wifiConnectionTimeoutMilli:I


# direct methods
.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$brengine$BREngineAdapter$UNIT_TYPE()[I
    .locals 3

    .prologue
    .line 28
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$brengine$BREngineAdapter$UNIT_TYPE:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_USB_GLAD_GM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9981:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$brengine$BREngineAdapter$UNIT_TYPE:[I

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

.method static synthetic $SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$constants$ReceiverType()[I
    .locals 3

    .prologue
    .line 28
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$constants$ReceiverType:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->MERON:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_3

    :goto_1
    :try_start_1
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->NORMAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_2

    :goto_2
    :try_start_2
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->SATIP_DVBS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_1

    :goto_3
    :try_start_3
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->SATIP_DVBT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_0

    :goto_4
    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$constants$ReceiverType:[I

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
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 30
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 31
    sput-boolean v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->skipFirmwareCheck:Z

    .line 37
    const/16 v0, 0x7530

    sput v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->wifiConnectionTimeoutMilli:I

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->scanResultList:Ljava/util/List;

    .line 42
    sput-boolean v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFoundOthers:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getChannelListStandard()I
    .locals 1

    .prologue
    .line 104
    const/4 v0, 0x2

    return v0
.end method

.method public static final getDebugFilePath()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 121
    const-string v0, ""

    .line 124
    .local v0, "res":Ljava/lang/String;
    const-string v0, "file=/sdcard/oneseg_brz; multi=1; "

    .line 138
    return-object v0
.end method

.method public static final getEngineConnectString(I)Ljava/lang/String;
    .locals 1
    .param p0, "microcode_resid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 195
    const/4 v0, 0x0

    invoke-static {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getEngineConnectString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final getEngineConnectString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;I)Ljava/lang/String;
    .locals 5
    .param p0, "device"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;
    .param p1, "microcode_resid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 199
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$brengine$BREngineAdapter$UNIT_TYPE()[I

    move-result-object v0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 252
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Unknwon Unit Type"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    :pswitch_0
    const-string v0, ""

    .line 242
    :goto_0
    return-object v0

    .line 210
    :pswitch_1
    if-eqz p0, :cond_0

    .line 211
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->type:I

    packed-switch v0, :pswitch_data_1

    .line 230
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "standard=oneseg-brazil; deviceUrl=http://192.168.16.30:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getEnginePortString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/tvnb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 215
    :pswitch_2
    const-string v0, "standard=oneseg-brazil; deviceUrl=http://%s:%d/tvnb;"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->ipAddr:Ljava/lang/String;

    aput-object v2, v1, v3

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->portNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 223
    :pswitch_3
    const-string v0, "standard=dvb-t; serverIp=%s;"

    new-array v1, v4, [Ljava/lang/Object;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->ipAddr:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 239
    :pswitch_4
    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "standard=oneseg-brazil; microcodeResId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 242
    :cond_1
    const-string v0, "standard=oneseg-brazil; "

    goto :goto_0

    .line 199
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_4
        :pswitch_0
    .end packed-switch

    .line 211
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_2
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method public static final getEnginePortString()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 282
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$brengine$BREngineAdapter$UNIT_TYPE()[I

    move-result-object v0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 295
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Unknwon Unit Type"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 285
    :pswitch_0
    const-string v0, "8081"

    .line 292
    :goto_0
    return-object v0

    :pswitch_1
    const-string v0, "9981"

    goto :goto_0

    .line 282
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static final getEngineScanString(ZI)Ljava/lang/String;
    .locals 2
    .param p0, "clearStorage"    # Z
    .param p1, "scanType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 323
    const-string v0, ""

    .line 324
    .local v0, "res":Ljava/lang/String;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFilePlay()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 333
    invoke-static {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->getScanParamForFile(ZI)Ljava/lang/String;

    move-result-object v0

    .line 338
    :goto_0
    return-object v0

    .line 336
    :cond_0
    invoke-static {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->getScanParam(ZI)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static final getEngineScanStringDVBC(IZ)Ljava/lang/String;
    .locals 6
    .param p0, "transponderIndex"    # I
    .param p1, "clearStorage"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 300
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 301
    .local v0, "sb":Ljava/lang/StringBuffer;
    const-string v1, "standard=dvb-t;"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 302
    const-string v1, "type=cable;"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 303
    const-string v1, "transponderIndex=%d;"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 304
    const-string v1, "timeout=60000;"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 305
    const-string v4, "clearstorage=%d"

    new-array v5, v2, [Ljava/lang/Object;

    if-eqz p1, :cond_0

    move v1, v2

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, v3

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 307
    const-string v1, "TAG"

    const-string v4, "dvb-c scan param=%s"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v3

    invoke-static {v1, v4, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 308
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_0
    move v1, v3

    .line 305
    goto :goto_0
.end method

.method public static final getEngineScanStringForBrazil(Z)Ljava/lang/String;
    .locals 3
    .param p0, "clearStorage"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 342
    const-string v0, ""

    .line 343
    .local v0, "res":Ljava/lang/String;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-eq v1, v2, :cond_0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_USB_GLAD_GM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-ne v1, v2, :cond_2

    .line 344
    :cond_0
    if-eqz p0, :cond_1

    .line 345
    const-string v0, "type=air; multi=1; start=473143000; bandwidth=6000000; count=56; skip-pat-check=1; register-no-si-channel=1; defaultname=Unknown; timeout=15000; clearstorage=1"

    .line 358
    :goto_0
    return-object v0

    .line 347
    :cond_1
    const-string v0, "type=air; multi=1; start=473143000; bandwidth=6000000; count=56; skip-pat-check=1; register-no-si-channel=1; defaultname=Unknown; timeout=15000; clearstorage=0"

    .line 348
    goto :goto_0

    :cond_2
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-ne v1, v2, :cond_4

    .line 349
    if-eqz p0, :cond_3

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "type=file; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getDebugFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 351
    const-string v2, " multi=1; start=473143000; bandwidth=6000000; count=56; skip-pat-check=1; register-no-si-channel=1; defaultname=Unknown; timeout=15000; clearstorage=1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 350
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 351
    goto :goto_0

    .line 353
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "type=file; "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getDebugFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 354
    const-string v2, " multi=1; start=473143000; bandwidth=6000000; count=56; skip-pat-check=1; register-no-si-channel=1; defaultname=Unknown; timeout=15000; clearstorage=0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 353
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 355
    goto :goto_0

    .line 356
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Unknwon Unit Type"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static final getEngineScanStringSatellite(IZ)Ljava/lang/String;
    .locals 6
    .param p0, "satIndex"    # I
    .param p1, "clearStorage"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 312
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 313
    .local v0, "sb":Ljava/lang/StringBuffer;
    const-string v3, "standard=dvb-t;"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 314
    const-string v3, "type=satellite;"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 315
    const-string v3, "satIndex=%d;"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 316
    const-string v3, "timeout=40000;"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 317
    const-string v3, "clearstorage=%d"

    new-array v4, v1, [Ljava/lang/Object;

    if-eqz p1, :cond_0

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v2

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 319
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_0
    move v1, v2

    .line 317
    goto :goto_0
.end method

.method public static final getEngineStandard()Lcom/valups/brengine/BREngine$JCFG_STANDARD;
    .locals 1

    .prologue
    .line 95
    sget-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Brazil:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    return-object v0
.end method

.method public static final getStorageFilename()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 113
    const-string v0, "chinfo_OneSegBrz.dat"

    return-object v0
.end method

.method public static final getUnitMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;
    .locals 1

    .prologue
    .line 71
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;->ONESEG_BRZ:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;

    return-object v0
.end method

.method public static final getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;
    .locals 1

    .prologue
    .line 58
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    return-object v0
.end method

.method public static final getUsbEngineInitString()Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v5, 0x1

    .line 257
    const-string v0, ""

    .line 259
    .local v0, "res":Ljava/lang/String;
    const-string v2, "storage=%s; standard=%s; receiver=%s; demuxer=%s; decoder=%s; captiondecoder=%s; supportrecording=%d; "

    const/4 v1, 0x7

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v4, "file"

    aput-object v4, v3, v1

    .line 260
    const-string v1, "oneseg-brazil"

    aput-object v1, v3, v5

    const/4 v4, 0x2

    .line 261
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFilePlay()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "file"

    :goto_0
    aput-object v1, v3, v4

    const/4 v1, 0x3

    .line 262
    const-string v4, "tpplayer-oneseg-android"

    aput-object v4, v3, v1

    const/4 v1, 0x4

    const-string v4, "tpplayer-oneseg-android"

    aput-object v4, v3, v1

    const/4 v1, 0x5

    const-string v4, "oneseg-common-android"

    aput-object v4, v3, v1

    const/4 v1, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 259
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 278
    return-object v0

    .line 261
    :cond_0
    const-string v1, "android-usb-siano"

    goto :goto_0
.end method

.method public static final getWifiEngineInitString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;)Ljava/lang/String;
    .locals 10
    .param p0, "type"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 142
    const-string v0, ""

    .line 144
    .local v0, "res":Ljava/lang/String;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->$SWITCH_TABLE$kr$co$icube$tivizen$DvbtEuPhoneWifi$constants$ReceiverType()[I

    move-result-object v1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/ReceiverType;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 166
    const-string v2, "storage=%s; standard=%s; receiver=%s; demuxer=%s; decoder=%s; captiondecoder=%s; supportrecording=%d; "

    const/4 v1, 0x7

    new-array v3, v1, [Ljava/lang/Object;

    const-string v1, "file"

    aput-object v1, v3, v6

    .line 167
    const-string v1, "oneseg-brazil"

    aput-object v1, v3, v5

    .line 168
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-ne v1, v4, :cond_2

    const-string v1, "tivizen"

    :goto_0
    aput-object v1, v3, v7

    .line 169
    const-string v1, "tpplayer-oneseg-android"

    aput-object v1, v3, v8

    const-string v1, "tpplayer-oneseg-android"

    aput-object v1, v3, v9

    const/4 v1, 0x5

    const-string v4, "oneseg-common-android"

    aput-object v4, v3, v1

    const/4 v1, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 166
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 189
    :goto_1
    const-string v1, "PrepareActivity"

    const-string v2, "Engine init string: %s"

    new-array v3, v5, [Ljava/lang/Object;

    aput-object v0, v3, v6

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 191
    return-object v0

    .line 147
    :pswitch_0
    const-string v2, "storage=%s; standard=%s; receiver=%s; demuxer=%s; decoder=%s; supportrecording=%d; "

    const/4 v1, 0x6

    new-array v3, v1, [Ljava/lang/Object;

    const-string v1, "file"

    aput-object v1, v3, v6

    .line 148
    const-string v1, "dvb-t"

    aput-object v1, v3, v5

    .line 149
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFilePlay()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "file"

    :goto_2
    aput-object v1, v3, v7

    .line 150
    const-string v1, "dvb-t"

    aput-object v1, v3, v8

    const-string v1, "mgffmpeg-android"

    aput-object v1, v3, v9

    const/4 v1, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 147
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 152
    goto :goto_1

    .line 149
    :cond_0
    const-string v1, "siano-udp"

    goto :goto_2

    .line 156
    :pswitch_1
    const-string v2, "storage=%s; standard=%s; receiver=%s; demuxer=%s; decoder=%s; supportrecording=%d; "

    const/4 v1, 0x6

    new-array v3, v1, [Ljava/lang/Object;

    const-string v1, "file"

    aput-object v1, v3, v6

    .line 157
    const-string v1, "dvb-t"

    aput-object v1, v3, v5

    .line 158
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->isFilePlay()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "file"

    :goto_3
    aput-object v1, v3, v7

    .line 159
    const-string v1, "dvb-t"

    aput-object v1, v3, v8

    const-string v1, "mgffmpeg-android"

    aput-object v1, v3, v9

    const/4 v1, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    .line 156
    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 161
    goto :goto_1

    .line 158
    :cond_1
    const-string v1, "sat-ip"

    goto :goto_3

    .line 168
    :cond_2
    const-string v1, "file"

    goto/16 :goto_0

    .line 144
    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public static final isFilePlay()Z
    .locals 2

    .prologue
    .line 79
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-ne v0, v1, :cond_0

    .line 80
    const/4 v0, 0x1

    .line 83
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static final setUnitType(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;)V
    .locals 2
    .param p0, "type"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .prologue
    .line 62
    sput-object p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 65
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9981:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-ne v0, v1, :cond_0

    .line 66
    const/4 v0, 0x1

    sput-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->skipFirmwareCheck:Z

    .line 67
    :cond_0
    return-void
.end method

.method public static final switchToFileMode()V
    .locals 3

    .prologue
    .line 88
    const-string v0, "BREngineAdapter"

    const-string v1, "Switch to file mode..."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_FILE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->unitType:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    .line 90
    const/4 v0, 0x1

    sput-boolean v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->skipFirmwareCheck:Z

    .line 91
    return-void
.end method
