.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;
.super Ljava/lang/Object;
.source "TvnbPreference.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TvnbPreference"


# instance fields
.field private bAutoRotate:Z

.field private bBackgroundPlayMode:Z

.field private bBluetoothMsgShow:Z

.field private bHasEverPaired:Z

.field private bHdChannelMsgShow:Z

.field private channelMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

.field public channelModeType:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

.field private currentChIndex:I

.field private currentFlIndex:I

.field private devicePassword:Ljava/lang/String;

.field private deviceSSID:Ljava/lang/String;

.field private enableCaption:Z

.field protected mContext:Landroid/content/Context;

.field private nSelectedCountry:I

.field private selectedCountryCode:Ljava/lang/String;

.field private selectedPlayType:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v0, 0x1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBluetoothMsgShow:Z

    .line 46
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHdChannelMsgShow:Z

    .line 47
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bAutoRotate:Z

    .line 48
    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBackgroundPlayMode:Z

    .line 62
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->channelModeType:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    .line 66
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    .line 67
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->init()V

    .line 68
    return-void
.end method


# virtual methods
.method public getChannelMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->channelMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    return-object v0
.end method

.method public getCodeFromPrevVersion()Ljava/lang/String;
    .locals 5

    .prologue
    const/4 v3, 0x0

    .line 319
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getSelectedCountry()I

    move-result v2

    .line 320
    .local v2, "nCountry":I
    if-gez v2, :cond_1

    .line 330
    :cond_0
    :goto_0
    return-object v3

    .line 324
    :cond_1
    :try_start_0
    const-string v4, "old_country_name_code"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 325
    .local v0, "countryArray":[Ljava/lang/String;
    array-length v4, v0

    if-ge v2, v4, :cond_0

    .line 326
    aget-object v3, v0, v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 329
    .end local v0    # "countryArray":[Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 330
    .local v1, "e":Ljava/lang/Exception;
    goto :goto_0
.end method

.method public getCurrentChIndex()I
    .locals 1

    .prologue
    .line 146
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->currentChIndex:I

    return v0
.end method

.method public getCurrentFlIndex()I
    .locals 1

    .prologue
    .line 161
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->currentFlIndex:I

    return v0
.end method

.method public getDevicePassword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->devicePassword:Ljava/lang/String;

    return-object v0
.end method

.method public getLastDeviceSSID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 105
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->deviceSSID:Ljava/lang/String;

    return-object v0
.end method

.method public getSelectedCountry()I
    .locals 1

    .prologue
    .line 338
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->nSelectedCountry:I

    return v0
.end method

.method public getSelectedCountryCode()Ljava/lang/String;
    .locals 1

    .prologue
    .line 310
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedCountryCode:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 311
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getCodeFromPrevVersion()Ljava/lang/String;

    move-result-object v0

    .line 312
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedCountryCode:Ljava/lang/String;

    goto :goto_0
.end method

.method public getSelectedPlayType()I
    .locals 1

    .prologue
    .line 187
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedPlayType:I

    return v0
.end method

.method public hasEverPaired()Z
    .locals 1

    .prologue
    .line 231
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHasEverPaired:Z

    return v0
.end method

.method public init()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v5, -0x1

    const/4 v4, 0x1

    .line 71
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 74
    .local v0, "pref":Landroid/content/SharedPreferences;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v2

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9961:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-eq v2, v3, :cond_0

    .line 75
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitType()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    move-result-object v2

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_WIFI_PORT9981:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    if-ne v2, v3, :cond_1

    .line 76
    :cond_0
    const-string v2, "TVNB_DEVICE_SSID"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->deviceSSID:Ljava/lang/String;

    .line 77
    const-string v2, "TVNB_DEVICE_PASSWORD"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->devicePassword:Ljava/lang/String;

    .line 81
    :cond_1
    const-string v2, "TVNB_CHANNEL_MODE_KEY"

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->ordinal()I

    move-result v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 82
    .local v1, "res":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->channelModeType:[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    aget-object v2, v2, v1

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->channelMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    .line 85
    const-string v2, "TVNB_CURRENT_CHANNEL_INDEX_KEY"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->currentChIndex:I

    .line 86
    const-string v2, "TVNB_CURRENT_FILE_INDEX"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->currentFlIndex:I

    .line 88
    const-string v2, "SELECTED_PLAY_CHANNEL"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedPlayType:I

    .line 90
    const-string v2, "BLUETOOTH_MSG"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBluetoothMsgShow:Z

    .line 91
    const-string v2, "EVER_SSID_PAIRED"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHasEverPaired:Z

    .line 92
    const-string v2, "HDCHANNEL_MSG"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHdChannelMsgShow:Z

    .line 93
    const-string v2, "AUTO_ROTATE_SCREEN"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bAutoRotate:Z

    .line 94
    const-string v2, "BACKGROUND_PLAY_MODE"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBackgroundPlayMode:Z

    .line 96
    const-string v2, "SELECTED_COUNTRY"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->nSelectedCountry:I

    .line 97
    const-string v2, "SELECTED_COUNTRY_CODE"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedCountryCode:Ljava/lang/String;

    .line 100
    const-string v2, "TVNB_ENABLE_CAPTION_KEY"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->enableCaption:Z

    .line 101
    const-string v2, "TvnbPreference"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\t pref: enable caption="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->enableCaption:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 102
    return-void
.end method

.method public isAutoRotate()Z
    .locals 1

    .prologue
    .line 269
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bAutoRotate:Z

    return v0
.end method

.method public isBackgroundPlayMode()Z
    .locals 1

    .prologue
    .line 284
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBackgroundPlayMode:Z

    return v0
.end method

.method public isBluetoothMsgShow()Z
    .locals 1

    .prologue
    .line 200
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBluetoothMsgShow:Z

    return v0
.end method

.method public isCaptionEnabled()Z
    .locals 1

    .prologue
    .line 205
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->enableCaption:Z

    return v0
.end method

.method public isHdChannelMsgShow()Z
    .locals 1

    .prologue
    .line 250
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHdChannelMsgShow:Z

    return v0
.end method

.method public setAutoRotate(Z)V
    .locals 4
    .param p1, "isAutoRotate"    # Z

    .prologue
    .line 257
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bAutoRotate:Z

    .line 259
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 260
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 261
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "AUTO_ROTATE_SCREEN"

    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bAutoRotate:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 262
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 263
    return-void
.end method

.method public setBackgroundPlayMode(Z)V
    .locals 4
    .param p1, "isBackgroundPlayMode"    # Z

    .prologue
    .line 274
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBackgroundPlayMode:Z

    .line 276
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 277
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 278
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "BACKGROUND_PLAY_MODE"

    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBackgroundPlayMode:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 279
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 280
    return-void
.end method

.method public setBluetoothMsgShow(Z)V
    .locals 3
    .param p1, "isBluetoothMsgShow"    # Z

    .prologue
    .line 191
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bBluetoothMsgShow:Z

    .line 193
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 194
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 195
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "BLUETOOTH_MSG"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 196
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 197
    return-void
.end method

.method public setChannelMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;)V
    .locals 4
    .param p1, "channelMode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    .prologue
    .line 136
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->channelMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    .line 138
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 139
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 140
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "TVNB_CHANNEL_MODE_KEY"

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->ordinal()I

    move-result v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 141
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 142
    return-void
.end method

.method public setCurrentChIndex(I)V
    .locals 3
    .param p1, "currentChIndex"    # I

    .prologue
    .line 151
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->currentChIndex:I

    .line 153
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 154
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 155
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "TVNB_CURRENT_CHANNEL_INDEX_KEY"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 156
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 157
    return-void
.end method

.method public setCurrentFlIndex(I)V
    .locals 3
    .param p1, "currentFlIndex"    # I

    .prologue
    .line 166
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->currentFlIndex:I

    .line 168
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 169
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 170
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "TVNB_CURRENT_FILE_INDEX"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 171
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 172
    return-void
.end method

.method public setDevicePassword(Ljava/lang/String;)V
    .locals 3
    .param p1, "devicePassword"    # Ljava/lang/String;

    .prologue
    .line 122
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->devicePassword:Ljava/lang/String;

    .line 124
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 125
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 126
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "TVNB_DEVICE_PASSWORD"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 127
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 128
    return-void
.end method

.method public setEnableCaption(Z)V
    .locals 3
    .param p1, "enableCaption"    # Z

    .prologue
    .line 210
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->enableCaption:Z

    .line 212
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 213
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 214
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "TVNB_ENABLE_CAPTION_KEY"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 215
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 216
    return-void
.end method

.method public setHasEverPaired(Z)V
    .locals 4
    .param p1, "bPaired"    # Z

    .prologue
    .line 222
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHasEverPaired:Z

    .line 224
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 225
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 226
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "EVER_SSID_PAIRED"

    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHasEverPaired:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 227
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 228
    return-void
.end method

.method public setHdChannelMsgShow(Z)V
    .locals 3
    .param p1, "isHdChannelMsgShow"    # Z

    .prologue
    .line 238
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->bHdChannelMsgShow:Z

    .line 240
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 241
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 242
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "HDCHANNEL_MSG"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 243
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 244
    return-void
.end method

.method public setLastDeviceSSID(Ljava/lang/String;)V
    .locals 3
    .param p1, "deviceSSID"    # Ljava/lang/String;

    .prologue
    .line 109
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->deviceSSID:Ljava/lang/String;

    .line 111
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 112
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 113
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "TVNB_DEVICE_SSID"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 114
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 115
    return-void
.end method

.method public setSelectedCountryCode(Ljava/lang/String;)V
    .locals 4
    .param p1, "countryCode"    # Ljava/lang/String;

    .prologue
    .line 291
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedCountryCode:Ljava/lang/String;

    .line 293
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 294
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 296
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 297
    const-string v2, "SELECTED_COUNTRY_CODE"

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedCountryCode:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 298
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 304
    :goto_0
    return-void

    .line 300
    :cond_0
    const-string v2, "SELECTED_COUNTRY_CODE"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0
.end method

.method public setSelectedPlayType(I)V
    .locals 3
    .param p1, "selectedPlayType"    # I

    .prologue
    .line 175
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedPlayType:I

    if-ne v2, p1, :cond_0

    .line 184
    :goto_0
    return-void

    .line 178
    :cond_0
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->selectedPlayType:I

    .line 180
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 181
    .local v1, "pref":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 182
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v2, "SELECTED_PLAY_CHANNEL"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 183
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0
.end method
