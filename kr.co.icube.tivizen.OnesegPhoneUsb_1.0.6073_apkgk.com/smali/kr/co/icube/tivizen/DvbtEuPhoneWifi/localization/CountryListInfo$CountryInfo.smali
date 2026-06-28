.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;
.super Ljava/lang/Object;
.source "CountryListInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CountryInfo"
.end annotation


# instance fields
.field public countryCode:Ljava/lang/String;

.field public countryName:Ljava/lang/String;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p2, "code"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;

    .prologue
    .line 32
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;->countryCode:Ljava/lang/String;

    .line 34
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$CountryInfo;->countryName:Ljava/lang/String;

    .line 35
    return-void
.end method
