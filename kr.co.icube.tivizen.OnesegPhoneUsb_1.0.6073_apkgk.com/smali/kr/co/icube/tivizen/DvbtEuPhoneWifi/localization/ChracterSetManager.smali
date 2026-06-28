.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
.super Ljava/lang/Object;
.source "ChracterSetManager.java"


# static fields
.field private static final CS_ISO_6937:Ljava/lang/String; = "ISO-6937"

.field private static final CS_ISO_8859_1:Ljava/lang/String; = "ISO-8859-1"

.field private static final CS_ISO_8859_11:Ljava/lang/String; = "ISO-8859-11"

.field private static final CS_ISO_8859_2:Ljava/lang/String; = "ISO-8859-2"

.field private static final CS_ISO_8859_3:Ljava/lang/String; = "ISO-8859-3"

.field private static final CS_ISO_8859_4:Ljava/lang/String; = "ISO-8859-4"

.field private static final CS_ISO_8859_5:Ljava/lang/String; = "ISO-8859-5"

.field private static final CS_ISO_8859_6:Ljava/lang/String; = "ISO-8859-6"

.field private static final CS_ISO_8859_7:Ljava/lang/String; = "ISO-8859-7"

.field private static final CS_ISO_8859_8:Ljava/lang/String; = "ISO-8859-8"

.field private static final CS_ISO_8859_9:Ljava/lang/String; = "ISO-8859-9"

.field private static final CS_TAMIL:Ljava/lang/String; = "x-iscii-ta"

.field private static final CS_UTF16:Ljava/lang/String; = "UTF-16"

.field private static final CS_UTF16_TAIWAN:Ljava/lang/String; = "UTF-16-Taiwan"

.field private static final TAG:Ljava/lang/String;

.field private static context:Landroid/content/Context;

.field private static localeManager:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 24
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    .line 43
    const/4 v0, 0x0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->localeManager:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;

    .prologue
    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    sput-object p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->context:Landroid/content/Context;

    .line 47
    return-void
.end method

.method private static getCharacterSetByLocale(Ljava/util/Locale;)Ljava/lang/String;
    .locals 1
    .param p0, "locale"    # Ljava/util/Locale;

    .prologue
    .line 66
    if-nez p0, :cond_0

    .line 67
    const-string v0, ""

    .line 70
    :goto_0
    return-object v0

    :cond_0
    const-string v0, "ISO-8859-1"

    goto :goto_0
.end method

.method public static getCharacterSetManager(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
    .locals 1
    .param p0, "ctx"    # Landroid/content/Context;

    .prologue
    .line 50
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->localeManager:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    if-eqz v0, :cond_0

    .line 51
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->localeManager:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    .line 53
    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;-><init>(Landroid/content/Context;)V

    goto :goto_0
.end method

.method private static getDeviceLocale()Ljava/util/Locale;
    .locals 2

    .prologue
    .line 57
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->context:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 58
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget-object v0, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 61
    .local v0, "locale":Ljava/util/Locale;
    :goto_0
    return-object v0

    .end local v0    # "locale":Ljava/util/Locale;
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getFormerCharacterSet()Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 82
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "CharacterSet"

    invoke-virtual {v1, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 84
    .local v0, "pref":Landroid/content/SharedPreferences;
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CharacterSet : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "CharacterSet"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 85
    const-string v1, "CharacterSet"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public getCharacterSetByCountry(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "countryCode"    # Ljava/lang/String;

    .prologue
    .line 136
    const-string v0, "TW"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 137
    const-string v0, "UTF-16-Taiwan"

    .line 195
    :goto_0
    return-object v0

    .line 138
    :cond_0
    const-string v0, "SG"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 139
    const-string v0, "UTF-16"

    goto :goto_0

    .line 140
    :cond_1
    const-string v0, "LK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 141
    const-string v0, "x-iscii-ta"

    goto :goto_0

    .line 142
    :cond_2
    const-string v0, "BA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 143
    const-string v0, "HR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 144
    const-string v0, "HU"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 145
    const-string v0, "RO"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 146
    const-string v0, "PL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 147
    const-string v0, "SI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 148
    :cond_3
    const-string v0, "ISO-8859-2"

    goto :goto_0

    .line 149
    :cond_4
    const-string v0, "MT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 150
    const-string v0, "ISO-8859-3"

    goto :goto_0

    .line 151
    :cond_5
    const-string v0, "EE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 152
    const-string v0, "GL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 153
    const-string v0, "LT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 154
    const-string v0, "LV"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 155
    :cond_6
    const-string v0, "ISO-8859-4"

    goto :goto_0

    .line 156
    :cond_7
    const-string v0, "BG"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 157
    const-string v0, "BY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 158
    const-string v0, "ME"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 159
    const-string v0, "MK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 160
    const-string v0, "RS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 161
    const-string v0, "RU"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 162
    const-string v0, "UA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 163
    const-string v0, "UZ"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 164
    :cond_8
    const-string v0, "ISO-8859-5"

    goto/16 :goto_0

    .line 165
    :cond_9
    const-string v0, "AE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 166
    const-string v0, "BH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 167
    const-string v0, "IN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 168
    const-string v0, "IR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 169
    const-string v0, "IQ"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 170
    const-string v0, "JO"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 171
    const-string v0, "KW"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 172
    const-string v0, "LB"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 173
    const-string v0, "MA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 174
    const-string v0, "OM"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 175
    const-string v0, "QA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 176
    const-string v0, "SA"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 177
    const-string v0, "SY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 178
    const-string v0, "TN"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 179
    const-string v0, "YE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 180
    :cond_a
    const-string v0, "ISO-8859-6"

    goto/16 :goto_0

    .line 181
    :cond_b
    const-string v0, "GR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 182
    const-string v0, "CY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 183
    :cond_c
    const-string v0, "ISO-8859-7"

    goto/16 :goto_0

    .line 184
    :cond_d
    const-string v0, "IL"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 185
    const-string v0, "PS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 186
    :cond_e
    const-string v0, "ISO-8859-8"

    goto/16 :goto_0

    .line 187
    :cond_f
    const-string v0, "TR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 188
    const-string v0, "ISO-8859-9"

    goto/16 :goto_0

    .line 189
    :cond_10
    const-string v0, "TH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 190
    const-string v0, "ISO-8859-11"

    goto/16 :goto_0

    .line 191
    :cond_11
    const-string v0, "CZ"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 192
    const-string v0, "SK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 193
    :cond_12
    const-string v0, "ISO-6937"

    goto/16 :goto_0

    .line 195
    :cond_13
    const-string v0, "ISO-8859-1"

    goto/16 :goto_0
.end method

.method public getCharacterSetByDefault()Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 107
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getFormerCharacterSet()Ljava/lang/String;

    move-result-object v0

    .line 108
    .local v0, "lastCharacterSetSetting":Ljava/lang/String;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    const-string v3, "################## getFormerCharacterSet: %s"

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 110
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 111
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    const-string v3, "################ getFormerCharacterSet2: %s"

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, v0

    .line 116
    .end local v0    # "lastCharacterSetSetting":Ljava/lang/String;
    .local v1, "lastCharacterSetSetting":Ljava/lang/String;
    :goto_0
    return-object v1

    .line 114
    .end local v1    # "lastCharacterSetSetting":Ljava/lang/String;
    .restart local v0    # "lastCharacterSetSetting":Ljava/lang/String;
    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getDeviceLocale()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetByLocale(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 115
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    const-string v3, "############### getCharacterSetByLocale: %s"

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, v0

    .line 116
    .end local v0    # "lastCharacterSetSetting":Ljava/lang/String;
    .restart local v1    # "lastCharacterSetSetting":Ljava/lang/String;
    goto :goto_0
.end method

.method public saveCharacterSetToPref(Ljava/lang/String;)V
    .locals 6
    .param p1, "characterSet"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 91
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "CharacterSet"

    invoke-virtual {v2, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 92
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 93
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "CharacterSet"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 94
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 96
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "################### SAVE CharacterSet : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 97
    return-void
.end method

.method public setCharacterSet(Ljava/lang/String;)V
    .locals 0
    .param p1, "cs"    # Ljava/lang/String;

    .prologue
    .line 102
    invoke-static {p1}, Lcom/valups/util/StringConvert;->setCharacterSet(Ljava/lang/String;)V

    .line 103
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->saveCharacterSetToPref(Ljava/lang/String;)V

    .line 104
    return-void
.end method

.method public setCharacterSetByCountry(Ljava/lang/String;)V
    .locals 5
    .param p1, "countryCode"    # Ljava/lang/String;

    .prologue
    .line 200
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetByCountry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 202
    .local v0, "cs":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 209
    :goto_0
    return-void

    .line 205
    :cond_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->TAG:Ljava/lang/String;

    const-string v2, "################# setCharacterSetByCountry: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 207
    invoke-static {v0}, Lcom/valups/util/StringConvert;->setCharacterSet(Ljava/lang/String;)V

    .line 208
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->saveCharacterSetToPref(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setCharacterSetByDefault()V
    .locals 2

    .prologue
    .line 121
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetByDefault()Ljava/lang/String;

    move-result-object v0

    .line 123
    .local v0, "cs":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 130
    :goto_0
    return-void

    .line 128
    :cond_0
    invoke-static {v0}, Lcom/valups/util/StringConvert;->setCharacterSet(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->saveCharacterSetToPref(Ljava/lang/String;)V

    goto :goto_0
.end method
