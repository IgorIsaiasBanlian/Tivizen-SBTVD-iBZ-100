.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;
.super Ljava/lang/Object;
.source "CountryListInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private countryList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private engine:Lcom/valups/brengine/BREngine;

.field private satelliteList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;",
            ">;"
        }
    .end annotation
.end field

.field private transponderList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 26
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/BREngine;[Ljava/lang/String;)V
    .locals 8
    .param p1, "engine"    # Lcom/valups/brengine/BREngine;
    .param p2, "countryArray"    # [Ljava/lang/String;

    .prologue
    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    .line 66
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->satelliteList:Ljava/util/ArrayList;

    .line 67
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->transponderList:Ljava/util/ArrayList;

    .line 70
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->engine:Lcom/valups/brengine/BREngine;

    .line 71
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v3, p2

    if-lt v1, v3, :cond_0

    .line 99
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$1;

    invoke-direct {v4, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;)V

    invoke-static {v3, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 114
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->transponderList:Ljava/util/ArrayList;

    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$2;

    invoke-direct {v4, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;)V

    invoke-static {v3, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 126
    return-void

    .line 72
    :cond_0
    new-instance v2, Ljava/util/Locale;

    const-string v3, ""

    aget-object v4, p2, v1

    invoke-direct {v2, v3, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    .local v2, "l":Ljava/util/Locale;
    invoke-virtual {v2}, Ljava/util/Locale;->getDisplayCountry()Ljava/lang/String;

    move-result-object v0

    .line 74
    .local v0, "countryName":Ljava/lang/String;
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->TAG:Ljava/lang/String;

    const-string v4, "%s\t%s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aget-object v7, p2, v1

    aput-object v7, v5, v6

    const/4 v6, 0x1

    aput-object v0, v5, v6

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;

    aget-object v5, p2, v1

    invoke-direct {v4, p0, v5, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method


# virtual methods
.method public getCountryNameList()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 159
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 161
    .local v1, "listData":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 165
    return-object v1

    .line 161
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;

    .line 162
    .local v0, "country":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;
    iget-object v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;->countryName:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public getCountryNameListDVBC()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 129
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 131
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->transponderList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 135
    return-object v1

    .line 131
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    .line 132
    .local v0, "i":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;
    iget-object v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->name:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public getCountryNameListSatellite()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    .line 139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 141
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->satelliteList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 145
    return-object v1

    .line 141
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;

    .line 142
    .local v0, "i":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;
    iget-object v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;->name:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public getSatelliteInfo(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 203
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->satelliteList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;

    return-object v0
.end method

.method public getSelectedCountryCode(I)Ljava/lang/String;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 192
    if-ltz p1, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    .line 193
    :cond_0
    const/4 v0, 0x0

    .line 195
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;->countryCode:Ljava/lang/String;

    goto :goto_0
.end method

.method public getSelectedCountryIndex(Ljava/lang/String;)I
    .locals 4
    .param p1, "locale"    # Ljava/lang/String;

    .prologue
    .line 174
    const/4 v1, 0x0

    .line 175
    .local v1, "nIndex":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->countryList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 181
    const/4 v1, -0x1

    .end local v1    # "nIndex":I
    :cond_0
    return v1

    .line 175
    .restart local v1    # "nIndex":I
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;

    .line 176
    .local v0, "country":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;
    iget-object v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;->countryCode:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 178
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public getSelectedSatelliteIndex(I)I
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 199
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->satelliteList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;->index:I

    return v0
.end method

.method public getSelectedTransponderIndex(I)I
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 219
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->transponderList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->index:I

    return v0
.end method

.method public getSelectedTransponderViewIndex(I)I
    .locals 4
    .param p1, "transponderEngineIndex"    # I

    .prologue
    .line 208
    const/4 v0, 0x0

    .line 209
    .local v0, "nIndex":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->transponderList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 215
    const/4 v0, -0x1

    .end local v0    # "nIndex":I
    :cond_0
    return v0

    .line 209
    .restart local v0    # "nIndex":I
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    .line 210
    .local v1, "transponderInfo":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;
    iget v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->index:I

    if-eq p1, v3, :cond_0

    .line 212
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public getTransponderInfo(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 223
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;->transponderList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    return-object v0
.end method
