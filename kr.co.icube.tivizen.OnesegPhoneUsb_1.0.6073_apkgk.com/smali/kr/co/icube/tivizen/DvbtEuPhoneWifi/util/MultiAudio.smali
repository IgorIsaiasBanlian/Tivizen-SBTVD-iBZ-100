.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;
.super Ljava/lang/Object;
.source "MultiAudio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
    }
.end annotation


# static fields
.field public static final PREF_KEY_AUDIO_LANG:Ljava/lang/String; = "pref_key_audio_lang"

.field public static final PREF_NAME:Ljava/lang/String; = "pref_multi_audio_mode"

.field public static SYN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 16
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    .line 20
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "alb"

    const-string v2, "sqi"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "arm"

    const-string v2, "hye"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "baq"

    const-string v2, "eus"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "tib"

    const-string v2, "bod"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "bur"

    const-string v2, "mya"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "cze"

    const-string v2, "ces"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "chi"

    const-string v2, "zho"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "wel"

    const-string v2, "cym"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "ger"

    const-string v2, "deu"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "dut"

    const-string v2, "nld"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "gre"

    const-string v2, "ell"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "per"

    const-string v2, "fas"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "fre"

    const-string v2, "fra"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "geo"

    const-string v2, "kat"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "ice"

    const-string v2, "isl"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "mac"

    const-string v2, "mkd"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "mao"

    const-string v2, "mri"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "may"

    const-string v2, "msa"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "rum"

    const-string v2, "ron"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    const-string v1, "slo"

    const-string v2, "slk"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAudioEnc(I)Ljava/lang/String;
    .locals 3
    .param p0, "fullLangCode"    # I

    .prologue
    .line 87
    const/4 v1, 0x3

    new-array v0, v1, [B

    .line 89
    .local v0, "x":[B
    const/4 v1, 0x0

    and-int/lit16 v2, p0, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 90
    const/4 v1, 0x1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 91
    const/4 v1, 0x2

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 93
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([B)V

    return-object v1
.end method

.method public static getAudioType(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;
    .locals 2
    .param p0, "fullLangCode"    # I

    .prologue
    .line 81
    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v0, v1

    .line 82
    .local v0, "x":B
    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;->getType(B)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio$MULTI_AUDIO_TYPE;

    move-result-object v1

    return-object v1
.end method

.method public static getEncodeDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "ios3code"    # Ljava/lang/String;

    .prologue
    .line 110
    const-string v1, "qaa"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    const-string v1, "qaa"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 119
    :goto_0
    return-object v1

    .line 114
    :cond_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->SYN:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 115
    .local v0, "s":Ljava/lang/String;
    if-eqz v0, :cond_1

    .line 116
    move-object p1, v0

    .line 119
    :cond_1
    new-instance v1, Ljava/util/Locale;

    invoke-direct {v1, p1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/Locale;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public static loadLangCode(Landroid/content/Context;)I
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 105
    const-string v0, "pref_multi_audio_mode"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pref_key_audio_lang"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static saveLangCode(Landroid/content/Context;I)V
    .locals 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "code"    # I

    .prologue
    .line 97
    const-string v1, "pref_multi_audio_mode"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 99
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "pref_key_audio_lang"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 101
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 102
    return-void
.end method
