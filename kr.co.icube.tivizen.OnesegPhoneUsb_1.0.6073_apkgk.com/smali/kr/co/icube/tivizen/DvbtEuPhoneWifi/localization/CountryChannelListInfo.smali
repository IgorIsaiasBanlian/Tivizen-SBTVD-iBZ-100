.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;
.super Ljava/lang/Object;
.source "CountryChannelListInfo.java"


# static fields
.field public static final UHF:I = 0x2

.field public static final UHF_ETC:I = 0x4

.field public static final VHF:I = 0x1

.field public static final VHF_ETC:I = 0x3

.field public static final isVhfScanSupport:Z = true

.field public static nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 29
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->GERMANY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getScanParam(ZI)Ljava/lang/String;
    .locals 7
    .param p0, "clearstorage"    # Z
    .param p1, "scanType"    # I

    .prologue
    .line 33
    const/4 v1, 0x0

    .line 36
    .local v1, "info":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;
    packed-switch p1, :pswitch_data_0

    .line 51
    :goto_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 53
    .local v0, "args":Ljava/lang/StringBuffer;
    const-string v2, "type=air;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "start="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->startFrequency:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bandwidth="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->bandwidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "count="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->count:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 57
    const-string v2, "timeout=40000;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 59
    if-eqz p0, :cond_0

    .line 60
    const-string v2, "clearstorage=1"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 64
    :goto_1
    const-string v2, "TAG"

    const-string v3, "scan param=%s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 38
    .end local v0    # "args":Ljava/lang/StringBuffer;
    :pswitch_0
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getVhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    .line 39
    goto/16 :goto_0

    .line 41
    :pswitch_1
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUnusualVhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    .line 42
    goto/16 :goto_0

    .line 44
    :pswitch_2
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    .line 45
    goto/16 :goto_0

    .line 47
    :pswitch_3
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUnusualUhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    goto/16 :goto_0

    .line 62
    .restart local v0    # "args":Ljava/lang/StringBuffer;
    :cond_0
    const-string v2, "clearstorage=0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 36
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method public static getScanParamForFile(ZI)Ljava/lang/String;
    .locals 7
    .param p0, "clearstorage"    # Z
    .param p1, "scanType"    # I

    .prologue
    .line 71
    const/4 v1, 0x0

    .line 73
    .local v1, "info":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;
    packed-switch p1, :pswitch_data_0

    .line 88
    :goto_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 90
    .local v0, "args":Ljava/lang/StringBuffer;
    const-string v2, "type=file;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 91
    const-string v2, "file=/sdcard/dvbt; multi=1;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 92
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "start="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->startFrequency:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bandwidth="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->bandwidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 94
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "count="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->count:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 95
    const-string v2, "timeout=40000;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 97
    if-eqz p0, :cond_0

    .line 98
    const-string v2, "clearstorage=1"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 102
    :goto_1
    const-string v2, "TAG"

    const-string v3, "scan param=%s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 75
    .end local v0    # "args":Ljava/lang/StringBuffer;
    :pswitch_0
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getVhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    .line 76
    goto/16 :goto_0

    .line 78
    :pswitch_1
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUnusualVhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    .line 79
    goto/16 :goto_0

    .line 81
    :pswitch_2
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    .line 82
    goto/16 :goto_0

    .line 84
    :pswitch_3
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUnusualUhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v1

    goto/16 :goto_0

    .line 100
    .restart local v0    # "args":Ljava/lang/StringBuffer;
    :cond_0
    const-string v2, "clearstorage=0"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 73
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_3
    .end packed-switch
.end method

.method public static getTotalChannelCount(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)I
    .locals 1
    .param p0, "appDelegate"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .prologue
    .line 124
    const/16 v0, 0x38

    return v0
.end method

.method public static getUhfBandCount()I
    .locals 2

    .prologue
    .line 175
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getUhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v0

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->count:I

    return v0
.end method

.method public static getVhfBandCount()I
    .locals 2

    .prologue
    .line 170
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;-><init>()V

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->getVhfFrequencyInfo(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;

    move-result-object v0

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/FrequencyInfo;->count:I

    return v0
.end method

.method public static isScanningAustralia()Z
    .locals 1

    .prologue
    .line 180
    const/4 v0, 0x0

    return v0
.end method

.method public static setSelectedCountryCode(Ljava/lang/String;)V
    .locals 3
    .param p0, "countryCode"    # Ljava/lang/String;

    .prologue
    .line 185
    const-string v0, "AU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->AUSTRALIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    .line 249
    :goto_0
    return-void

    .line 187
    :cond_0
    const-string v0, "AT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 188
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->AUSTRIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 189
    :cond_1
    const-string v0, "BE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 190
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->BELGIUM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 191
    :cond_2
    const-string v0, "GB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 192
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->GREAT_BRITAIN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 193
    :cond_3
    const-string v0, "BG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 194
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->BULGARIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 195
    :cond_4
    const-string v0, "HR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 196
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->CROATIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 197
    :cond_5
    const-string v0, "CZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 198
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->CZECH:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 199
    :cond_6
    const-string v0, "DK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 200
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->DENMARK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 201
    :cond_7
    const-string v0, "EE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 202
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->ESTONIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 203
    :cond_8
    const-string v0, "FI"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 204
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->FINLAND:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto :goto_0

    .line 205
    :cond_9
    const-string v0, "FR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 206
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->FRANCE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 207
    :cond_a
    const-string v0, "DE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 208
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->GERMANY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 209
    :cond_b
    const-string v0, "GR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 210
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->GREECE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 211
    :cond_c
    const-string v0, "HU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 212
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->HUNGARY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 213
    :cond_d
    const-string v0, "IE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 214
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->IRELAND:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 215
    :cond_e
    const-string v0, "IL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 216
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->ISRAEL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 217
    :cond_f
    const-string v0, "IS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 218
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->ICELAND:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 219
    :cond_10
    const-string v0, "IT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 220
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->ITALY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 221
    :cond_11
    const-string v0, "LT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 222
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->LITHUANIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 223
    :cond_12
    const-string v0, "NL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 224
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->NETHERLANDS:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 225
    :cond_13
    const-string v0, "NZ"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 226
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->NEWZEALAND:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 227
    :cond_14
    const-string v0, "NO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 228
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->NORWAY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 229
    :cond_15
    const-string v0, "PL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 230
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->POLAND:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 231
    :cond_16
    const-string v0, "PT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 232
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->PORTUGAL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 233
    :cond_17
    const-string v0, "RU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 234
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->RUSSIA:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 235
    :cond_18
    const-string v0, "SG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 236
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->SINGAPORE:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 237
    :cond_19
    const-string v0, "ES"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 238
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->SPAIN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 239
    :cond_1a
    const-string v0, "SE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 240
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->SWEDEN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 241
    :cond_1b
    const-string v0, "CH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 242
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->SWITZERLAND:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 243
    :cond_1c
    const-string v0, "TR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 244
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->TURKEY:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 245
    :cond_1d
    const-string v0, "TW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 246
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;->TAIWAN:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->nSelectedCountryCode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/COUNTRY_NO;

    goto/16 :goto_0

    .line 248
    :cond_1e
    const-string v0, "CHL"

    const-string v1, "Selected country is not predefined."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0
.end method
