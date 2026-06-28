.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$DialogActivityType;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;
    }
.end annotation


# static fields
.field public static final ANDROID_T2_MODE:Z = false

.field public static APP_PACKAGE_ID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID; = null

.field public static final BRAZIL_1SEG_MODE:Z = true

.field public static final DVBC_TEST_MODE:Z = false

.field public static final ENABLE_FOUR_TUNER:Z = false

.field public static final ENABLE_HOME_NETWORK_FEATURE:Z = true

.field public static final EPG_SAVE_SECOND:I = 0xa8c00

.field public static final FORCE_UPDATE_FIRMWARE:Z = false

.field public static final HOME_NETWORKING_MODE:Z = false

.field public static final IS_BACKGROUND_PLAY_SUPPORTED:Z = true

.field public static final IS_HIDE_NAVIGATION_BAR_SUPPORTED:Z = true

.field public static final IS_RECORD_DESCRIPTION_SUPPORTED:Z = true

.field public static final ON_OK_CLOSE:I = 0x1

.field public static final ON_OK_MOVE_TO_FILE:I = 0x4

.field public static final ON_OK_SCAN_CHANNEL:I = 0x3

.field public static final ON_OK_SETTING:I = 0x5

.field public static final ON_OK_TUNE_CHANNEL:I = 0x2

.field public static final SATIP_MODE:Z

.field public static final V7_MODE:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 44
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_USB:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->APP_PACKAGE_ID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;
    .locals 1

    .prologue
    .line 51
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->APP_PACKAGE_ID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    return-object v0
.end method

.method public static setPackageId(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;)V
    .locals 0
    .param p0, "packageId"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    .prologue
    .line 47
    sput-object p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->APP_PACKAGE_ID:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    .line 48
    return-void
.end method
