.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;
.super Ljava/lang/Object;
.source "CountryListInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SatelliteInfo"
.end annotation


# instance fields
.field public freqCount:I

.field public index:I

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;I)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "freqCount"    # I

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;->index:I

    .line 45
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;->name:Ljava/lang/String;

    .line 46
    iput p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$SatelliteInfo;->freqCount:I

    .line 47
    return-void
.end method
