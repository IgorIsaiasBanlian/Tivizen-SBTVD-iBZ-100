.class public Lcom/valups/brengine/TvnbAPInfo;
.super Ljava/lang/Object;
.source "TvnbAPInfo.java"


# static fields
.field public static final TVNB_WIFI_ENC_NONE:I = 0x0

.field public static final TVNB_WIFI_ENC_WEP:I = 0x1

.field public static final TVNB_WIFI_ENC_WPA:I = 0x2

.field public static final TVNB_WIFI_ENC_WPA2:I = 0x3

.field public static final TVNB_WIFI_TYPE_ADHOC:I = 0x0

.field public static final TVNB_WIFI_TYPE_MANAGED:I = 0x1


# instance fields
.field public Bssid:[B

.field public Channel:I

.field public Encryption:I

.field public SignalStrength:I

.field public Ssid:Ljava/lang/String;

.field public Type:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
