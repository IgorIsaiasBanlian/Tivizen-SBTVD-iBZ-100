.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$2;
.super Ljava/lang/Object;
.source "CountryListInfo.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;-><init>(Lcom/valups/brengine/BREngine;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    check-cast p2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$2;->compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;)I

    move-result v0

    return v0
.end method

.method public compare(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;)I
    .locals 5
    .param p1, "t1"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;
    .param p2, "t2"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;

    .prologue
    const/4 v2, 0x0

    .line 118
    :try_start_0
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    .line 119
    .local v0, "collator":Ljava/text/Collator;
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/text/Collator;->setStrength(I)V

    .line 120
    iget-object v3, p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->name:Ljava/lang/String;

    iget-object v4, p2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 122
    .end local v0    # "collator":Ljava/text/Collator;
    :goto_0
    return v2

    .line 121
    :catch_0
    move-exception v1

    .line 122
    .local v1, "e":Ljava/lang/Exception;
    goto :goto_0
.end method
