.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
.super Lkr/co/icube/baristar/BNAppDelegate;
.source "AppDelegate.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;
    }
.end annotation


# static fields
.field private static final CONFIGURATION_APP_LOG_FILE_NAME:Ljava/lang/String; = "hasAppLog.txt"

.field private static CONFIGURATION_DIR_PATH:Ljava/lang/String; = null

.field private static final CONFIGURATION_ENGINE_LOG_TO_FILE_NAME:Ljava/lang/String; = "hasEngineLogToFile.txt"

.field private static final CONFIGURATION_EXTERNAL_METADATA_FILE_NAME:Ljava/lang/String; = "externalMetaData.txt"

.field private static final CONFIGURATION_FILE_MODE_FILE_NAME:Ljava/lang/String; = "hasFileMode.txt"

.field private static final CONFIGURATION_SIGNAL_FILE_NAME:Ljava/lang/String; = "hasSignal.txt"

.field private static final CONFIGURATION_USE_DVBT2_LOGO:Ljava/lang/String; = "useDVBT2Logo.txt"

.field private static final DO_SORT:Z = true

.field public static final FILE_TAB_SELECTED:I = 0x3

.field private static final PREF_KEY_DVBC_INDEX:Ljava/lang/String; = "pref_key_dvbc_index"

.field private static final PREF_KEY_PREVIOUS_COUNTRY_CODE:Ljava/lang/String; = "pref_key_previous_country_code"

.field private static final PREF_KEY_PREVIOUS_DVBC_INDEX:Ljava/lang/String; = "pref_key_previous_dvbc_index"

.field private static final PREF_KEY_SATIP_INDEX:Ljava/lang/String; = "pref_key_satip_index"

.field private static final PREF_KEY_SCAN_FLAG:Ljava/lang/String; = "pref_key_scan_flag"

.field private static final PREF_NAME:Ljava/lang/String; = "pref_appdelegate"

.field private static final PREF_NAME_DVBC:Ljava/lang/String; = "pref_dvbc"

.field private static final PREF_NAME_SATIP:Ljava/lang/String; = "pref_satip"

.field public static final RADIO_TAB_SELECTED:I = 0x2

.field private static final TAG:Ljava/lang/String;

.field public static final VIDEO_TAB_SELECTED:I = 0x1

.field public static killChecker:I


# instance fields
.field private EXIST_LCN_CHANNEL:Z

.field private EXIST_LCN_RADIO:Z

.field private final LCN_NAME_SORT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation
.end field

.field private final SEQ_SORT:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation
.end field

.field private airTimeDiffObtained:Z

.field private airTimeDiffValid:Z

.field private airTimeShiftMilli:J

.field private bIsMeron:Z

.field private channelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation
.end field

.field private currentChIndex:I

.field private currentChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

.field private currentChannelListCheckIndex:I

.field private currentFlIndex:I

.field private editMode:Z

.field private engine:Lcom/valups/brengine/BREngine;

.field public engineJavaVersion:Ljava/lang/String;

.field public engineNativeVersion:Ljava/lang/String;

.field private filePlayStatus:I

.field public firmwareVersion:Ljava/lang/String;

.field private hasEverPaired:Z

.field private isAirPlayMode:Z

.field private isAutoRotate:Z

.field private isBackgroundPlayMode:Z

.field private isBluetoothMsgShow:Z

.field private isCaptionEnable:Z

.field private isDVBT2LogoDisplayMode:Z

.field private isDeviceNotconnect:Z

.field private isEpgBack:Z

.field private isExternalMetadata:Z

.field private isHdChannelMsgShow:Z

.field public isHomeNetworkMode:Z

.field private isIplugDevice:Z

.field private isNomallyExit:Z

.field private isQASupport:Z

.field private isSBMain:Z

.field public isShownHomeNetworkDialog:Z

.field private isTivizenServiceBound:Z

.field private nAirTimeDiff:J

.field private phoneStateListener:Landroid/telephony/PhoneStateListener;

.field public platformId:I

.field private playMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

.field public playerVersion:Ljava/lang/String;

.field private preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

.field private previousCS:Ljava/lang/String;

.field private previousSatelliteIndex:I

.field private previousSelectedCountryCode:Ljava/lang/String;

.field private previousTransponderIndex:I

.field private radioChannelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation
.end field

.field private recodedFileOnly:Z

.field protected recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

.field private recordFileLocation:Ljava/io/File;

.field private recordFileOnlyMode:Z

.field private recordingMetadataFilename:Ljava/lang/String;

.field private scanChannelActivityPopup:Z

.field private screenOrientation:I

.field private selectedCountryCode:Ljava/lang/String;

.field public selectedPlayType:I

.field private selectedSatelliteIndex:I

.field public selectedTabType:I

.field private selectedTransponderIndex:I

.field private swipeTune:Z

.field private volatile telephonyManager:Landroid/telephony/TelephonyManager;

.field private tivizenService:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

.field private tivizenServiceConnection:Landroid/content/ServiceConnection;

.field public uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

.field private videoChannelList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation
.end field

.field private volatile wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

.field private volatile wifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 65
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    .line 67
    const/4 v0, 0x0

    sput v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->killChecker:I

    .line 69
    const-string v0, "/mnt/sdcard/TivizenAndroidPhoneConfiguration/"

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->CONFIGURATION_DIR_PATH:Ljava/lang/String;

    .line 289
    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .prologue
    const-wide/16 v4, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 63
    invoke-direct {p0}, Lkr/co/icube/baristar/BNAppDelegate;-><init>()V

    .line 93
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffObtained:Z

    .line 94
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffValid:Z

    .line 95
    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->nAirTimeDiff:J

    .line 96
    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeShiftMilli:J

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->videoChannelList:Ljava/util/List;

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->radioChannelList:Ljava/util/List;

    .line 103
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    .line 104
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    .line 108
    const/4 v0, -0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    .line 109
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->firmwareVersion:Ljava/lang/String;

    .line 111
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engineJavaVersion:Ljava/lang/String;

    .line 112
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engineNativeVersion:Ljava/lang/String;

    .line 113
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->playerVersion:Ljava/lang/String;

    .line 121
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileOnlyMode:Z

    .line 131
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->screenOrientation:I

    .line 141
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->editMode:Z

    .line 142
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_CHANNEL:Z

    .line 143
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_RADIO:Z

    .line 165
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->scanChannelActivityPopup:Z

    .line 175
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->bIsMeron:Z

    .line 206
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain:Z

    .line 209
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack:Z

    .line 211
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isNomallyExit:Z

    .line 213
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDeviceNotconnect:Z

    .line 215
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->hasEverPaired:Z

    .line 217
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBluetoothMsgShow:Z

    .line 219
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHdChannelMsgShow:Z

    .line 221
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAutoRotate:Z

    .line 223
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBackgroundPlayMode:Z

    .line 225
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlayMode:Z

    .line 227
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recodedFileOnly:Z

    .line 229
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice:Z

    .line 231
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->swipeTune:Z

    .line 242
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isCaptionEnable:Z

    .line 251
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->filePlayStatus:I

    .line 261
    const-string v0, ""

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousCS:Ljava/lang/String;

    .line 262
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousSatelliteIndex:I

    .line 263
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedSatelliteIndex:I

    .line 268
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousTransponderIndex:I

    .line 269
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTransponderIndex:I

    .line 282
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isQASupport:Z

    .line 283
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isExternalMetadata:Z

    .line 284
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDVBT2LogoDisplayMode:Z

    .line 286
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;->CHANNEL:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->playMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    .line 439
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->tivizenService:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    .line 440
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isTivizenServiceBound:Z

    .line 441
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->tivizenServiceConnection:Landroid/content/ServiceConnection;

    .line 854
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$2;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->LCN_NAME_SORT:Ljava/util/Comparator;

    .line 867
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$3;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->SEQ_SORT:Ljava/util/Comparator;

    .line 63
    return-void
.end method

.method static synthetic access$0()Ljava/lang/String;
    .locals 1

    .prologue
    .line 65
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V
    .locals 0

    .prologue
    .line 439
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->tivizenService:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    return-void
.end method

.method static synthetic access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)Ljava/util/List;
    .locals 1

    .prologue
    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    return-object v0
.end method

.method private composeFilePropertyString(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "path"    # Ljava/lang/String;

    .prologue
    .line 2004
    const-string v0, "file=%s;mode=0;"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private composeRecordingMetadataFilepath()Ljava/lang/String;
    .locals 2

    .prologue
    .line 1248
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordingMetadataFilename:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static forceMediaScanToPhone(Landroid/content/Context;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 2300
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MEDIA_MOUNTED"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "file://"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2305
    :goto_0
    return-void

    .line 2301
    :catch_0
    move-exception v0

    .line 2302
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "%s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static forceMediaScanToPhone(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "filePath"    # Ljava/lang/String;

    .prologue
    .line 2309
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "file:/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2310
    .local v0, "fileUri":Landroid/net/Uri;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "fileUri: %s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2312
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2313
    .local v1, "scanIntent":Landroid/content/Intent;
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 2314
    invoke-virtual {p0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 2315
    return-void
.end method

.method private getCurrentAirTime()J
    .locals 6

    .prologue
    .line 2082
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 2086
    .local v0, "now":Ljava/util/Date;
    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->nAirTimeDiff:J

    add-long/2addr v2, v4

    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeShiftMilli:J

    add-long/2addr v2, v4

    return-wide v2
.end method

.method private loadRecordFileList()V
    .locals 36

    .prologue
    .line 1789
    const/16 v22, 0x0

    .local v22, "fileInStream":Ljava/io/FileInputStream;
    const/16 v31, 0x0

    .line 1790
    .local v31, "prevFileInStream":Ljava/io/FileInputStream;
    const/16 v28, 0x0

    .local v28, "objInStream":Ljava/io/ObjectInputStream;
    const/16 v32, 0x0

    .line 1793
    .local v32, "prevObjInStream":Ljava/io/ObjectInputStream;
    :try_start_0
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-direct {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;-><init>()V

    move-object/from16 v0, p0

    iput-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    .line 1855
    new-instance v23, Ljava/io/FileInputStream;

    invoke-direct/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingMetadataFilepath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v23

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1856
    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .local v23, "fileInStream":Ljava/io/FileInputStream;
    :try_start_1
    new-instance v29, Ljava/io/ObjectInputStream;

    move-object/from16 v0, v29

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_8
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1857
    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .local v29, "objInStream":Ljava/io/ObjectInputStream;
    :try_start_2
    new-instance v34, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-direct/range {v34 .. v34}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_9
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1860
    .local v34, "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :try_start_3
    invoke-virtual/range {v29 .. v29}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v33

    .line 1862
    .local v33, "readObject":Ljava/lang/Object;
    move-object/from16 v0, v33

    instance-of v2, v0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;

    if-eqz v2, :cond_5

    .line 1863
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "readObject is of type kr.co.icube.tivizen.OnesegPhoneUsb.data.FileProgramList"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1866
    move-object/from16 v0, v33

    check-cast v0, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;

    move-object/from16 v35, v0

    .line 1867
    .local v35, "usbSavedList":Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;
    const/16 v27, 0x0

    .local v27, "i":I
    :goto_0
    invoke-virtual/range {v35 .. v35}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;->size()I
    :try_end_3
    .catch Ljava/lang/ClassCastException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_9
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-result v2

    move/from16 v0, v27

    if-lt v0, v2, :cond_4

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    move-object/from16 v22, v23

    .line 1944
    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .end local v27    # "i":I
    .end local v33    # "readObject":Ljava/lang/Object;
    .end local v35    # "usbSavedList":Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    :cond_0
    :goto_1
    :try_start_4
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v25

    .line 1945
    .local v25, "filesOnDevice":[Ljava/lang/String;
    move-object/from16 v0, v25

    array-length v2, v0

    new-array v0, v2, [Z

    move-object/from16 v26, v0

    .line 1949
    .local v26, "filesOnDeviceExistFlags":[Z
    invoke-virtual/range {v34 .. v34}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_8

    .line 1961
    const/16 v27, 0x0

    .restart local v27    # "i":I
    :goto_3
    move-object/from16 v0, v26

    array-length v2, v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move/from16 v0, v27

    if-lt v0, v2, :cond_b

    .line 1971
    if-eqz v28, :cond_2

    .line 1973
    :try_start_5
    invoke-virtual/range {v28 .. v28}, Ljava/io/ObjectInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_6

    .line 1977
    :cond_2
    :goto_4
    if-eqz v22, :cond_3

    .line 1979
    :try_start_6
    invoke-virtual/range {v22 .. v22}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7

    .line 1985
    .end local v25    # "filesOnDevice":[Ljava/lang/String;
    .end local v26    # "filesOnDeviceExistFlags":[Z
    .end local v27    # "i":I
    .end local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :cond_3
    :goto_5
    return-void

    .line 1868
    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v27    # "i":I
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v33    # "readObject":Ljava/lang/Object;
    .restart local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .restart local v35    # "usbSavedList":Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;
    :cond_4
    :try_start_7
    move-object/from16 v0, v35

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;

    move-result-object v30

    .line 1869
    .local v30, "pgm":Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 1870
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getLogicalChannelNumber()I

    move-result v3

    .line 1871
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v4

    .line 1872
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v5

    .line 1873
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v6

    .line 1874
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getDescription()Ljava/lang/String;

    move-result-object v7

    .line 1875
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getEpgStartTimeMilli()J

    move-result-wide v8

    .line 1876
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getEpgEndTimeMilli()J

    move-result-wide v10

    .line 1877
    const/4 v12, 0x1

    .line 1878
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->isAudioOnly()Z

    move-result v13

    .line 1879
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->isEmptyEpg()Z

    move-result v14

    .line 1880
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v15

    .line 1881
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->getLastPlayPosition()J

    move-result-wide v17

    .line 1882
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->isWatched()Z

    move-result v19

    .line 1883
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;->isWatchCompleted()Z

    move-result v20

    invoke-direct/range {v2 .. v20}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZZZJJZZ)V

    .line 1869
    move-object/from16 v0, v34

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 1867
    add-int/lit8 v27, v27, 0x1

    goto/16 :goto_0

    .line 1887
    .end local v27    # "i":I
    .end local v30    # "pgm":Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgram;
    .end local v35    # "usbSavedList":Lkr/co/icube/tivizen/OnesegPhoneUsb/data/FileProgramList;
    :cond_5
    move-object/from16 v0, v33

    instance-of v2, v0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgramList;

    if-eqz v2, :cond_7

    .line 1888
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "readObject is of type kr.co.icube.tivizen.OnesegPhoneWifi.data.FileProgramList"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1891
    move-object/from16 v0, v33

    check-cast v0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgramList;

    move-object/from16 v35, v0

    .line 1892
    .local v35, "usbSavedList":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgramList;
    const/16 v27, 0x0

    .restart local v27    # "i":I
    :goto_6
    invoke-virtual/range {v35 .. v35}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgramList;->size()I

    move-result v2

    move/from16 v0, v27

    if-lt v0, v2, :cond_6

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    move-object/from16 v22, v23

    .line 1911
    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    goto/16 :goto_1

    .line 1893
    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    :cond_6
    move-object/from16 v0, v35

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;

    move-result-object v30

    .line 1894
    .local v30, "pgm":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 1895
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getLogicalChannelNumber()I

    move-result v3

    .line 1896
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v4

    .line 1897
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v5

    .line 1898
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v6

    .line 1899
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getDescription()Ljava/lang/String;

    move-result-object v7

    .line 1900
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getEpgStartTimeMilli()J

    move-result-wide v8

    .line 1901
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getEpgEndTimeMilli()J

    move-result-wide v10

    .line 1902
    const/4 v12, 0x1

    .line 1903
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->isAudioOnly()Z

    move-result v13

    .line 1904
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v14

    .line 1905
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v15

    .line 1906
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->getLastPlayPosition()J

    move-result-wide v17

    .line 1907
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->isWatched()Z

    move-result v19

    .line 1908
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;->isWatchCompleted()Z

    move-result v20

    invoke-direct/range {v2 .. v20}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZZZJJZZ)V

    .line 1894
    move-object/from16 v0, v34

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 1892
    add-int/lit8 v27, v27, 0x1

    goto :goto_6

    .line 1913
    .end local v27    # "i":I
    .end local v30    # "pgm":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgram;
    .end local v35    # "usbSavedList":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/FileProgramList;
    :cond_7
    move-object/from16 v0, v33

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-object/from16 v34, v0
    :try_end_7
    .catch Ljava/lang/ClassCastException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_9
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    move-object/from16 v22, v23

    .line 1915
    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    goto/16 :goto_1

    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .end local v33    # "readObject":Ljava/lang/Object;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    :catch_0
    move-exception v21

    .line 1916
    .local v21, "e":Ljava/lang/ClassCastException;
    :try_start_8
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "e="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v21

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1919
    new-instance v22, Ljava/io/FileInputStream;

    invoke-direct/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingMetadataFilepath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v0, v22

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_9
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 1920
    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    :try_start_9
    new-instance v28, Ljava/io/ObjectInputStream;

    move-object/from16 v0, v28

    move-object/from16 v1, v22

    invoke-direct {v0, v1}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_a
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 1922
    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    :try_start_a
    invoke-virtual/range {v28 .. v28}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v35

    check-cast v35, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgramList;

    .line 1923
    .local v35, "usbSavedList":Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgramList;
    const/16 v27, 0x0

    .restart local v27    # "i":I
    :goto_7
    invoke-virtual/range {v35 .. v35}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgramList;->size()I

    move-result v2

    move/from16 v0, v27

    if-ge v0, v2, :cond_0

    .line 1924
    move-object/from16 v0, v35

    move/from16 v1, v27

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;

    move-result-object v30

    .line 1925
    .local v30, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 1926
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getLogicalChannelNumber()I

    move-result v3

    .line 1927
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v4

    .line 1928
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v5

    .line 1929
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v6

    .line 1930
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getDescription()Ljava/lang/String;

    move-result-object v7

    .line 1931
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getEpgStartTimeMilli()J

    move-result-wide v8

    .line 1932
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getEpgEndTimeMilli()J

    move-result-wide v10

    .line 1933
    const/4 v12, 0x1

    .line 1934
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->isAudioOnly()Z

    move-result v13

    .line 1935
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->isEmptyEpg()Z

    move-result v14

    .line 1936
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v15

    .line 1937
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->getLastPlayPosition()J

    move-result-wide v17

    .line 1938
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->isWatched()Z

    move-result v19

    .line 1939
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;->isWatchCompleted()Z

    move-result v20

    invoke-direct/range {v2 .. v20}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJZZZJJZZ)V

    .line 1925
    move-object/from16 v0, v34

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 1923
    add-int/lit8 v27, v27, 0x1

    goto :goto_7

    .line 1949
    .end local v21    # "e":Ljava/lang/ClassCastException;
    .end local v27    # "i":I
    .end local v30    # "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgram;
    .end local v35    # "usbSavedList":Lkr/co/icube/tivizen/DvbtEuPhoneUsb/data/FileProgramList;
    .restart local v25    # "filesOnDevice":[Ljava/lang/String;
    .restart local v26    # "filesOnDeviceExistFlags":[Z
    :cond_8
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v30

    check-cast v30, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 1950
    .local v30, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    const/16 v27, 0x0

    .restart local v27    # "i":I
    :goto_8
    move-object/from16 v0, v25

    array-length v3, v0

    move/from16 v0, v27

    if-ge v0, v3, :cond_1

    .line 1951
    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v3

    aget-object v4, v25, v27

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 1952
    move-object/from16 v0, p0

    iget-object v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-object/from16 v0, v30

    invoke-virtual {v3, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 1953
    const/4 v3, 0x1

    aput-boolean v3, v26, v27

    .line 1954
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getEpgStartTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {v30 .. v30}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationHHMMStr()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto/16 :goto_2

    .line 1967
    .end local v25    # "filesOnDevice":[Ljava/lang/String;
    .end local v26    # "filesOnDeviceExistFlags":[Z
    .end local v27    # "i":I
    .end local v30    # "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .end local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :catch_1
    move-exception v21

    .line 1968
    .local v21, "e":Ljava/lang/Exception;
    :goto_9
    :try_start_b
    invoke-virtual/range {v21 .. v21}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 1971
    if-eqz v28, :cond_9

    .line 1973
    :try_start_c
    invoke-virtual/range {v28 .. v28}, Ljava/io/ObjectInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_3

    .line 1977
    :cond_9
    :goto_a
    if-eqz v22, :cond_3

    .line 1979
    :try_start_d
    invoke-virtual/range {v22 .. v22}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_2

    goto/16 :goto_5

    .line 1980
    :catch_2
    move-exception v2

    goto/16 :goto_5

    .line 1950
    .end local v21    # "e":Ljava/lang/Exception;
    .restart local v25    # "filesOnDevice":[Ljava/lang/String;
    .restart local v26    # "filesOnDeviceExistFlags":[Z
    .restart local v27    # "i":I
    .restart local v30    # "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .restart local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :cond_a
    add-int/lit8 v27, v27, 0x1

    goto :goto_8

    .line 1962
    .end local v30    # "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    :cond_b
    :try_start_e
    aget-boolean v2, v26, v27

    if-nez v2, :cond_c

    aget-object v2, v25, v27

    const-string v3, ".ts"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1963
    new-instance v24, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    aget-object v2, v25, v27

    move-object/from16 v0, v24

    invoke-direct {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;-><init>(Ljava/lang/String;)V

    .line 1964
    .local v24, "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    move-object/from16 v0, p0

    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-object/from16 v0, v24

    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 1961
    .end local v24    # "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    :cond_c
    add-int/lit8 v27, v27, 0x1

    goto/16 :goto_3

    .line 1970
    .end local v25    # "filesOnDevice":[Ljava/lang/String;
    .end local v26    # "filesOnDeviceExistFlags":[Z
    .end local v27    # "i":I
    .end local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :catchall_0
    move-exception v2

    .line 1971
    :goto_b
    if-eqz v28, :cond_d

    .line 1973
    :try_start_f
    invoke-virtual/range {v28 .. v28}, Ljava/io/ObjectInputStream;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_4

    .line 1977
    :cond_d
    :goto_c
    if-eqz v22, :cond_e

    .line 1979
    :try_start_10
    invoke-virtual/range {v22 .. v22}, Ljava/io/FileInputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_5

    .line 1982
    :cond_e
    :goto_d
    throw v2

    .line 1974
    .restart local v21    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v2

    goto :goto_a

    .end local v21    # "e":Ljava/lang/Exception;
    :catch_4
    move-exception v3

    goto :goto_c

    .line 1980
    :catch_5
    move-exception v3

    goto :goto_d

    .line 1974
    .restart local v25    # "filesOnDevice":[Ljava/lang/String;
    .restart local v26    # "filesOnDeviceExistFlags":[Z
    .restart local v27    # "i":I
    .restart local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :catch_6
    move-exception v2

    goto/16 :goto_4

    .line 1980
    :catch_7
    move-exception v2

    goto/16 :goto_5

    .line 1970
    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v25    # "filesOnDevice":[Ljava/lang/String;
    .end local v26    # "filesOnDeviceExistFlags":[Z
    .end local v27    # "i":I
    .end local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    :catchall_1
    move-exception v2

    move-object/from16 v22, v23

    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    goto :goto_b

    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    :catchall_2
    move-exception v2

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    move-object/from16 v22, v23

    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    goto :goto_b

    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .local v21, "e":Ljava/lang/ClassCastException;
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :catchall_3
    move-exception v2

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    goto :goto_b

    .line 1967
    .end local v21    # "e":Ljava/lang/ClassCastException;
    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    :catch_8
    move-exception v21

    move-object/from16 v22, v23

    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    goto :goto_9

    .end local v22    # "fileInStream":Ljava/io/FileInputStream;
    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    :catch_9
    move-exception v21

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    move-object/from16 v22, v23

    .end local v23    # "fileInStream":Ljava/io/FileInputStream;
    .restart local v22    # "fileInStream":Ljava/io/FileInputStream;
    goto :goto_9

    .end local v28    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v21    # "e":Ljava/lang/ClassCastException;
    .restart local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v34    # "savedList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    :catch_a
    move-exception v21

    move-object/from16 v28, v29

    .end local v29    # "objInStream":Ljava/io/ObjectInputStream;
    .restart local v28    # "objInStream":Ljava/io/ObjectInputStream;
    goto :goto_9
.end method


# virtual methods
.method public buildNewFileProgram(J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .locals 5
    .param p1, "currentAirTimeMilli"    # J

    .prologue
    .line 1238
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    .line 1239
    .local v0, "currCh":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    invoke-virtual {p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    .line 1241
    .local v1, "res":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    invoke-virtual {v1, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setRecordAtAirtimeMilli(J)V

    .line 1243
    return-object v1
.end method

.method public clearAirTimeDiffObtainFlag()V
    .locals 1

    .prologue
    .line 2008
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffObtained:Z

    .line 2009
    return-void
.end method

.method public composeRecordingFilePlayString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;
    .locals 4
    .param p1, "pgm"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    .line 1299
    const-string v0, "file=%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public composeRecordingFilePrepareString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;
    .locals 6
    .param p1, "pgm"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    const/4 v2, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1279
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    .line 1282
    .local v0, "curr":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-nez v0, :cond_0

    .line 1283
    const-string v1, ""

    .line 1295
    :goto_0
    return-object v1

    .line 1292
    :cond_0
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1293
    const-string v1, "file=%s; isAudioOnly=1; %s"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 1295
    :cond_1
    const-string v1, "file=%s; %s"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;
    .locals 8
    .param p1, "pgm"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1255
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "%s%s%s"

    new-array v2, v7, [Ljava/lang/Object;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1256
    const-string v0, "%s%s%s"

    new-array v1, v7, [Ljava/lang/Object;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    aput-object v2, v1, v5

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public composeThumbnailFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;
    .locals 5
    .param p1, "pgm"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    const/4 v2, 0x3

    const/4 v4, 0x0

    .line 1267
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getFilename()Ljava/lang/String;

    move-result-object v0

    .line 1269
    .local v0, "filename":Ljava/lang/String;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v1, v2, :cond_0

    .line 1270
    const/4 v1, 0x0

    .line 1275
    :goto_0
    return-object v1

    .line 1272
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1275
    const-string v1, "%s%s%s.png"

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    const/4 v3, 0x1

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public createChannelList()V
    .locals 9

    .prologue
    const/4 v8, 0x2

    const/4 v7, 0x1

    .line 788
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->videoChannelList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 789
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->radioChannelList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 791
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 805
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->videoChannelList:Ljava/util/List;

    invoke-virtual {p0, v1, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->sortBySeqNo(Ljava/util/List;I)V

    .line 806
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->radioChannelList:Ljava/util/List;

    invoke-virtual {p0, v1, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->sortBySeqNo(Ljava/util/List;I)V

    .line 808
    return-void

    .line 791
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 793
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    const-string v2, "CHANNEL"

    const-string v3, "{%s %d}"

    new-array v4, v8, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v5

    iget v5, v5, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 796
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isHidden()Z

    move-result v2

    if-nez v2, :cond_0

    .line 799
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 800
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->radioChannelList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 802
    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->videoChannelList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public deleteRecordedFile(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 6
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    const/4 v3, 0x1

    const/4 v5, 0x0

    .line 1988
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1990
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "Delete file : %s"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1993
    new-instance v0, Lcom/valups/brengine/T1Error;

    invoke-direct {v0}, Lcom/valups/brengine/T1Error;-><init>()V

    .line 1994
    .local v0, "error":Lcom/valups/brengine/T1Error;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/valups/brengine/BREngine;->deleteRecordingFile(Ljava/lang/String;Lcom/valups/brengine/T1Error;)Z

    .line 1996
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-virtual {v1, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->remove(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 1998
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "Delete done"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1999
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2000
    return-void
.end method

.method public existsChannelLCN()Z
    .locals 1

    .prologue
    .line 150
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_CHANNEL:Z

    return v0
.end method

.method public existsRadioLCN()Z
    .locals 1

    .prologue
    .line 154
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_RADIO:Z

    return v0
.end method

.method public exitProgramAbnormally()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 431
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 433
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->stopTivizenService()V

    .line 435
    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->CentralizedActivityFinish(I)V

    .line 436
    return-void
.end method

.method public exitProgramNormally()V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 408
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isNomallyExit:Z

    if-eqz v1, :cond_0

    .line 410
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->stopTivizenService()V

    .line 414
    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 417
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->decRefCount()I

    .line 419
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 420
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 428
    :cond_0
    :goto_0
    return-void

    .line 421
    :catch_0
    move-exception v0

    .line 422
    .local v0, "ex":Ljava/lang/Exception;
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "[%s] %s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v7

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v8

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 424
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1, v9}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 425
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V

    goto :goto_0
.end method

.method public getAirTimeMilli(Z)J
    .locals 11
    .param p1, "isNeedSystemTime"    # Z

    .prologue
    const/4 v10, 0x1

    .line 2013
    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffObtained:Z

    if-eqz v6, :cond_0

    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffValid:Z

    if-eqz v6, :cond_0

    .line 2014
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentAirTime()J

    move-result-wide v4

    .line 2078
    :goto_0
    return-wide v4

    .line 2016
    :cond_0
    const-wide/16 v2, 0x0

    .line 2017
    .local v2, "engineAirTimeMilli":J
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 2019
    .local v1, "now":Ljava/util/Date;
    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffObtained:Z

    if-nez v6, :cond_4

    .line 2021
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v6}, Lcom/valups/brengine/BREngine;->getAirTime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long v2, v6, v8

    .line 2025
    const-wide v6, 0x757b12c00L

    cmp-long v6, v2, v6

    if-gez v6, :cond_3

    .line 2028
    const-wide/16 v2, 0x0

    .line 2030
    iget-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffValid:Z

    if-eqz v6, :cond_1

    .line 2031
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentAirTime()J

    move-result-wide v4

    goto :goto_0

    .line 2033
    :cond_1
    if-eqz p1, :cond_2

    .line 2034
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    .line 2036
    .local v4, "systemTime":J
    goto :goto_0

    .line 2038
    .end local v4    # "systemTime":J
    :cond_2
    const-wide/16 v4, 0x0

    goto :goto_0

    .line 2051
    :cond_3
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    sub-long v6, v2, v6

    iput-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->nAirTimeDiff:J

    .line 2058
    iput-boolean v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffObtained:Z

    .line 2059
    iput-boolean v10, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->airTimeDiffValid:Z

    .line 2062
    new-instance v0, Ljava/util/GregorianCalendar;

    const-string v6, "GMT"

    invoke-static {v6}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 2063
    .local v0, "cal":Ljava/util/GregorianCalendar;
    invoke-virtual {v0, v2, v3}, Ljava/util/GregorianCalendar;->setTimeInMillis(J)V

    .line 2065
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v10}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v7

    const/4 v8, 0x2

    invoke-virtual {v0, v8}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    const/4 v9, 0x5

    invoke-virtual {v0, v9}, Ljava/util/GregorianCalendar;->get(I)I

    move-result v9

    invoke-virtual {v6, v7, v8, v9}, Lcom/valups/brengine/BREngine;->clearPastEventInfo(III)Z

    .line 2078
    .end local v0    # "cal":Ljava/util/GregorianCalendar;
    :cond_4
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentAirTime()J

    move-result-wide v4

    goto :goto_0
.end method

.method public getAppVersionName()Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 2382
    :try_start_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 2383
    .local v1, "info":Landroid/content/pm/PackageInfo;
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2388
    .end local v1    # "info":Landroid/content/pm/PackageInfo;
    :goto_0
    return-object v2

    .line 2384
    :catch_0
    move-exception v0

    .line 2385
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, ""

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2388
    const-string v2, ""

    goto :goto_0
.end method

.method public getAutoRotate()Z
    .locals 1

    .prologue
    .line 1169
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAutoRotate:Z

    return v0
.end method

.method public getBackgroundPlayMode()Z
    .locals 1

    .prologue
    .line 1180
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBackgroundPlayMode:Z

    return v0
.end method

.method public getChannelByService(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .locals 9
    .param p1, "serviceId"    # I

    .prologue
    const/4 v3, 0x0

    .line 1070
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    if-nez v2, :cond_0

    move-object v0, v3

    .line 1095
    :goto_0
    return-object v0

    .line 1075
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v1

    check-cast v1, Lcom/valups/brengine/channellist/ISDBTChannelKey;

    .line 1076
    .local v1, "isdbtChannel":Lcom/valups/brengine/channellist/ISDBTChannelKey;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    move-object v0, v3

    .line 1095
    goto :goto_0

    .line 1076
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1077
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    const-string v5, "DEBUG"

    const-string v6, "TvnbChannel channelNumber=%d,currentChannel=%d,serviceId=%d"

    const/4 v2, 0x3

    new-array v7, v2, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v2

    check-cast v2, Lcom/valups/brengine/channellist/ISDBTChannelKey;

    iget v2, v2, Lcom/valups/brengine/channellist/ISDBTChannelKey;->channelNumber:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v7, v8

    const/4 v2, 0x1

    iget v8, v1, Lcom/valups/brengine/channellist/ISDBTChannelKey;->channelNumber:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    const/4 v2, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v2

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1078
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v2

    check-cast v2, Lcom/valups/brengine/channellist/ISDBTChannelKey;

    iget v2, v2, Lcom/valups/brengine/channellist/ISDBTChannelKey;->channelNumber:I

    if-ne p1, v2, :cond_1

    .line 1079
    iget v5, v1, Lcom/valups/brengine/channellist/ISDBTChannelKey;->frequency:I

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v2

    check-cast v2, Lcom/valups/brengine/channellist/ISDBTChannelKey;

    iget v2, v2, Lcom/valups/brengine/channellist/ISDBTChannelKey;->frequency:I

    if-ne v5, v2, :cond_1

    goto :goto_0
.end method

.method public getChannelList(I)Ljava/util/List;
    .locals 3
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation

    .prologue
    .line 812
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 814
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->videoChannelList:Ljava/util/List;

    .line 821
    :goto_0
    return-object v0

    .line 815
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 817
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->radioChannelList:Ljava/util/List;

    goto :goto_0

    .line 819
    :cond_1
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "NO TAB Selected."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 821
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getChannelListForEdit(I)Ljava/util/List;
    .locals 10
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    .line 825
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 826
    .local v1, "filteredChannelList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    if-ne p1, v8, :cond_3

    .line 827
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 842
    :cond_1
    invoke-virtual {p0, v1, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->sortBySeqNo(Ljava/util/List;I)V

    .line 844
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_5

    .line 849
    return-object v1

    .line 827
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 828
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isHidden()Z

    move-result v3

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->setIsTempHidden(Z)V

    .line 829
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v3

    if-nez v3, :cond_0

    .line 830
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 833
    .end local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_3
    if-ne p1, v9, :cond_1

    .line 834
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 835
    .restart local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isHidden()Z

    move-result v3

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->setIsTempHidden(Z)V

    .line 836
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 837
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 844
    .end local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 845
    .restart local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    const-string v3, "DEBUG"

    const-string v4, "channel[ch:%s seq:%d]"

    new-array v5, v9, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v6

    iget v6, v6, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 846
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v3

    iget v3, v3, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    iput v3, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    goto :goto_1
.end method

.method public getCurrentChIndex()I
    .locals 1

    .prologue
    .line 1099
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    return v0
.end method

.method public getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .locals 1

    .prologue
    .line 1066
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    return-object v0
.end method

.method public getCurrentChannelListCheckIndex()I
    .locals 1

    .prologue
    .line 194
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChannelListCheckIndex:I

    return v0
.end method

.method public getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .locals 5
    .param p1, "chIndex"    # I
    .param p2, "type"    # I

    .prologue
    .line 1402
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v0

    .line 1406
    .local v0, "currentAirTime":J
    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgramList(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v3

    .line 1408
    .local v3, "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    if-eqz v3, :cond_0

    .line 1409
    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 1410
    invoke-virtual {v3, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->getCurrentProgram(J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v2

    .line 1414
    :goto_0
    return-object v2

    :cond_0
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public getCurrentEpgProgram(III)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .locals 8
    .param p1, "chIndex"    # I
    .param p2, "type"    # I
    .param p3, "secondOffset"    # I

    .prologue
    .line 1418
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v4

    int-to-long v6, p3

    add-long v0, v4, v6

    .line 1420
    .local v0, "currentAirTime":J
    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgramList(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v3

    .line 1422
    .local v3, "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    if-eqz v3, :cond_0

    .line 1423
    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 1424
    invoke-virtual {v3, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->getCurrentProgram(J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v2

    .line 1428
    :goto_0
    return-object v2

    :cond_0
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public getCurrentEpgProgramList(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    .locals 6
    .param p1, "chIndex"    # I
    .param p2, "type"    # I

    .prologue
    const/4 v4, 0x0

    .line 1368
    if-ltz p1, :cond_0

    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v5

    if-nez v5, :cond_1

    .line 1388
    :cond_0
    :goto_0
    return-object v4

    .line 1371
    :cond_1
    const/4 v0, 0x0

    .line 1373
    .local v0, "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :try_start_0
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1379
    .restart local v0    # "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-eqz v0, :cond_0

    .line 1380
    const/4 v5, 0x0

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v2

    .line 1382
    .local v2, "currentAirTime":J
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v4

    .line 1383
    .local v4, "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    invoke-virtual {v4, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->cleanUpPastProgram(J)I

    goto :goto_0

    .line 1374
    .end local v0    # "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v2    # "currentAirTime":J
    .end local v4    # "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    :catch_0
    move-exception v1

    .line 1375
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .locals 1

    .prologue
    .line 784
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentFlIndex:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFile(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentFlIndex()I
    .locals 1

    .prologue
    .line 1340
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentFlIndex:I

    return v0
.end method

.method public getDevicePassword()Ljava/lang/String;
    .locals 1

    .prologue
    .line 748
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getDevicePassword()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDoucumentsDirectory()Ljava/lang/String;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 2091
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 2092
    .local v0, "directory":Ljava/lang/String;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "[%s] directory=%s"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    const/4 v5, 0x1

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2093
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2094
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2095
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 2098
    :cond_0
    return-object v0
.end method

.method public getEntireChannelList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation

    .prologue
    .line 2405
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    return-object v0
.end method

.method public getEpgList(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .locals 1
    .param p1, "chIndex"    # I

    .prologue
    .line 1059
    if-gez p1, :cond_0

    .line 1060
    const/4 v0, 0x0

    .line 1062
    :goto_0
    return-object v0

    :cond_0
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    goto :goto_0
.end method

.method public getFile(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .locals 1
    .param p1, "chIndex"    # I

    .prologue
    .line 775
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    if-eqz v0, :cond_0

    .line 776
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v0

    if-lez v0, :cond_0

    if-ltz p1, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 777
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 780
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .locals 1

    .prologue
    .line 767
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    return-object v0
.end method

.method public getFilePlayStatus()I
    .locals 1

    .prologue
    .line 254
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->filePlayStatus:I

    return v0
.end method

.method public getIsMeron()Z
    .locals 3

    .prologue
    .line 178
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "IsMeron = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->bIsMeron:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 179
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->bIsMeron:Z

    return v0
.end method

.method public getLastDeviceSSID()Ljava/lang/String;
    .locals 1

    .prologue
    .line 740
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getLastDeviceSSID()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPlayMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;
    .locals 1

    .prologue
    .line 757
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->playMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    return-object v0
.end method

.method public getPreviousCS()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1364
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousCS:Ljava/lang/String;

    return-object v0
.end method

.method public getPreviousSatelliteIndex()I
    .locals 1

    .prologue
    .line 2318
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousSatelliteIndex:I

    return v0
.end method

.method public getPreviousTransponderIndex()I
    .locals 3

    .prologue
    .line 2337
    const-string v0, "pref_dvbc"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pref_key_previous_dvbc_index"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousTransponderIndex:I

    .line 2338
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousTransponderIndex:I

    return v0
.end method

.method public getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
    .locals 1

    .prologue
    .line 200
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    return-object v0
.end method

.method public getRecordFileLocation()Ljava/io/File;
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    return-object v0
.end method

.method public getScanFlag()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2396
    const-string v0, "pref_appdelegate"

    invoke-virtual {p0, v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pref_key_scan_flag"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getScreenOrientation()I
    .locals 1

    .prologue
    .line 134
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->screenOrientation:I

    return v0
.end method

.method public getSelectedCountryCode()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1209
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    return-object v0
.end method

.method public getSelectedPlayType()I
    .locals 1

    .prologue
    .line 1039
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    return v0
.end method

.method public getSelectedSatelliteIndex()I
    .locals 1

    .prologue
    .line 2326
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedSatelliteIndex:I

    return v0
.end method

.method public getSelectedTabType()I
    .locals 1

    .prologue
    .line 1030
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    return v0
.end method

.method public getSelectedTransponderIndex()I
    .locals 3

    .prologue
    .line 2349
    const-string v0, "pref_dvbc"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pref_key_dvbc_index"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTransponderIndex:I

    .line 2350
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTransponderIndex:I

    return v0
.end method

.method public getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;
    .locals 1

    .prologue
    .line 454
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->tivizenService:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    return-object v0
.end method

.method public getTvnbEngine()Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 720
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method

.method public getTvnbPreference()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;
    .locals 1

    .prologue
    .line 736
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    return-object v0
.end method

.method public hasEverPaired()Z
    .locals 1

    .prologue
    .line 1151
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->hasEverPaired:Z

    return v0
.end method

.method public init()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 519
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-direct {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    .line 520
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "tvnb preference created"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 522
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isShownHomeNetworkDialog:Z

    .line 524
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->isBluetoothMsgShow()Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBluetoothMsgShow:Z

    .line 525
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->hasEverPaired()Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->hasEverPaired:Z

    .line 528
    invoke-static {}, Lcom/valups/brengine/BREngine;->getInstance()Lcom/valups/brengine/BREngine;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    .line 529
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->incRefCount()I

    .line 530
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getEngineStandard()Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    move-result-object v3

    iput-object v3, v2, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 531
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "\t pref: jcfg standard=%s"

    new-array v4, v7, [Ljava/lang/Object;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    iget-object v5, v5, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 533
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2, p0}, Lcom/valups/brengine/BREngine;->create(Landroid/content/Context;)V

    .line 534
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "#### BRENGINE-CREATE() ####"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 536
    const-string v2, "pref_satip"

    invoke-virtual {p0, v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "pref_key_satip_index"

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedSatelliteIndex:I

    .line 538
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->getEngineNativeVersion()Ljava/lang/String;

    move-result-object v0

    .line 539
    .local v0, "engineNativeVersion":Ljava/lang/String;
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->getLastToken([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engineNativeVersion:Ljava/lang/String;

    .line 541
    const-string v2, "@@@@@ ENV"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 543
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->getPlayerVersion()Ljava/lang/String;

    move-result-object v1

    .line 544
    .local v1, "playerVersion":Ljava/lang/String;
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->getLastToken([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->playerVersion:Ljava/lang/String;

    .line 546
    invoke-static {p0}, Lkr/co/icube/baristar/util/BNResourceManager;->setContext(Landroid/content/Context;)V

    .line 547
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "resouce manager init"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 549
    const-string v2, "wifi"

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiManager:Landroid/net/wifi/WifiManager;

    .line 554
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;

    invoke-direct {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->phoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 591
    const-string v2, "phone"

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->telephonyManager:Landroid/telephony/TelephonyManager;

    .line 592
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->telephonyVolumeControlOn()V

    .line 594
    return-void
.end method

.method public initData()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 632
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "[%s]"

    new-array v4, v7, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 634
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScanFlag()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 636
    const-string v2, "DEBUG"

    const-string v3, "Rollback! cause the app was terminated while channel scanning"

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 637
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2}, Lcom/valups/brengine/BREngine;->rollbackDataStorage()Z

    .line 668
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->reloadData()V

    .line 670
    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanFlag(Z)V

    .line 673
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getCurrentChIndex()I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    .line 674
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getSelectedPlayType()I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    .line 675
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getCurrentFlIndex()I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentFlIndex:I

    .line 676
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->isHdChannelMsgShow()Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHdChannelMsgShow:Z

    .line 677
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->isAutoRotate()Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAutoRotate:Z

    .line 678
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->isBackgroundPlayMode()Z

    move-result v2

    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBackgroundPlayMode:Z

    .line 679
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getSelectedCountryCode()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    .line 681
    const-string v2, "pref_appdelegate"

    invoke-virtual {p0, v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 682
    .local v1, "pref":Landroid/content/SharedPreferences;
    const-string v2, "pref_key_previous_country_code"

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousSelectedCountryCode:Ljava/lang/String;

    .line 683
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "pref_key_previous_country_code"

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousSelectedCountryCode:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 685
    const-string v2, "DEBUG"

    const-string v3, "previousSelectedCountryCode:%s"

    new-array v4, v7, [Ljava/lang/Object;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousSelectedCountryCode:Ljava/lang/String;

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 688
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    .line 689
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "In initData, selectedTabType = %d"

    new-array v4, v7, [Ljava/lang/Object;

    iget v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 691
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 692
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain:Z

    .line 693
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlayMode:Z

    .line 696
    :cond_1
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    if-gez v2, :cond_3

    .line 715
    :cond_2
    :goto_0
    return-void

    .line 701
    :cond_3
    :try_start_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_2

    .line 702
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "In initData, Call getChannelList"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 703
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_2

    .line 714
    :goto_1
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    goto :goto_0

    .line 709
    :catch_0
    move-exception v0

    .line 710
    .local v0, "e":Ljava/lang/Exception;
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "channelList is null."

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 711
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1
.end method

.method public initPlayer(Lcom/valups/brengine/BREngine;)V
    .locals 3
    .param p1, "brEngine"    # Lcom/valups/brengine/BREngine;

    .prologue
    const/4 v2, 0x1

    .line 597
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    const v1, 0xa8c00

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setEpgSaveTerm(I)I

    .line 599
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v2}, Lcom/valups/brengine/BREngine;->setAACSupport(Z)I

    .line 600
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v2}, Lcom/valups/brengine/BREngine;->setH264Support(Z)I

    .line 603
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v2}, Lcom/valups/brengine/BREngine;->setAC3Support(Z)I

    .line 604
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setVideoResolutionLimitConfig(I)I

    .line 606
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v2}, Lcom/valups/brengine/BREngine;->setEnableSnapShot(Z)I

    .line 607
    return-void
.end method

.method public initializeRecordFileInfo(Ljava/io/File;Ljava/lang/String;)V
    .locals 1
    .param p1, "fileLocation"    # Ljava/io/File;
    .param p2, "metadataFilename"    # Ljava/lang/String;

    .prologue
    .line 1213
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileOnlyMode:Z

    .line 1214
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    .line 1216
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    .line 1217
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordingMetadataFilename:Ljava/lang/String;

    .line 1220
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1221
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileLocation:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 1223
    :cond_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->loadRecordFileList()V

    .line 1224
    return-void
.end method

.method public isAirPlaymode()Z
    .locals 1

    .prologue
    .line 1348
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlayMode:Z

    return v0
.end method

.method public isBluetoothMsgShow()Z
    .locals 1

    .prologue
    .line 1141
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBluetoothMsgShow:Z

    return v0
.end method

.method public isCaptionEnable()Z
    .locals 1

    .prologue
    .line 247
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isCaptionEnable:Z

    return v0
.end method

.method public isDVBT2LogoDisplayMode()Z
    .locals 1

    .prologue
    .line 1124
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDVBT2LogoDisplayMode:Z

    return v0
.end method

.method public isDeviceNotconnect()Z
    .locals 1

    .prologue
    .line 1128
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDeviceNotconnect:Z

    return v0
.end method

.method public isEditMode()Z
    .locals 1

    .prologue
    .line 146
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->editMode:Z

    return v0
.end method

.method public isEpgBack()Z
    .locals 1

    .prologue
    .line 1047
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack:Z

    return v0
.end method

.method public isExternalMetadata()Z
    .locals 1

    .prologue
    .line 1119
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isExternalMetadata:Z

    return v0
.end method

.method public isHdChannelMsgShow()Z
    .locals 1

    .prologue
    .line 1160
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHdChannelMsgShow:Z

    return v0
.end method

.method public isHomeNetworkModeSupportDevice()Z
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 2372
    const-string v2, "DEBUG"

    const-string v3, "platform id : %d"

    new-array v4, v1, [Ljava/lang/Object;

    iget v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2373
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    const/16 v3, 0x136

    if-eq v2, v3, :cond_0

    .line 2374
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    const/16 v3, 0x134

    if-eq v2, v3, :cond_0

    .line 2375
    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->platformId:I

    const/16 v3, 0x138

    if-eq v2, v3, :cond_0

    .line 2373
    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public isIplugDevice()Z
    .locals 1

    .prologue
    .line 1356
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice:Z

    return v0
.end method

.method public isLargeScreen(Landroid/app/Activity;)Z
    .locals 6
    .param p1, "activity"    # Landroid/app/Activity;

    .prologue
    .line 2102
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "large_screen"

    const-string v4, "bool"

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    .line 2103
    .local v0, "ret":Z
    return v0
.end method

.method public isQASupport()Z
    .locals 1

    .prologue
    .line 1115
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isQASupport:Z

    return v0
.end method

.method public isRecodedFileOnly()Z
    .locals 1

    .prologue
    .line 1055
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recodedFileOnly:Z

    return v0
.end method

.method public isRecordFileOnlyMode()Z
    .locals 1

    .prologue
    .line 124
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileOnlyMode:Z

    return v0
.end method

.method public isSBMain()Z
    .locals 1

    .prologue
    .line 1103
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain:Z

    return v0
.end method

.method public isScanChannelActivityPopup()Z
    .locals 1

    .prologue
    .line 168
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->scanChannelActivityPopup:Z

    return v0
.end method

.method public isSwipeTune()Z
    .locals 1

    .prologue
    .line 234
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->swipeTune:Z

    return v0
.end method

.method public keepWifiOff()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 507
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    new-array v2, v5, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 509
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_0

    .line 510
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "[%s] wifiLock=%s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 512
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    .line 513
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    .line 515
    :cond_0
    return-void
.end method

.method public keepWifiOn()V
    .locals 6

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 494
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "[%s]"

    new-array v2, v5, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 496
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-nez v0, :cond_1

    .line 497
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiManager:Landroid/net/wifi/WifiManager;

    const-string v1, "TivizenWifi"

    invoke-virtual {v0, v5, v1}, Landroid/net/wifi/WifiManager;->createWifiLock(ILjava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    .line 498
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_0

    .line 499
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    .line 502
    :cond_0
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "[%s] wifiLock=%s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 504
    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 336
    invoke-super {p0}, Lkr/co/icube/baristar/BNAppDelegate;->onCreate()V

    .line 338
    const/4 v0, 0x0

    .line 340
    .local v0, "flag":Z
    const-string v1, "DEBUG"

    const-string v2, "Kill checker!! %d"

    new-array v3, v7, [Ljava/lang/Object;

    sget v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->killChecker:I

    add-int/lit8 v5, v4, 0x1

    sput v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->killChecker:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 351
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->CONFIGURATION_DIR_PATH:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "hasAppLog.txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 352
    const/4 v0, 0x1

    .line 356
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->CONFIGURATION_DIR_PATH:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "hasFileMode.txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 357
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "MODE: FILE MODE"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 358
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->switchToFileMode()V

    .line 364
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->CONFIGURATION_DIR_PATH:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "hasSignal.txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 365
    iput-boolean v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isQASupport:Z

    .line 368
    :cond_2
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->CONFIGURATION_DIR_PATH:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "externalMetaData.txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 369
    iput-boolean v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isExternalMetadata:Z

    .line 372
    :cond_3
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->CONFIGURATION_DIR_PATH:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "useDVBT2Logo.txt"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 374
    iput-boolean v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDVBT2LogoDisplayMode:Z

    .line 377
    :cond_4
    invoke-static {v0}, Lkr/co/icube/baristar/util/BNLogger;->setUseErrorLog(Z)V

    .line 378
    invoke-static {v0}, Lkr/co/icube/baristar/util/BNLogger;->setUseInfoLog(Z)V

    .line 379
    invoke-static {v0}, Lkr/co/icube/baristar/util/BNLogger;->setUseTraceLog(Z)V

    .line 380
    invoke-static {v0}, Lkr/co/icube/baristar/util/BNLogger;->setUseWarnLog(Z)V

    .line 382
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, " "

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 383
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, " "

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 384
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, " "

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 385
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 386
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 387
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 388
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#                                                                       #"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 389
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#                           APPLICATION START                           #"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 390
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#                                                                       #"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 391
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 392
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 393
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#--#"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 394
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, " "

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 395
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, " "

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 396
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, " "

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 398
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->init()V

    .line 401
    return-void

    .line 359
    :cond_5
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_USB:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v1, v2, :cond_1

    .line 360
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "MODE: DVBT_USB_GLAD_GM"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 361
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;->DVBT_USB_GLAD_GM:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->setUnitType(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_TYPE;)V

    goto/16 :goto_0
.end method

.method public printListDebug(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "title"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 892
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    return-void
.end method

.method public registerEngineEventHandler(Landroid/os/Handler;)V
    .locals 3
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 724
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "#### BRENGINE-SET_EVENT_HANDLER() ####"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 725
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, p1}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 726
    return-void
.end method

.method public reloadData()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 610
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "[%s]"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    new-instance v6, Ljava/lang/Throwable;

    invoke-direct {v6}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v6}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v6

    aget-object v6, v6, v7

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 613
    const/4 v2, 0x0

    .line 614
    .local v2, "retryCount":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    .line 615
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    if-eqz v3, :cond_3

    .line 617
    :cond_0
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "retrieve channel list: retry count="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v5, v7, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 619
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->getChannelMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    move-result-object v0

    .line 620
    .local v0, "channelMode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->retrieveChannelList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;)Ljava/util/List;

    move-result-object v1

    .line 621
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    if-eqz v1, :cond_1

    .line 622
    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    .line 623
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 624
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x3

    .line 616
    if-lt v2, v3, :cond_0

    .line 626
    :cond_2
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->createChannelList()V

    .line 628
    .end local v0    # "channelMode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    :cond_3
    return-void
.end method

.method public restoreSelectedCountryCode()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1203
    const-string v1, "pref_appdelegate"

    invoke-virtual {p0, v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "pref_key_previous_country_code"

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1205
    .local v0, "previousCountryCode":Ljava/lang/String;
    invoke-virtual {p0, v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedCountryCode(Ljava/lang/String;Z)V

    .line 1206
    return-void
.end method

.method public restoreSelectedTransponderIndex()V
    .locals 2

    .prologue
    .line 2367
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getPreviousTransponderIndex()I

    move-result v0

    .line 2368
    .local v0, "previousTransponderIndex":I
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTransponderIndex(IZ)V

    .line 2369
    return-void
.end method

.method public retrieveChannelList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;)Ljava/util/List;
    .locals 8
    .param p1, "channelMode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;",
            ")",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v7, 0x0

    .line 1568
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1570
    .local v1, "listData":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;->AUTO:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference$ChannelModeType;

    if-ne p1, v4, :cond_6

    .line 1571
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v5, "trying retrieve channel list from engine"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1573
    new-instance v2, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v2}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 1574
    .local v2, "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getChannelListStandard()I

    move-result v4

    iput v4, v2, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 1575
    const/16 v4, 0xa

    iput v4, v2, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 1577
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v2}, Lcom/valups/brengine/BREngine;->getChannelListFirst(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1578
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v5, "error during getChannListFirst(). keep previous channel list"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, v3

    .line 1620
    .end local v1    # "listData":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .end local v2    # "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    :cond_0
    :goto_0
    return-object v1

    .line 1583
    .restart local v1    # "listData":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    .restart local v2    # "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    :cond_1
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v2}, Lcom/valups/brengine/BREngine;->getChannelListNext(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 1584
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v5, "error during getChannelListNext(). keep previous channel list"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1585
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v2}, Lcom/valups/brengine/BREngine;->getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-object v1, v3

    .line 1587
    goto :goto_0

    .line 1582
    :cond_2
    iget v4, v2, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->remain:I

    if-nez v4, :cond_1

    .line 1591
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v2}, Lcom/valups/brengine/BREngine;->getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 1592
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v5, "error during getChannelListEnd(). keep previous channel list"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, v3

    .line 1593
    goto :goto_0

    .line 1596
    :cond_3
    invoke-virtual {v2}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v2}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-gtz v4, :cond_5

    .line 1597
    :cond_4
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v5, "retrieved channel list was empty. keep previous channels."

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, v3

    .line 1598
    goto :goto_0

    .line 1603
    :cond_5
    invoke-virtual {v2}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_7

    .line 1607
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "total %d channels founded from engine"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1614
    .end local v2    # "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    :cond_6
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    if-eqz v3, :cond_0

    .line 1615
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 1616
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "Retrieve EPG: Call retrieveAll"

    new-array v5, v7, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1617
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->retrieveEpgProgramListAll()Z

    goto/16 :goto_0

    .line 1603
    .restart local v2    # "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    .line 1604
    .local v0, "channelInfo":Lcom/valups/brengine/channellist/T1ChannelInfo;
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-direct {v4, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;-><init>(Lcom/valups/brengine/channellist/T1ChannelInfo;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1
.end method

.method public retrieveEpgProgramList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)Z
    .locals 5
    .param p1, "ch"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .prologue
    const/4 v2, 0x0

    .line 1723
    if-nez p1, :cond_1

    .line 1724
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "channel is null."

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1759
    :cond_0
    :goto_0
    return v2

    .line 1728
    :cond_1
    new-instance v1, Lcom/valups/brengine/epg/T1EpgListRetriever;

    invoke-direct {v1}, Lcom/valups/brengine/epg/T1EpgListRetriever;-><init>()V

    .line 1729
    .local v1, "listRetriever":Lcom/valups/brengine/epg/T1EpgListRetriever;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getChannelListStandard()I

    move-result v3

    iput v3, v1, Lcom/valups/brengine/epg/T1EpgListRetriever;->standard:I

    .line 1730
    const/16 v3, 0x32

    iput v3, v1, Lcom/valups/brengine/epg/T1EpgListRetriever;->count:I

    .line 1731
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lcom/valups/brengine/BREngine;->getEpgListFirst(Ljava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1732
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "@@ Error during getEpgListNext(). clear program list"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1733
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->clearEpgProgramList()V

    goto :goto_0

    .line 1739
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3, v1}, Lcom/valups/brengine/BREngine;->getEpgListNext(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1740
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "@@ Error during getEpgListNext(). keep previous program list"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1741
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3, v1}, Lcom/valups/brengine/BREngine;->getEpgListEnd(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    goto :goto_0

    .line 1737
    :cond_3
    iget v3, v1, Lcom/valups/brengine/epg/T1EpgListRetriever;->remain:I

    if-nez v3, :cond_2

    .line 1746
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3, v1}, Lcom/valups/brengine/BREngine;->getEpgListEnd(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1747
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v4, "@@ Error during getEpgListEnd(). keep previous program list"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1751
    :cond_4
    invoke-virtual {v1}, Lcom/valups/brengine/epg/T1EpgListRetriever;->getEventList()Ljava/util/List;

    move-result-object v0

    .line 1753
    .local v0, "listData":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 1757
    invoke-virtual {p1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->setEpgProgramList(Ljava/util/List;)V

    .line 1759
    const/4 v2, 0x1

    goto :goto_0
.end method

.method public retrieveEpgProgramListAll()Z
    .locals 2

    .prologue
    .line 1624
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1652
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1654
    const/4 v1, 0x1

    return v1
.end method

.method public retrieveEpgProgramListByService(I)Z
    .locals 8
    .param p1, "serviceId"    # I

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 1659
    if-gez p1, :cond_0

    .line 1674
    :goto_0
    return v1

    .line 1662
    :cond_0
    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-nez v3, :cond_1

    .line 1663
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "AAA: air time was not detected. skip EPG retrieving"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1667
    :cond_1
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelByService(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    .line 1669
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-eqz v0, :cond_2

    .line 1670
    const-string v3, "DEBUG"

    const-string v4, "SERVICE ID:%d / name:%s"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v2

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1671
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->retrieveEpgProgramList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)Z

    :cond_2
    move v1, v2

    .line 1674
    goto :goto_0
.end method

.method public saveChannelListToEngine(Z)V
    .locals 9
    .param p1, "updateSeuqneceNumberFromOrderTemp"    # Z

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 1488
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_1

    .line 1522
    :cond_0
    :goto_0
    return-void

    .line 1499
    :cond_1
    if-eqz p1, :cond_2

    .line 1500
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1506
    :cond_2
    new-instance v1, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v1}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 1507
    .local v1, "t1ChList":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getChannelListStandard()I

    move-result v2

    iput v2, v1, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 1509
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1517
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iput v2, v1, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 1519
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v2, v8, v1}, Lcom/valups/brengine/BREngine;->setChannelList(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1520
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "Fail to save channel list to BREngine"

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1500
    .end local v1    # "t1ChList":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1501
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v3

    iget v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->orderTemp:I

    iput v4, v3, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    goto :goto_1

    .line 1509
    .end local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .restart local v1    # "t1ChList":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1510
    .restart local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-static {}, Ljava/lang/Thread;->yield()V

    .line 1511
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden()Z

    move-result v3

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->setHidden(Z)V

    .line 1512
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->addChannelInfo(Lcom/valups/brengine/channellist/T1ChannelInfo;)Z

    .line 1514
    const-string v3, "CHANNEL"

    const-string v4, "%s, %d from saveChannelListToEngine()"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v6

    iget v6, v6, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2
.end method

.method public saveRecordFileList()V
    .locals 10

    .prologue
    .line 1763
    const/4 v1, 0x0

    .line 1764
    .local v1, "fileOutStream":Ljava/io/FileOutputStream;
    const/4 v3, 0x0

    .line 1767
    .local v3, "objOutStream":Ljava/io/ObjectOutputStream;
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingMetadataFilepath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1768
    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .local v2, "fileOutStream":Ljava/io/FileOutputStream;
    :try_start_1
    new-instance v4, Ljava/io/ObjectOutputStream;

    invoke-direct {v4, v2}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_7
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1769
    .end local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    .local v4, "objOutStream":Ljava/io/ObjectOutputStream;
    :try_start_2
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    invoke-virtual {v4, v5}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_8
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1774
    if-eqz v4, :cond_0

    .line 1776
    :try_start_3
    invoke-virtual {v4}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_6

    .line 1780
    :cond_0
    :goto_0
    if-eqz v2, :cond_5

    .line 1782
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-object v3, v4

    .end local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    move-object v1, v2

    .line 1786
    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    :cond_1
    :goto_1
    return-void

    .line 1770
    :catch_0
    move-exception v0

    .line 1771
    .local v0, "e":Ljava/lang/Exception;
    :goto_2
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1772
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v6, "Exception catched during saving recording metadata - %s"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1774
    if-eqz v3, :cond_2

    .line 1776
    :try_start_6
    invoke-virtual {v3}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    .line 1780
    :cond_2
    :goto_3
    if-eqz v1, :cond_1

    .line 1782
    :try_start_7
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_1

    .line 1783
    :catch_1
    move-exception v5

    goto :goto_1

    .line 1773
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_0
    move-exception v5

    .line 1774
    :goto_4
    if-eqz v3, :cond_3

    .line 1776
    :try_start_8
    invoke-virtual {v3}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    .line 1780
    :cond_3
    :goto_5
    if-eqz v1, :cond_4

    .line 1782
    :try_start_9
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5

    .line 1785
    :cond_4
    :goto_6
    throw v5

    .line 1783
    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .end local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    :catch_2
    move-exception v5

    move-object v3, v4

    .end local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    move-object v1, v2

    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    goto :goto_1

    .line 1777
    .restart local v0    # "e":Ljava/lang/Exception;
    :catch_3
    move-exception v5

    goto :goto_3

    .end local v0    # "e":Ljava/lang/Exception;
    :catch_4
    move-exception v6

    goto :goto_5

    .line 1783
    :catch_5
    move-exception v6

    goto :goto_6

    .line 1777
    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .end local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    :catch_6
    move-exception v5

    goto :goto_0

    .line 1773
    .end local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    :catchall_1
    move-exception v5

    move-object v1, v2

    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    goto :goto_4

    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .end local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    :catchall_2
    move-exception v5

    move-object v3, v4

    .end local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    move-object v1, v2

    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    goto :goto_4

    .line 1770
    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    :catch_7
    move-exception v0

    move-object v1, v2

    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    goto :goto_2

    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .end local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    :catch_8
    move-exception v0

    move-object v3, v4

    .end local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    move-object v1, v2

    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    goto :goto_2

    .end local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    .end local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    :cond_5
    move-object v3, v4

    .end local v4    # "objOutStream":Ljava/io/ObjectOutputStream;
    .restart local v3    # "objOutStream":Ljava/io/ObjectOutputStream;
    move-object v1, v2

    .end local v2    # "fileOutStream":Ljava/io/FileOutputStream;
    .restart local v1    # "fileOutStream":Ljava/io/FileOutputStream;
    goto :goto_1
.end method

.method public setAirPlaymode(Z)V
    .locals 0
    .param p1, "isAirPlayMode"    # Z

    .prologue
    .line 1344
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlayMode:Z

    .line 1345
    return-void
.end method

.method public setAutoRotate(Z)V
    .locals 1
    .param p1, "bAutoRotate"    # Z

    .prologue
    .line 1164
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setAutoRotate(Z)V

    .line 1165
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAutoRotate:Z

    .line 1166
    return-void
.end method

.method public setBackgroundPlayMode(Z)V
    .locals 1
    .param p1, "bBackgroundPlayMode"    # Z

    .prologue
    .line 1174
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setBackgroundPlayMode(Z)V

    .line 1175
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBackgroundPlayMode:Z

    .line 1176
    return-void
.end method

.method public setCurrentChInfo(I)V
    .locals 8
    .param p1, "chIndex"    # I

    .prologue
    const/4 v7, 0x0

    const/4 v6, -0x1

    .line 1306
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "Current channel index = %d"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1308
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    .line 1311
    :try_start_0
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    if-ne v1, v6, :cond_1

    .line 1312
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChannel(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1331
    :cond_0
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setCurrentChIndex(I)V

    .line 1332
    return-void

    .line 1314
    :cond_1
    :try_start_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 1317
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChannel(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 1326
    :catch_0
    move-exception v0

    .line 1327
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1328
    invoke-virtual {p0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChannel(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V

    .line 1329
    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    goto :goto_0
.end method

.method public setCurrentChannel(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V
    .locals 0
    .param p1, "ch"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .prologue
    .line 1184
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChannel:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1185
    return-void
.end method

.method public setCurrentChannelListCheckIndex(I)V
    .locals 0
    .param p1, "currentChannelListCheckIndex"    # I

    .prologue
    .line 190
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChannelListCheckIndex:I

    .line 191
    return-void
.end method

.method public setCurrentEpgProgram(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V
    .locals 2
    .param p1, "epgProgram"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .prologue
    .line 1392
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    .line 1393
    .local v0, "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-eqz v0, :cond_0

    .line 1394
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v1

    .line 1395
    .local v1, "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    invoke-virtual {v1, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    .line 1397
    .end local v1    # "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    :cond_0
    return-void
.end method

.method public setCurrentFlIndex(I)V
    .locals 2
    .param p1, "flIndex"    # I

    .prologue
    .line 1335
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentFlIndex:I

    .line 1336
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentFlIndex:I

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setCurrentFlIndex(I)V

    .line 1337
    return-void
.end method

.method public setDevicePassword(Ljava/lang/String;)V
    .locals 1
    .param p1, "devicePassword"    # Ljava/lang/String;

    .prologue
    .line 752
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setDevicePassword(Ljava/lang/String;)V

    .line 753
    return-void
.end method

.method public setEditMode(Z)V
    .locals 1
    .param p1, "val"    # Z

    .prologue
    .line 158
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->editMode:Z

    .line 160
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

    invoke-interface {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;->onEditModeChanged()V

    .line 163
    :cond_0
    return-void
.end method

.method public setEngineDumpTsPath()V
    .locals 4

    .prologue
    .line 1227
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "TivizenDump"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1228
    .local v0, "engineLogFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1229
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1230
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/valups/brengine/BREngine;->setDumpTsPath(Ljava/lang/String;)Z

    .line 1235
    :cond_0
    :goto_0
    return-void

    .line 1233
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/valups/brengine/BREngine;->setDumpTsPath(Ljava/lang/String;)Z

    goto :goto_0
.end method

.method public setFileList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;)V
    .locals 0
    .param p1, "recordFileList"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    .prologue
    .line 771
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileList:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    .line 772
    return-void
.end method

.method public setFilePlayStatus(I)V
    .locals 0
    .param p1, "val"    # I

    .prologue
    .line 258
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->filePlayStatus:I

    .line 259
    return-void
.end method

.method public setHasEverPaired(Z)V
    .locals 1
    .param p1, "hasEverPaired"    # Z

    .prologue
    .line 1146
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setHasEverPaired(Z)V

    .line 1147
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->hasEverPaired:Z

    .line 1148
    return-void
.end method

.method public setHdChannelInfoToEngine()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 1529
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_1

    .line 1564
    :cond_0
    :goto_0
    return-void

    .line 1532
    :cond_1
    new-instance v3, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v3}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 1533
    .local v3, "t1ChList":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getChannelListStandard()I

    move-result v4

    iput v4, v3, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 1536
    const/4 v2, 0x0

    .line 1537
    .local v2, "nChIndex":I
    const/4 v1, 0x0

    .line 1538
    .local v1, "channelKey":Ljava/lang/String;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->videoChannelList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 1548
    :goto_2
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_4

    .line 1559
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->channelList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v3, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 1561
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v6, v3}, Lcom/valups/brengine/BREngine;->setChannelList(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1562
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v5, "Fail to save channel list to BREngine"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1538
    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1539
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-static {}, Ljava/lang/Thread;->yield()V

    .line 1540
    iget v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->currentChIndex:I

    if-ne v2, v5, :cond_3

    .line 1541
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1542
    goto :goto_2

    .line 1544
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1548
    .end local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1549
    .restart local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-static {}, Ljava/lang/Thread;->yield()V

    .line 1550
    if-eqz v1, :cond_5

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 1551
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isHdChannel()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1553
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->setHdChannel(Z)V

    .line 1555
    :cond_5
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->addChannelInfo(Lcom/valups/brengine/channellist/T1ChannelInfo;)Z

    .line 1556
    add-int/lit8 v2, v2, 0x1

    goto :goto_3
.end method

.method public setIsBluetoothShow(Z)V
    .locals 1
    .param p1, "isBluetoothMsgShow"    # Z

    .prologue
    .line 1136
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setBluetoothMsgShow(Z)V

    .line 1137
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isBluetoothMsgShow:Z

    .line 1138
    return-void
.end method

.method public setIsCaptionEnable(Z)V
    .locals 0
    .param p1, "isCaptionEnable"    # Z

    .prologue
    .line 244
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isCaptionEnable:Z

    .line 245
    return-void
.end method

.method public setIsDeviceNotconnect(Z)V
    .locals 0
    .param p1, "isDeviceNotconnect"    # Z

    .prologue
    .line 1132
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDeviceNotconnect:Z

    .line 1133
    return-void
.end method

.method public setIsEpgBack(Z)V
    .locals 0
    .param p1, "isEpgBack"    # Z

    .prologue
    .line 1043
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack:Z

    .line 1044
    return-void
.end method

.method public setIsHdChannelShow(Z)V
    .locals 1
    .param p1, "isHdChannelMsgShow"    # Z

    .prologue
    .line 1155
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setHdChannelMsgShow(Z)V

    .line 1156
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHdChannelMsgShow:Z

    .line 1157
    return-void
.end method

.method public setIsIplugDevice(Z)V
    .locals 0
    .param p1, "isIplugDevice"    # Z

    .prologue
    .line 1352
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice:Z

    .line 1353
    return-void
.end method

.method public setIsMeron(Z)V
    .locals 3
    .param p1, "val"    # Z

    .prologue
    .line 183
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Set IsMeron to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 184
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->bIsMeron:Z

    .line 185
    return-void
.end method

.method public setIsSBMain(Z)V
    .locals 2
    .param p1, "isSBMain"    # Z

    .prologue
    .line 1107
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain:Z

    .line 1109
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

    if-eqz v0, :cond_0

    .line 1110
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->uiEventHandler:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$UIEventHandler;->onEngineModeChanged(I)V

    .line 1112
    :cond_0
    return-void

    .line 1110
    :cond_1
    const/4 v0, 0x2

    goto :goto_0
.end method

.method public setLastDeviceSSID(Ljava/lang/String;)V
    .locals 1
    .param p1, "wifiDeviceSSID"    # Ljava/lang/String;

    .prologue
    .line 744
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setLastDeviceSSID(Ljava/lang/String;)V

    .line 745
    return-void
.end method

.method public setPlayMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;)V
    .locals 0
    .param p1, "playMode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    .prologue
    .line 761
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->playMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PlayMode;

    .line 762
    return-void
.end method

.method public setPreviousCS(Ljava/lang/String;)V
    .locals 0
    .param p1, "previousCS"    # Ljava/lang/String;

    .prologue
    .line 1360
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousCS:Ljava/lang/String;

    .line 1361
    return-void
.end method

.method public setPreviousSatelliteIndex(I)V
    .locals 0
    .param p1, "previousSatelliteIndex"    # I

    .prologue
    .line 2322
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousSatelliteIndex:I

    .line 2323
    return-void
.end method

.method public setPreviousTransponderIndex(I)V
    .locals 3
    .param p1, "previousDVBCIndex"    # I

    .prologue
    .line 2342
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousTransponderIndex:I

    .line 2343
    const-string v1, "pref_dvbc"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2344
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "pref_key_previous_dvbc_index"

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->previousTransponderIndex:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 2345
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2346
    return-void
.end method

.method public setRecodedFileOnly(Z)V
    .locals 0
    .param p1, "recodedFileOnly"    # Z

    .prologue
    .line 1051
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recodedFileOnly:Z

    .line 1052
    return-void
.end method

.method public setRecordFileOnlyMode(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 128
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->recordFileOnlyMode:Z

    .line 129
    return-void
.end method

.method public setScanChannelActivityPopup(Z)V
    .locals 0
    .param p1, "val"    # Z

    .prologue
    .line 172
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->scanChannelActivityPopup:Z

    .line 173
    return-void
.end method

.method public setScanFlag(Z)V
    .locals 2
    .param p1, "flag"    # Z

    .prologue
    .line 2392
    const-string v0, "pref_appdelegate"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pref_key_scan_flag"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2393
    return-void
.end method

.method public setScreenOrientation(I)V
    .locals 0
    .param p1, "screenOrientation"    # I

    .prologue
    .line 138
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->screenOrientation:I

    .line 139
    return-void
.end method

.method public setSelectedCountryCode(Ljava/lang/String;Z)V
    .locals 3
    .param p1, "countryCode"    # Ljava/lang/String;
    .param p2, "saveToPrevious"    # Z

    .prologue
    .line 1189
    if-eqz p2, :cond_0

    .line 1190
    const-string v1, "pref_appdelegate"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1191
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "pref_key_previous_country_code"

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1192
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1195
    .end local v0    # "editor":Landroid/content/SharedPreferences$Editor;
    :cond_0
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    .line 1197
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedCountryCode:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setSelectedCountryCode(Ljava/lang/String;)V

    .line 1199
    invoke-static {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/CountryChannelListInfo;->setSelectedCountryCode(Ljava/lang/String;)V

    .line 1200
    return-void
.end method

.method public setSelectedPlayType(I)V
    .locals 1
    .param p1, "selectedPlayType"    # I

    .prologue
    .line 1034
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->preference:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TvnbPreference;->setSelectedPlayType(I)V

    .line 1035
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedPlayType:I

    .line 1036
    return-void
.end method

.method public setSelectedSatelliteIndex(I)V
    .locals 3
    .param p1, "selectedSatelliteIndex"    # I

    .prologue
    .line 2330
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedSatelliteIndex:I

    .line 2331
    const-string v1, "pref_satip"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2332
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "pref_key_satip_index"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 2333
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2334
    return-void
.end method

.method public setSelectedTabType(I)V
    .locals 0
    .param p1, "selectedTabType"    # I

    .prologue
    .line 1026
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTabType:I

    .line 1027
    return-void
.end method

.method public setSelectedTransponderIndex(IZ)V
    .locals 3
    .param p1, "selectedTransponderIndex"    # I
    .param p2, "saveToPrevious"    # Z

    .prologue
    .line 2354
    if-eqz p2, :cond_0

    .line 2356
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTransponderIndex:I

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setPreviousTransponderIndex(I)V

    .line 2359
    :cond_0
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->selectedTransponderIndex:I

    .line 2360
    const-string v1, "pref_dvbc"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2361
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "pref_key_dvbc_index"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 2362
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 2363
    return-void
.end method

.method public setSwipeTune(Z)V
    .locals 3
    .param p1, "val"    # Z

    .prologue
    .line 238
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setSwipeTune: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 239
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->swipeTune:Z

    .line 240
    return-void
.end method

.method public shouldFirmwareVisible()Z
    .locals 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2409
    const-string v2, "DEBUG"

    const-string v3, "Constants.getPackageId() : %s"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2410
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v2

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v2, v3, :cond_0

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isRecodedFileOnly()Z

    move-result v2

    if-nez v2, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public sortBySeqNo(Ljava/util/List;I)V
    .locals 17
    .param p2, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 896
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    const-string v12, "DEBUG"

    const-string v13, "sortBySeqNo! list size:%d/type:%d"

    const/4 v14, 0x2

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x1

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    invoke-static {v12, v13, v14}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 898
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    if-lez v12, :cond_1

    .line 900
    const/4 v2, 0x0

    .line 901
    .local v2, "LCNExists":Z
    const/4 v12, 0x1

    move/from16 v0, p2

    if-ne v0, v12, :cond_2

    .line 902
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_CHANNEL:Z

    .line 906
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_3

    .line 920
    :goto_1
    const-string v12, "ORIGINAL"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v12, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->printListDebug(Ljava/lang/String;Ljava/util/List;)V

    .line 922
    const/4 v12, 0x0

    move-object/from16 v0, p1

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v12

    iget v12, v12, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    if-lez v12, :cond_5

    .line 924
    const-string v12, "DEBUG"

    const-string v13, "sort by sequence number:sequence number is assigned"

    const/4 v14, 0x0

    new-array v14, v14, [Ljava/lang/Object;

    invoke-static {v12, v13, v14}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 928
    new-instance v12, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$5;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V

    move-object/from16 v0, p1

    invoke-static {v0, v12}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1023
    .end local v2    # "LCNExists":Z
    :cond_1
    :goto_2
    return-void

    .line 904
    .restart local v2    # "LCNExists":Z
    :cond_2
    const/4 v12, 0x0

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_RADIO:Z

    goto :goto_0

    .line 906
    :cond_3
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 910
    .local v4, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v13

    iget v13, v13, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    const v14, 0x1869f

    if-eq v13, v14, :cond_0

    .line 911
    const/4 v12, 0x1

    move/from16 v0, p2

    if-ne v0, v12, :cond_4

    .line 912
    const/4 v12, 0x1

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_CHANNEL:Z

    .line 915
    :goto_3
    const/4 v2, 0x1

    .line 916
    goto :goto_1

    .line 914
    :cond_4
    const/4 v12, 0x1

    move-object/from16 v0, p0

    iput-boolean v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->EXIST_LCN_RADIO:Z

    goto :goto_3

    .line 943
    .end local v4    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_5
    if-eqz v2, :cond_6

    .line 945
    const-string v12, "DEBUG"

    const-string v13, "sort by LCN"

    const/4 v14, 0x0

    new-array v14, v14, [Ljava/lang/Object;

    invoke-static {v12, v13, v14}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 948
    move-object/from16 v0, p0

    iget-object v12, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->LCN_NAME_SORT:Ljava/util/Comparator;

    move-object/from16 v0, p1

    invoke-static {v0, v12}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 949
    const-string v12, "LCN & Name SORT"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v12, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->printListDebug(Ljava/lang/String;Ljava/util/List;)V

    .line 954
    :cond_6
    const-string v12, "DEBUG"

    const-string v13, "Let channel down signal bad"

    const/4 v14, 0x0

    new-array v14, v14, [Ljava/lang/Object;

    invoke-static {v12, v13, v14}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 957
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 958
    .local v9, "lowPriorities":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_4
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    if-lt v5, v12, :cond_8

    .line 980
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v12

    if-lez v12, :cond_7

    .line 981
    move-object/from16 v0, p1

    invoke-interface {v0, v9}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 984
    :cond_7
    const-string v12, "Duplicated channel ordering"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v12, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->printListDebug(Ljava/lang/String;Ljava/util/List;)V

    .line 1016
    const-string v12, "DEBUG"

    const-string v13, "set sequence number"

    const/4 v14, 0x0

    new-array v14, v14, [Ljava/lang/Object;

    invoke-static {v12, v13, v14}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1018
    const/4 v5, 0x0

    :goto_5
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    if-lt v5, v12, :cond_c

    .line 1021
    const/4 v12, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveChannelListToEngine(Z)V

    goto/16 :goto_2

    .line 959
    :cond_8
    move-object/from16 v0, p1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 960
    .local v3, "baseChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v12

    iget v8, v12, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 961
    .local v8, "lcn":I
    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v10

    .line 963
    .local v10, "name":Ljava/lang/String;
    add-int/lit8 v6, v5, 0x1

    .local v6, "j":I
    :goto_6
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v12

    if-lt v6, v12, :cond_9

    .line 958
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 964
    :cond_9
    move-object/from16 v0, p1

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 965
    .local v11, "targetChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v12

    iget v12, v12, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    if-ne v12, v8, :cond_a

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_a

    .line 966
    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v12

    iget v12, v12, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v13

    iget v13, v13, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    if-le v12, v13, :cond_b

    .line 967
    move-object/from16 v0, p1

    invoke-interface {v0, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 968
    move-object/from16 v0, p1

    invoke-interface {v0, v5, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 969
    add-int/lit8 v7, v6, -0x1

    .end local v6    # "j":I
    .local v7, "j":I
    move-object/from16 v0, p1

    invoke-interface {v0, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 970
    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 971
    move-object v3, v11

    move v6, v7

    .line 963
    .end local v7    # "j":I
    .restart local v6    # "j":I
    :cond_a
    :goto_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 973
    :cond_b
    add-int/lit8 v7, v6, -0x1

    .end local v6    # "j":I
    .restart local v7    # "j":I
    move-object/from16 v0, p1

    invoke-interface {v0, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 974
    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v6, v7

    .end local v7    # "j":I
    .restart local v6    # "j":I
    goto :goto_7

    .line 1019
    .end local v3    # "baseChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v6    # "j":I
    .end local v8    # "lcn":I
    .end local v10    # "name":Ljava/lang/String;
    .end local v11    # "targetChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :cond_c
    move-object/from16 v0, p1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v12

    add-int/lit8 v13, v5, 0x1

    iput v13, v12, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 1018
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_5
.end method

.method public startTivizenService()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    .line 459
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v3, "[%s]"

    new-array v4, v6, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/Throwable;

    invoke-direct {v5}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    aget-object v5, v5, v7

    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v7

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 461
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v2

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v2, v3, :cond_0

    .line 462
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->keepWifiOn()V

    .line 465
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 466
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 469
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 470
    .local v1, "intentForBinding":Landroid/content/Intent;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->tivizenServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v1, v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 471
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isTivizenServiceBound:Z

    .line 473
    return-void
.end method

.method public stopTivizenService()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 476
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v2, "[%s]"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    new-instance v4, Ljava/lang/Throwable;

    invoke-direct {v4}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 478
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v1, v2, :cond_0

    .line 479
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->keepWifiOff()V

    .line 482
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 483
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->stopService(Landroid/content/Intent;)Z

    .line 486
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isTivizenServiceBound:Z

    if-eqz v1, :cond_1

    .line 487
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->tivizenServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->unbindService(Landroid/content/ServiceConnection;)V

    .line 488
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isTivizenServiceBound:Z

    .line 491
    :cond_1
    return-void
.end method

.method public telephonyVolumeControlOff()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 321
    const-string v0, "TelephonyControl"

    const-string v1, "call telephonyVolumeControlOff"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 324
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->telephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    .line 325
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->phoneStateListener:Landroid/telephony/PhoneStateListener;

    if-eqz v0, :cond_0

    .line 328
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->telephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->phoneStateListener:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v0, v1, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 331
    :cond_0
    return-void
.end method

.method public telephonyVolumeControlOn()V
    .locals 3

    .prologue
    .line 307
    const-string v0, "TelephonyControl"

    const-string v1, "call telephonyVolumeControlOn"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->telephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    .line 311
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->phoneStateListener:Landroid/telephony/PhoneStateListener;

    if-eqz v0, :cond_0

    .line 314
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->telephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->phoneStateListener:Landroid/telephony/PhoneStateListener;

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 317
    :cond_0
    return-void
.end method

.method public unregisterEngineEventHandler()V
    .locals 3

    .prologue
    .line 729
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->TAG:Ljava/lang/String;

    const-string v1, "#### BRENGINE-SET_EVENT_HANDLER(NULL) ####"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 730
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->engine:Lcom/valups/brengine/BREngine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->setEventHandler(Landroid/os/Handler;)V

    .line 731
    return-void
.end method
