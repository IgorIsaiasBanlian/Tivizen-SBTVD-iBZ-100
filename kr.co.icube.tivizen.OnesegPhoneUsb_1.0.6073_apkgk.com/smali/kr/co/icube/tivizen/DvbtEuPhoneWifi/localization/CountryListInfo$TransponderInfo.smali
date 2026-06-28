.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;
.super Ljava/lang/Object;
.source "CountryListInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TransponderInfo"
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
    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->index:I

    .line 59
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->name:Ljava/lang/String;

    .line 60
    iput p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryListInfo$TransponderInfo;->freqCount:I

    .line 61
    return-void
.end method
