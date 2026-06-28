.class public Lcom/valups/brengine/BREngine;
.super Ljava/lang/Object;
.source "BREngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/brengine/BREngine$DeviceFinder;,
        Lcom/valups/brengine/BREngine$JCFG_STANDARD;,
        Lcom/valups/brengine/BREngine$MutableBoolean;,
        Lcom/valups/brengine/BREngine$MutableInteger;
    }
.end annotation


# static fields
.field public static final AM_Both:I = 0x2

.field public static final AM_ISO639Code:I = 0x5

.field public static final AM_Main:I = 0x0

.field public static final AM_Mono:I = 0x3

.field public static final AM_Stereo:I = 0x4

.field public static final AM_Sub:I = 0x1

.field public static final BRE_GET_DEVICE_FINDER_DEVICE_IP_ADDRESS:I = 0x3fc

.field public static final BRE_GET_DEVICE_FINDER_DEVICE_NAME:I = 0x3fe

.field public static final BRE_GET_DEVICE_FINDER_DEVICE_PORTNUMBER:I = 0x3ff

.field public static final BRE_GET_DEVICE_FINDER_DEVICE_TYPE:I = 0x3fd

.field public static final BRE_GET_DEVICE_FINDER_IS_SEARCH_COMPLETED:I = 0x400

.field public static final BRE_GET_DEVICE_FINDER_SEARCHED_COUNT:I = 0x3fa

.field public static final BRE_GET_DVBC_INFO_VERSION:I = 0x401

.field public static final BRE_GET_DVBC_TRANSPONDER_COUNT:I = 0x402

.field public static final BRE_GET_DVBC_TRANSPONDER_FREQUENCY_COUNT:I = 0x405

.field public static final BRE_GET_DVBC_TRANSPONDER_NAME:I = 0x404

.field public static final BRE_GET_DVBS_INFO_VERSION:I = 0x3f2

.field public static final BRE_GET_DVBS_SATELLITE_COUNT:I = 0x3f3

.field public static final BRE_GET_DVBS_SATELLITE_FREQUENCY_COUNT:I = 0x3f6

.field public static final BRE_GET_DVBS_SATELLITE_NAME:I = 0x3f5

.field public static final BRE_GET_IS_SNAPSHOT_ENABLED:I = 0x3ed

.field public static final BRE_GET_NUM_OF_SCAN_CHANNEL:I = 0x3e8

.field public static final BRE_GET_SNAPSHOT_SCALE:I = 0x3f1

.field public static final BRE_GET_SNAPSHOT_WAIT_TIME:I = 0x3ef

.field public static final BRE_RET_FAIL:I = -0x1

.field public static final BRE_RET_INVALID_ENGINE:I = 0x0

.field public static final BRE_RET_SUCCESS:I = 0x1

.field public static final BRE_SET_DEVICE_FINDER_DEVICE_INDEX:I = 0x3fb

.field public static final BRE_SET_DEVICE_FINDER_OPTION:I = 0x3f8

.field public static final BRE_SET_DEVICE_FINDER_START:I = 0x3f9

.field public static final BRE_SET_DEVICE_FINDER_TIMEOUT:I = 0x3f7

.field public static final BRE_SET_DVBC_TRANSPONDER_INDEX:I = 0x403

.field public static final BRE_SET_DVBS_SATELLITE_INDEX:I = 0x3f4

.field public static final BRE_SET_ENABLE_SNAPSHOT:I = 0x3ec

.field public static final BRE_SET_ENABLE_SUBSCRIBE_MESSAGE:I = 0x3e9

.field public static final BRE_SET_RECEIVER_STOP:I = 0x3eb

.field public static final BRE_SET_RECEIVER_TUNE:I = 0x3ea

.field public static final BRE_SET_SNAPSHOT_SCALE:I = 0x3f0

.field public static final BRE_SET_SNAPSHOT_WAIT_TIME:I = 0x3ee

.field public static final BRE_SET_TEST_CODE_0:I = 0x7c6

.field public static final BRE_SET_TEST_CODE_1:I = 0x7c7

.field public static final BRE_SET_TEST_CODE_2:I = 0x7c8

.field public static final BRE_SET_TEST_CODE_3:I = 0x7c9

.field public static final BRE_SET_TEST_CODE_4:I = 0x7ca

.field public static final DEC_GET_AC_MEDIA_SOURCE:I = 0xfa9

.field public static final DEC_GET_BUFFERED_BYTES:I = 0xfa0

.field public static final DEC_GET_PES_BUFFERING_TIME:I = 0xfa8

.field public static final DEC_GET_SNAPSHOT_SCALE:I = 0xfa4

.field public static final DEC_GET_VIDEO_RESOLUTION_LIMIT:I = 0xfa6

.field public static final DEC_SET_AC_MAIN_ACTIVITY:I = 0xfaa

.field public static final DEC_SET_DBG_SKIP_DECODING:I = 0x1387

.field public static final DEC_SET_FORCE_OPENGL:I = 0xfa1

.field public static final DEC_SET_OVERSCAN:I = 0xfa2

.field public static final DEC_SET_PES_BUFFERING_TIME:I = 0xfa7

.field public static final DEC_SET_SNAPSHOT_SCALE:I = 0xfa3

.field public static final DEC_SET_VIDEO_RESOLUTION_LIMIT:I = 0xfa5

.field public static final DMX_GET_AVAILABLE_TS_BYTE:I = 0xbc0

.field public static final DMX_GET_IS_MULTI_SOUND_AVAILABLE:I = 0xbc6

.field public static final DMX_GET_MULTI_SOUND_LANG:I = 0xbc4

.field public static final DMX_GET_MULTI_SOUND_LANG_INFO:I = 0xbc7

.field public static final DMX_GET_PREFER_MULTI_SOUND_LANG:I = 0xbc8

.field public static final DMX_GET_TS_DATA:I = 0xbc1

.field public static final DMX_SET_AAC_SUPPORT:I = 0xbbc

.field public static final DMX_SET_AC3_SUPPORT:I = 0xbc3

.field public static final DMX_SET_ADD_PID_FOR_TS:I = 0xbbe

.field public static final DMX_SET_CONFIRM_MESSAGE:I = 0xbc2

.field public static final DMX_SET_DUMP_TS:I = 0xbb8

.field public static final DMX_SET_EPG_SAVE_TERM:I = 0xbb9

.field public static final DMX_SET_H264_SUPPORT:I = 0xbba

.field public static final DMX_SET_MULTI_SOUND_LANG:I = 0xbc5

.field public static final DMX_SET_PREFER_MULTI_SOUND_LANG:I = 0xbc9

.field public static final DMX_SET_SERVICE_TYPE:I = 0xbbd

.field public static final DMX_SET_SET_ALL_PSI_INFO:I = 0xbbb

.field public static final DMX_SET_SUB_PID_FOR_TS:I = 0xbbf

.field static final EngineJarVersion:Ljava/lang/String; = "BREngineJar 1.3.12"

.field public static final RCV_GET_AUTOSHUTDOWNTIME:I = 0x7db

.field public static final RCV_GET_BATTERY_IS_CHARGING:I = 0x7d9

.field public static final RCV_GET_BATTERY_LEVEL:I = 0x7d6

.field public static final RCV_GET_BATTERY_USE_EXTERNAL:I = 0x7d7

.field public static final RCV_GET_BUFFERED_BYTES:I = 0x7dd

.field public static final RCV_GET_CAS_COMPONENT_VERSION:I = 0x7e5

.field public static final RCV_GET_CAS_ECM_PID:I = 0x7f5

.field public static final RCV_GET_CAS_ECM_PID_NUMBER:I = 0x7f4

.field public static final RCV_GET_CAS_ECM_SERVICE:I = 0x7e3

.field public static final RCV_GET_CAS_EMM_PID:I = 0x7f3

.field public static final RCV_GET_CAS_EMM_PID_NUMBER:I = 0x7f2

.field public static final RCV_GET_CAS_EMM_SERVICE:I = 0x7e2

.field public static final RCV_GET_CAS_PRODUCT_INFO:I = 0x7e4

.field public static final RCV_GET_CAS_SERIAL_NUMBER:I = 0x7f1

.field public static final RCV_GET_CAS_STATUS:I = 0x7e1

.field public static final RCV_GET_CAS_SYSTEM_NAME:I = 0x7e0

.field public static final RCV_GET_CLIENT_PLATFORM:I = 0x7ed

.field public static final RCV_GET_FACTORY_SSID:I = 0x7eb

.field public static final RCV_GET_FACTORY_SSID_S:I = 0x7ec

.field public static final RCV_GET_FIRMWARE_VERSION:I = 0x7d3

.field public static final RCV_GET_GATEWAY_USE:I = 0x7e8

.field public static final RCV_GET_HARDWARE_VERSION:I = 0x7d4

.field public static final RCV_GET_HAS_BATTERY:I = 0x7d5

.field public static final RCV_GET_HOME_NETWORK_MODE:I = 0x7f9

.field public static final RCV_GET_HW_BER:I = 0x7d2

.field public static final RCV_GET_HW_INBANDPOWER:I = 0x7d0

.field public static final RCV_GET_HW_SNR:I = 0x7d1

.field public static final RCV_GET_OPERATION_MODE:I = 0x7fa

.field public static final RCV_GET_PLATFORM_ID:I = 0x7ea

.field public static final RCV_GET_SERIAL_NUMBER:I = 0x7f0

.field public static final RCV_GET_SIGNAL_STRENGTH:I = 0x7da

.field public static final RCV_GET_USB_MODE:I = 0x7de

.field public static final RCV_SET_AUTOSHUTDOWNTIME:I = 0x7dc

.field public static final RCV_SET_BATTERY_USE_EXTERNAL:I = 0x7d8

.field public static final RCV_SET_CHMODE:I = 0x7f8

.field public static final RCV_SET_CLEAR_PSI_INFO:I = 0x7e7

.field public static final RCV_SET_CLIENT_PLATFORM:I = 0x7ee

.field public static final RCV_SET_FACTORYRESET:I = 0x7f6

.field public static final RCV_SET_GATEWAY_USE:I = 0x7e9

.field public static final RCV_SET_REMOTE_POWER_OFF:I = 0x7ef

.field public static final RCV_SET_SCAN_AP_LIST:I = 0x7f7

.field public static final RCV_SET_TUNER_STANDARD:I = 0x7fb

.field public static final RCV_SET_UPLOAD_PSI_INFO:I = 0x7e6

.field public static final RCV_SET_USB_MODE:I = 0x7df

.field public static final RECEIVER_MODE_DAB:I = 0x1

.field public static final RECEIVER_MODE_FM:I = 0x0

.field public static final SCOM_ReplaceAll:I = 0x0

.field public static final SCOM_UpdateItems:I = 0x1

.field public static final SM_Invalid:I = 0x0

.field public static final SM_Main:I = 0x1

.field public static final SM_Sub:I = 0x2

.field static final TAG:Ljava/lang/String; = "BREngine"

.field public static final VT_Caption:I = 0x1

.field public static final VT_Video:I = 0x0

.field public static final WRT_GET_IS_SNAPSHOT_ENABLED:I = 0x1771

.field public static final WRT_GET_MAX_RECORDING_FILE_SIZE:I = 0x1775

.field public static final WRT_GET_SNAPSHOT_WAIT_TIME:I = 0x1773

.field public static final WRT_SET_ENABLE_SNAPSHOT:I = 0x1770

.field public static final WRT_SET_MAX_RECORDING_FILE_SIZE:I = 0x1774

.field public static final WRT_SET_SNAPSHOT_WAIT_TIME:I = 0x1772

.field private static _instance:Lcom/valups/brengine/BREngine;


# instance fields
.field private applicationContext:Landroid/content/Context;

.field private handlerList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Landroid/os/Handler;",
            ">;"
        }
    .end annotation
.end field

.field public jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field protected nativeCreated:Z

.field protected nativeHandle:I

.field private refCount:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 188
    new-instance v0, Lcom/valups/brengine/BREngine;

    invoke-direct {v0}, Lcom/valups/brengine/BREngine;-><init>()V

    sput-object v0, Lcom/valups/brengine/BREngine;->_instance:Lcom/valups/brengine/BREngine;

    .line 1610
    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1466
    sget-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->Unknown:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    iput-object v0, p0, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 195
    iput-boolean v1, p0, Lcom/valups/brengine/BREngine;->nativeCreated:Z

    .line 196
    iput v1, p0, Lcom/valups/brengine/BREngine;->refCount:I

    .line 197
    return-void
.end method

.method public static getInstance()Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 200
    sget-object v0, Lcom/valups/brengine/BREngine;->_instance:Lcom/valups/brengine/BREngine;

    return-object v0
.end method


# virtual methods
.method public UnsubscribeMessage(J)Z
    .locals 3
    .param p1, "msgId"    # J

    .prologue
    const/4 v0, 0x1

    .line 340
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkUnsubscribeMessage(IJ)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public _finalize()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 320
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkFinalize(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public addEventHandler(Landroid/os/Handler;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 222
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v0, :cond_0

    .line 223
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 225
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 226
    return-void
.end method

.method public clearChannelInfo()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 590
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkClearChannelInfo(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public clearDataStorage()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 469
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkClearDataStorage(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public clearEventInfo()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 670
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkClearEpgInfo(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public clearPastEventInfo(III)Z
    .locals 2
    .param p1, "year"    # I
    .param p2, "month"    # I
    .param p3, "day"    # I

    .prologue
    const/4 v0, 0x1

    .line 675
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2, p3}, Lcom/valups/brengine/BREngine;->ndkClearPastEpgInfo(IIII)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public closeLog()V
    .locals 0

    .prologue
    .line 274
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->ndkCloseLog()I

    .line 275
    return-void
.end method

.method public connect(Ljava/lang/String;)Z
    .locals 2
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 345
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkConnect(ILjava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public create(Landroid/content/Context;)V
    .locals 1
    .param p1, "applicationContext"    # Landroid/content/Context;

    .prologue
    .line 279
    iget-boolean v0, p0, Lcom/valups/brengine/BREngine;->nativeCreated:Z

    if-nez v0, :cond_0

    .line 281
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->loadNativeLibraries()V

    .line 283
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->ndkCreate()I

    move-result v0

    iput v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    .line 284
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/brengine/BREngine;->nativeCreated:Z

    .line 285
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 287
    :cond_0
    iput-object p1, p0, Lcom/valups/brengine/BREngine;->applicationContext:Landroid/content/Context;

    .line 288
    invoke-virtual {p0, p1}, Lcom/valups/brengine/BREngine;->ndkSetApplicationContext(Ljava/lang/Object;)I

    .line 289
    return-void
.end method

.method public decRefCount()I
    .locals 1

    .prologue
    .line 208
    iget v0, p0, Lcom/valups/brengine/BREngine;->refCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/valups/brengine/BREngine;->refCount:I

    if-gtz v0, :cond_0

    .line 209
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->_finalize()Z

    .line 210
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->destroy()V

    .line 211
    const/4 v0, 0x0

    iput v0, p0, Lcom/valups/brengine/BREngine;->refCount:I

    .line 213
    :cond_0
    iget v0, p0, Lcom/valups/brengine/BREngine;->refCount:I

    return v0
.end method

.method public deleteRecordingFile(Ljava/lang/String;Lcom/valups/brengine/T1Error;)Z
    .locals 2
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "error"    # Lcom/valups/brengine/T1Error;

    .prologue
    const/4 v0, 0x1

    .line 459
    invoke-virtual {p0, p1, p2}, Lcom/valups/brengine/BREngine;->ndkDeleteRecordingFile(Ljava/lang/String;Lcom/valups/brengine/T1Error;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public destroy()V
    .locals 1

    .prologue
    .line 293
    iget-boolean v0, p0, Lcom/valups/brengine/BREngine;->nativeCreated:Z

    if-eqz v0, :cond_0

    .line 295
    iget v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->ndkDestroy(I)I

    .line 296
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/brengine/BREngine;->nativeCreated:Z

    .line 297
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 299
    :cond_0
    return-void
.end method

.method public getACMediaSource()I
    .locals 2

    .prologue
    .line 1217
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1218
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0xfa9

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1219
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 1220
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getATSCMHChannelList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/channellist/T1ChannelInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 571
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 572
    .local v0, "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    const/4 v2, 0x3

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 573
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 574
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListFirst(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 585
    :cond_0
    :goto_0
    return-object v1

    .line 579
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListNext(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 577
    :cond_2
    iget v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 583
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    .line 585
    invoke-virtual {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getATSCMHEventList(Lcom/valups/brengine/channellist/T1ChannelKey;)Ljava/util/List;
    .locals 3
    .param p1, "chKey"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/valups/brengine/channellist/T1ChannelKey;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 650
    new-instance v0, Lcom/valups/brengine/epg/T1EpgListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/epg/T1EpgListRetriever;-><init>()V

    .line 651
    .local v0, "listRetriever":Lcom/valups/brengine/epg/T1EpgListRetriever;
    const/4 v2, 0x3

    iput v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->standard:I

    .line 652
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->count:I

    .line 654
    invoke-virtual {p1}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Lcom/valups/brengine/BREngine;->getEpgListFirst(Ljava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 665
    :cond_0
    :goto_0
    return-object v1

    .line 659
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getEpgListNext(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 657
    :cond_2
    iget v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 663
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getEpgListEnd(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    .line 665
    invoke-virtual {v0}, Lcom/valups/brengine/epg/T1EpgListRetriever;->getEventList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getAirTime()J
    .locals 2

    .prologue
    .line 828
    iget v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->ndkGetAirTime(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getAirTimeLocal()J
    .locals 5

    .prologue
    const-wide/16 v2, 0x0

    .line 833
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->getAirTime()J

    move-result-wide v0

    .line 834
    .local v0, "utcAirTime":J
    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 837
    :goto_0
    return-wide v2

    :cond_0
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v2

    div-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    add-long/2addr v2, v0

    goto :goto_0
.end method

.method public getAutoShutdownTime()I
    .locals 2

    .prologue
    .line 859
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 860
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7db

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 861
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 862
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getAvailableTSByte()I
    .locals 2

    .prologue
    .line 1041
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1042
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0xbc0

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1043
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 1045
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getBER()I
    .locals 2

    .prologue
    .line 780
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 781
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7d2

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 782
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 783
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getBatteryLevel()I
    .locals 2

    .prologue
    .line 851
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 852
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7d6

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 853
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 855
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getBufferedBytes()I
    .locals 2

    .prologue
    .line 872
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 873
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7dd

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 874
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 875
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getCASComponentVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1090
    const/16 v0, 0x7e5

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCASEcmService()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1080
    const/16 v0, 0x7e3

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCASEmmService()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1075
    const/16 v0, 0x7e2

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCASProductInfo()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1085
    const/16 v0, 0x7e4

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCASStatus()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1070
    const/16 v0, 0x7e1

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCASSystemName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1065
    const/16 v0, 0x7e0

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCasEcmPids()[I
    .locals 11

    .prologue
    const/4 v8, 0x0

    .line 1127
    new-instance v7, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v7, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1128
    .local v7, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v9, 0x7f4

    invoke-virtual {p0, v9, v7}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v9

    if-nez v9, :cond_1

    move-object v5, v8

    .line 1146
    :cond_0
    :goto_0
    return-object v5

    .line 1130
    :cond_1
    iget v9, v7, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    new-array v5, v9, [I

    .line 1132
    .local v5, "pids":[I
    iget v9, v7, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    mul-int/lit8 v9, v9, 0x4

    new-array v1, v9, [B

    .line 1133
    .local v1, "data":[B
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1134
    .local v0, "SizeOfReturnData":Lcom/valups/brengine/BREngine$MutableInteger;
    iget v9, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    const/16 v10, 0x7f5

    invoke-virtual {p0, v9, v10, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetParam(II[BLcom/valups/brengine/BREngine$MutableInteger;)I

    move-result v9

    const/4 v10, 0x1

    if-eq v9, v10, :cond_2

    move-object v5, v8

    .line 1135
    goto :goto_0

    .line 1137
    :cond_2
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1138
    .local v4, "in":Ljava/io/ByteArrayInputStream;
    new-instance v6, Lcom/valups/io/ByteReader;

    invoke-direct {v6, v4}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1140
    .local v6, "reader":Lcom/valups/io/ByteReader;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    :try_start_0
    iget v8, v7, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-ge v3, v8, :cond_0

    .line 1141
    invoke-virtual {v6}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v8

    long-to-int v8, v8

    aput v8, v5, v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1140
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1142
    :catch_0
    move-exception v2

    .line 1143
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public getCasEmmPids()[I
    .locals 11

    .prologue
    const/4 v8, 0x0

    .line 1151
    new-instance v7, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v7, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1152
    .local v7, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v9, 0x7f2

    invoke-virtual {p0, v9, v7}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v9

    if-nez v9, :cond_1

    move-object v5, v8

    .line 1170
    :cond_0
    :goto_0
    return-object v5

    .line 1154
    :cond_1
    iget v9, v7, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    new-array v5, v9, [I

    .line 1156
    .local v5, "pids":[I
    iget v9, v7, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    mul-int/lit8 v9, v9, 0x4

    new-array v1, v9, [B

    .line 1157
    .local v1, "data":[B
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1158
    .local v0, "SizeOfReturnData":Lcom/valups/brengine/BREngine$MutableInteger;
    iget v9, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    const/16 v10, 0x7f3

    invoke-virtual {p0, v9, v10, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetParam(II[BLcom/valups/brengine/BREngine$MutableInteger;)I

    move-result v9

    const/4 v10, 0x1

    if-eq v9, v10, :cond_2

    move-object v5, v8

    .line 1159
    goto :goto_0

    .line 1161
    :cond_2
    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1162
    .local v4, "in":Ljava/io/ByteArrayInputStream;
    new-instance v6, Lcom/valups/io/ByteReader;

    invoke-direct {v6, v4}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 1164
    .local v6, "reader":Lcom/valups/io/ByteReader;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    :try_start_0
    iget v8, v7, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-ge v3, v8, :cond_0

    .line 1165
    invoke-virtual {v6}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v8

    long-to-int v8, v8

    aput v8, v5, v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1164
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1166
    :catch_0
    move-exception v2

    .line 1167
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public getCasSerialNumber()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1122
    const/16 v0, 0x7f1

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z
    .locals 2
    .param p1, "listRetriever"    # Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 509
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetChannelListEnd(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getChannelListFirst(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z
    .locals 2
    .param p1, "listRetriever"    # Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 499
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetChannelListFirst(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getChannelListNext(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z
    .locals 2
    .param p1, "listRetriever"    # Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 504
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetChannelListNext(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getClientPlatform()I
    .locals 2

    .prologue
    .line 914
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 915
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7ed

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 916
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 917
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getCurrentFileDuration()J
    .locals 2

    .prologue
    .line 445
    iget v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->ndkGetCurrentFileDuration(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getCurrentFilePlayName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 450
    iget v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->ndkGetCurrentFilePlayName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentRecordName(Lcom/valups/brengine/T1RecordName;)Z
    .locals 2
    .param p1, "name"    # Lcom/valups/brengine/T1RecordName;

    .prologue
    const/4 v0, 0x1

    .line 400
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetCurrentRecordName(ILcom/valups/brengine/T1RecordName;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getDABChannelList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/channellist/T1ChannelInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 514
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 515
    .local v0, "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    const/4 v2, 0x6

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 516
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 517
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListFirst(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 528
    :cond_0
    :goto_0
    return-object v1

    .line 522
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListNext(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 520
    :cond_2
    iget v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 526
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    .line 528
    invoke-virtual {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getDVBCInfoVersion()I
    .locals 2

    .prologue
    .line 1285
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1286
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x401

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1287
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDVBCTransponderCount()I
    .locals 2

    .prologue
    .line 1292
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1293
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x402

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1294
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDVBCTransponderFrequencyCount()I
    .locals 2

    .prologue
    .line 1309
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1310
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x405

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1311
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDVBCTransponderName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1304
    const/16 v0, 0x404

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDVBSInfoVersion()I
    .locals 2

    .prologue
    .line 1255
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1256
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3f2

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1257
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDVBSSatelliteCount()I
    .locals 2

    .prologue
    .line 1262
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1263
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3f3

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1264
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDVBSSatelliteFrequencyCount()I
    .locals 2

    .prologue
    .line 1279
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1280
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3f6

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1281
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDVBSSatelliteName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1274
    const/16 v0, 0x3f5

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDVBTChannelList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/channellist/T1ChannelInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 533
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 534
    .local v0, "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    const/4 v2, 0x1

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 535
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 536
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListFirst(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 547
    :cond_0
    :goto_0
    return-object v1

    .line 541
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListNext(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 539
    :cond_2
    iget v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 545
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    .line 547
    invoke-virtual {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getDVBTEventList(Lcom/valups/brengine/channellist/T1ChannelKey;)Ljava/util/List;
    .locals 3
    .param p1, "chKey"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/valups/brengine/channellist/T1ChannelKey;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 610
    new-instance v0, Lcom/valups/brengine/epg/T1EpgListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/epg/T1EpgListRetriever;-><init>()V

    .line 611
    .local v0, "listRetriever":Lcom/valups/brengine/epg/T1EpgListRetriever;
    const/4 v2, 0x1

    iput v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->standard:I

    .line 612
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->count:I

    .line 614
    invoke-virtual {p1}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Lcom/valups/brengine/BREngine;->getEpgListFirst(Ljava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 625
    :cond_0
    :goto_0
    return-object v1

    .line 619
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getEpgListNext(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 617
    :cond_2
    iget v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 623
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getEpgListEnd(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    .line 625
    invoke-virtual {v0}, Lcom/valups/brengine/epg/T1EpgListRetriever;->getEventList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getDeviceFinderDeviceIPAddress()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1355
    const/16 v0, 0x3fc

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceFinderDeviceName()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1367
    const/16 v0, 0x3fe

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceFinderDevicePortNumber()I
    .locals 2

    .prologue
    .line 1372
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1373
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3ff

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1374
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDeviceFinderDeviceType()I
    .locals 2

    .prologue
    .line 1360
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1361
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3fd

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1362
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getDeviceFinderSearchedCount()I
    .locals 2

    .prologue
    .line 1343
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1344
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3fa

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1345
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    return v1
.end method

.method public getEngineJavaVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 302
    const-string v0, "BREngineJar 1.3.12"

    return-object v0
.end method

.method public getEngineNativeVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 306
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->ndkGetEngineVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEpgListEnd(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z
    .locals 2
    .param p1, "listRetriever"    # Lcom/valups/brengine/epg/T1EpgListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 605
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetEpgListEnd(ILcom/valups/brengine/epg/T1EpgListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getEpgListFirst(Ljava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)Z
    .locals 2
    .param p1, "condStr"    # Ljava/lang/String;
    .param p2, "listRetriever"    # Lcom/valups/brengine/epg/T1EpgListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 595
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkGetEpgListFirst(ILjava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getEpgListNext(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z
    .locals 2
    .param p1, "listRetriever"    # Lcom/valups/brengine/epg/T1EpgListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 600
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetEpgListNext(ILcom/valups/brengine/epg/T1EpgListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFileProperty(Ljava/lang/String;Lcom/valups/brengine/T1RecFileProperty;)Z
    .locals 2
    .param p1, "paramStr"    # Ljava/lang/String;
    .param p2, "property"    # Lcom/valups/brengine/T1RecFileProperty;

    .prologue
    const/4 v0, 0x1

    .line 455
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkGetFileProperty(ILjava/lang/String;Lcom/valups/brengine/T1RecFileProperty;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFirmwareVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 793
    const/16 v0, 0x7d3

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getGatewayUse()I
    .locals 2

    .prologue
    .line 901
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 902
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7e8

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 903
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 904
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getHardwareVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 788
    const/16 v0, 0x7d4

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHomeNetworkMode()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1246
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1247
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v3, 0x7f9

    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1248
    iget v3, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-ne v3, v1, :cond_0

    .line 1249
    :goto_0
    return v1

    :cond_0
    move v1, v2

    .line 1248
    goto :goto_0

    :cond_1
    move v1, v2

    .line 1249
    goto :goto_0
.end method

.method public getISDBTChannelList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/channellist/T1ChannelInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 552
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;-><init>()V

    .line 553
    .local v0, "listRetriever":Lcom/valups/brengine/channellist/T1ChannelListRetriever;
    const/4 v2, 0x2

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->standard:I

    .line 554
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->count:I

    .line 555
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListFirst(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 566
    :cond_0
    :goto_0
    return-object v1

    .line 560
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListNext(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 558
    :cond_2
    iget v2, v0, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 564
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getChannelListEnd(Lcom/valups/brengine/channellist/T1ChannelListRetriever;)Z

    .line 566
    invoke-virtual {v0}, Lcom/valups/brengine/channellist/T1ChannelListRetriever;->getChannelList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getISDBTEventList(Lcom/valups/brengine/channellist/T1ChannelKey;)Ljava/util/List;
    .locals 3
    .param p1, "chKey"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/valups/brengine/channellist/T1ChannelKey;",
            ")",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 630
    new-instance v0, Lcom/valups/brengine/epg/T1EpgListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/epg/T1EpgListRetriever;-><init>()V

    .line 631
    .local v0, "listRetriever":Lcom/valups/brengine/epg/T1EpgListRetriever;
    const/4 v2, 0x2

    iput v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->standard:I

    .line 632
    const/16 v2, 0xa

    iput v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->count:I

    .line 634
    invoke-virtual {p1}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Lcom/valups/brengine/BREngine;->getEpgListFirst(Ljava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 645
    :cond_0
    :goto_0
    return-object v1

    .line 639
    :cond_1
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getEpgListNext(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 637
    :cond_2
    iget v2, v0, Lcom/valups/brengine/epg/T1EpgListRetriever;->remain:I

    if-nez v2, :cond_1

    .line 643
    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getEpgListEnd(Lcom/valups/brengine/epg/T1EpgListRetriever;)Z

    .line 645
    invoke-virtual {v0}, Lcom/valups/brengine/epg/T1EpgListRetriever;->getEventList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getInbandPower()I
    .locals 2

    .prologue
    .line 764
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 765
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7d0

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 766
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 767
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z
    .locals 11
    .param p1, "paramId"    # I
    .param p2, "returnValue"    # Lcom/valups/brengine/BREngine$MutableInteger;

    .prologue
    const/4 v10, 0x4

    const/4 v8, 0x1

    const/4 v5, 0x0

    .line 690
    new-array v1, v10, [B

    .line 691
    .local v1, "data":[B
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 692
    .local v0, "SizeOfReturnData":Lcom/valups/brengine/BREngine$MutableInteger;
    iget v9, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v9, p1, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetParam(II[BLcom/valups/brengine/BREngine$MutableInteger;)I

    move-result v9

    if-eq v9, v8, :cond_1

    .line 712
    :cond_0
    :goto_0
    return v5

    .line 697
    :cond_1
    iget v9, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-ne v9, v10, :cond_0

    .line 702
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 703
    .local v3, "in":Ljava/io/ByteArrayInputStream;
    new-instance v4, Lcom/valups/io/ByteReader;

    invoke-direct {v4, v3}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 706
    .local v4, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v4}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v6

    .line 707
    .local v6, "val":J
    long-to-int v9, v6

    iput v9, p2, Lcom/valups/brengine/BREngine$MutableInteger;->value:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move v5, v8

    .line 708
    goto :goto_0

    .line 709
    .end local v6    # "val":J
    :catch_0
    move-exception v2

    .line 710
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public getLastError(Lcom/valups/brengine/T1Error;)Z
    .locals 2
    .param p1, "error"    # Lcom/valups/brengine/T1Error;

    .prologue
    const/4 v0, 0x1

    .line 494
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetLastError(ILcom/valups/brengine/T1Error;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getMaxRecordingFileSize()I
    .locals 2

    .prologue
    .line 1019
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1020
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x1775

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1021
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 1022
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getMultiSoundLang()I
    .locals 2

    .prologue
    .line 1183
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1184
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0xbc4

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1185
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 1186
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getMultiSoundLangInfo()Lcom/valups/brengine/multisound/MultiSoundLangInfo;
    .locals 3

    .prologue
    .line 1174
    new-instance v0, Lcom/valups/brengine/multisound/MultiSoundLangInfo;

    invoke-direct {v0}, Lcom/valups/brengine/multisound/MultiSoundLangInfo;-><init>()V

    .line 1175
    .local v0, "Info":Lcom/valups/brengine/multisound/MultiSoundLangInfo;
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetMultiSoundLangInfo(ILcom/valups/brengine/multisound/MultiSoundLangInfo;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 1177
    const/4 v0, 0x0

    .line 1179
    .end local v0    # "Info":Lcom/valups/brengine/multisound/MultiSoundLangInfo;
    :cond_0
    return-object v0
.end method

.method public getNumOfScanChannel()I
    .locals 2

    .prologue
    .line 740
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 741
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x3e8

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 742
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 743
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getNumOfScanData()I
    .locals 3

    .prologue
    .line 1402
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1404
    .local v0, "NumOfData":Lcom/valups/brengine/BREngine$MutableInteger;
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetNumOfScanData(ILcom/valups/brengine/BREngine$MutableInteger;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 1405
    const/4 v1, 0x0

    .line 1407
    :goto_0
    return v1

    :cond_0
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    goto :goto_0
.end method

.method public getPlatformId()I
    .locals 2

    .prologue
    .line 888
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 889
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7ea

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 890
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 891
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getPlayerVersion()Ljava/lang/String;
    .locals 1

    .prologue
    .line 310
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->ndkGetPlayerVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPositionFilePlay()J
    .locals 2

    .prologue
    .line 440
    iget v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->ndkGetPositionFilePlay(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public getPreferMultiSoundLang()I
    .locals 2

    .prologue
    .line 1210
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1211
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0xbc8

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1212
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 1213
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getSNR()I
    .locals 2

    .prologue
    .line 772
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 773
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7d1

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 774
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 775
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getScanData(ILcom/valups/brengine/scanlist/T1ScanDataInfo;)Z
    .locals 2
    .param p1, "ScanDataID"    # I
    .param p2, "Info"    # Lcom/valups/brengine/scanlist/T1ScanDataInfo;

    .prologue
    const/4 v0, 0x1

    .line 1424
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkGetScanData(IILcom/valups/brengine/scanlist/T1ScanDataInfo;)I

    move-result v1

    if-eq v1, v0, :cond_0

    .line 1426
    const/4 v0, 0x0

    .line 1428
    :cond_0
    return v0
.end method

.method public getScanDataList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/scanlist/T1ScanDataInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 1391
    new-instance v0, Lcom/valups/brengine/scanlist/T1ScanListRetriever;

    invoke-direct {v0}, Lcom/valups/brengine/scanlist/T1ScanListRetriever;-><init>()V

    .line 1393
    .local v0, "Retriever":Lcom/valups/brengine/scanlist/T1ScanListRetriever;
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetScanDataList(ILcom/valups/brengine/scanlist/T1ScanListRetriever;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 1394
    const/4 v1, 0x0

    .line 1397
    :goto_0
    return-object v1

    :cond_0
    invoke-virtual {v0}, Lcom/valups/brengine/scanlist/T1ScanListRetriever;->GetScanDataList()Ljava/util/List;

    move-result-object v1

    goto :goto_0
.end method

.method public getSerialNumber()Ljava/lang/String;
    .locals 1

    .prologue
    .line 1117
    const/16 v0, 0x7f0

    invoke-virtual {p0, v0}, Lcom/valups/brengine/BREngine;->getStringParam(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSignalStrength()I
    .locals 2

    .prologue
    .line 842
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 843
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7da

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 844
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 846
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getSnapShotImageScale()I
    .locals 2

    .prologue
    .line 979
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 980
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0xfa4

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 981
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 982
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getSnapShotWaitTime()I
    .locals 2

    .prologue
    .line 966
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 967
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x1773

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 968
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 969
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public getStatus(Lcom/valups/brengine/T1Status;)Z
    .locals 2
    .param p1, "status"    # Lcom/valups/brengine/T1Status;

    .prologue
    const/4 v0, 0x1

    .line 489
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkGetStatus(ILcom/valups/brengine/T1Status;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected getStringParam(I)Ljava/lang/String;
    .locals 6
    .param p1, "paramId"    # I

    .prologue
    .line 680
    const/16 v2, 0x1000

    .line 681
    .local v2, "length":I
    new-array v1, v2, [B

    .line 682
    .local v1, "data":[B
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 683
    .local v0, "SizeOfReturnData":Lcom/valups/brengine/BREngine$MutableInteger;
    iget v3, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v3, p1, v1, v0}, Lcom/valups/brengine/BREngine;->ndkGetParam(II[BLcom/valups/brengine/BREngine$MutableInteger;)I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_0

    .line 684
    const/4 v3, 0x0

    .line 685
    :goto_0
    return-object v3

    :cond_0
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x0

    iget v5, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    add-int/lit8 v5, v5, -0x1

    invoke-direct {v3, v1, v4, v5}, Ljava/lang/String;-><init>([BII)V

    goto :goto_0
.end method

.method public getTSData([B)I
    .locals 3
    .param p1, "buff"    # [B

    .prologue
    .line 1050
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1052
    .local v0, "SizeOfReturnData":Lcom/valups/brengine/BREngine$MutableInteger;
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    const/16 v2, 0xbc1

    invoke-virtual {p0, v1, v2, p1, v0}, Lcom/valups/brengine/BREngine;->ndkGetParam(II[BLcom/valups/brengine/BREngine$MutableInteger;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 1053
    const/4 v1, 0x0

    .line 1055
    :goto_0
    return v1

    :cond_0
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    goto :goto_0
.end method

.method public getUsbMode()I
    .locals 2

    .prologue
    .line 880
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 881
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0x7de

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 882
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 883
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public hasBattery()Z
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 748
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 749
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v2, 0x7d5

    invoke-virtual {p0, v2, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 750
    iget v2, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-eqz v2, :cond_1

    .line 751
    :cond_0
    :goto_0
    return v1

    .line 750
    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public incRefCount()I
    .locals 1

    .prologue
    .line 204
    iget v0, p0, Lcom/valups/brengine/BREngine;->refCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/valups/brengine/BREngine;->refCount:I

    return v0
.end method

.method public initialize(Ljava/lang/String;)Z
    .locals 2
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 315
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkInitialize(ILjava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isBatteryCharging()Z
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 756
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 757
    .local v0, "value":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v2, 0x7d9

    invoke-virtual {p0, v2, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 758
    iget v2, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    .line 759
    :cond_0
    return v1
.end method

.method public isDeviceFinderSearchCompleted()Z
    .locals 3

    .prologue
    const/4 v1, 0x1

    .line 1379
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1380
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v2, 0x400

    invoke-virtual {p0, v2, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    .line 1381
    iget v2, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-ne v2, v1, :cond_0

    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public isMultiSoundAvailable()I
    .locals 2

    .prologue
    .line 1196
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 1197
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v1, 0xbc6

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1198
    iget v1, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    .line 1200
    :goto_0
    return v1

    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public isSnapShotEnabled()Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 947
    new-instance v0, Lcom/valups/brengine/BREngine$MutableInteger;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableInteger;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 948
    .local v0, "val":Lcom/valups/brengine/BREngine$MutableInteger;
    const/16 v3, 0x1771

    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->getIntParam(ILcom/valups/brengine/BREngine$MutableInteger;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 950
    iget v3, v0, Lcom/valups/brengine/BREngine$MutableInteger;->value:I

    if-ne v3, v1, :cond_0

    .line 956
    :goto_0
    return v1

    :cond_0
    move v1, v2

    .line 953
    goto :goto_0

    :cond_1
    move v1, v2

    .line 956
    goto :goto_0
.end method

.method protected loadNativeLibraries()V
    .locals 2

    .prologue
    .line 1481
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DVBT:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    if-ne v0, v1, :cond_1

    .line 1482
    const-string v0, "MGFFmpegAndroid"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 1497
    :cond_0
    :goto_0
    const-string v0, "brengine"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 1498
    return-void

    .line 1484
    :cond_1
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Japan:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    if-ne v0, v1, :cond_2

    .line 1485
    const-string v0, "mgonesegjpnplayer"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    .line 1487
    :cond_2
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Brazil:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    if-ne v0, v1, :cond_3

    .line 1488
    const-string v0, "mgonesegbrzplayer"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    .line 1490
    :cond_3
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->ATSC_MH:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    if-ne v0, v1, :cond_4

    .line 1491
    const-string v0, "MGFFmpegATSCAndroid"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0

    .line 1493
    :cond_4
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->jcfgStandard:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DAB:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    if-ne v0, v1, :cond_0

    .line 1494
    const-string v0, "ICMGDecoderAndroid"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected native ndkClearChannelInfo(I)I
.end method

.method protected native ndkClearDataStorage(I)I
.end method

.method protected native ndkClearEpgInfo(I)I
.end method

.method protected native ndkClearPastEpgInfo(IIII)I
.end method

.method protected native ndkCloseLog()I
.end method

.method protected native ndkConnect(ILjava/lang/String;)I
.end method

.method protected native ndkCreate()I
.end method

.method protected native ndkDeleteRecordingFile(Ljava/lang/String;Lcom/valups/brengine/T1Error;)I
.end method

.method protected native ndkDestroy(I)I
.end method

.method protected native ndkFinalize(I)I
.end method

.method protected native ndkGetAirTime(I)J
.end method

.method protected native ndkGetChannelListEnd(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)I
.end method

.method protected native ndkGetChannelListFirst(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)I
.end method

.method protected native ndkGetChannelListNext(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)I
.end method

.method protected native ndkGetCurrentFileDuration(I)J
.end method

.method protected native ndkGetCurrentFilePlayName(I)Ljava/lang/String;
.end method

.method protected native ndkGetCurrentRecordName(ILcom/valups/brengine/T1RecordName;)I
.end method

.method protected native ndkGetEngineVersion()Ljava/lang/String;
.end method

.method protected native ndkGetEpgListEnd(ILcom/valups/brengine/epg/T1EpgListRetriever;)I
.end method

.method protected native ndkGetEpgListFirst(ILjava/lang/String;Lcom/valups/brengine/epg/T1EpgListRetriever;)I
.end method

.method protected native ndkGetEpgListNext(ILcom/valups/brengine/epg/T1EpgListRetriever;)I
.end method

.method protected native ndkGetFileProperty(ILjava/lang/String;Lcom/valups/brengine/T1RecFileProperty;)I
.end method

.method protected native ndkGetLastError(ILcom/valups/brengine/T1Error;)I
.end method

.method protected native ndkGetMultiSoundLangInfo(ILcom/valups/brengine/multisound/MultiSoundLangInfo;)I
.end method

.method protected native ndkGetNumOfScanData(ILcom/valups/brengine/BREngine$MutableInteger;)I
.end method

.method protected native ndkGetObjectHandle(Ljava/lang/Object;)I
.end method

.method protected native ndkGetParam(II[BLcom/valups/brengine/BREngine$MutableInteger;)I
.end method

.method protected native ndkGetPlayerVersion()Ljava/lang/String;
.end method

.method protected native ndkGetPositionFilePlay(I)J
.end method

.method protected native ndkGetScanData(IILcom/valups/brengine/scanlist/T1ScanDataInfo;)I
.end method

.method protected native ndkGetScanDataList(ILcom/valups/brengine/scanlist/T1ScanListRetriever;)I
.end method

.method protected native ndkGetStatus(ILcom/valups/brengine/T1Status;)I
.end method

.method protected native ndkInitialize(ILjava/lang/String;)I
.end method

.method protected native ndkObjectByHandle(I)Ljava/lang/Object;
.end method

.method protected native ndkOpenLog(Ljava/lang/String;I)I
.end method

.method protected native ndkParamToByteArray(I)[B
.end method

.method protected native ndkParamToObject(ILjava/lang/Object;)Z
.end method

.method protected native ndkParamToString(I)Ljava/lang/String;
.end method

.method protected native ndkParseParams()Z
.end method

.method protected native ndkPauseFilePlay(I)I
.end method

.method protected native ndkPauseScan(I)I
.end method

.method protected native ndkPlay(I)I
.end method

.method protected native ndkPrepareFilePlay(ILjava/lang/String;)I
.end method

.method protected native ndkPrepareRecord(ILjava/lang/String;)I
.end method

.method protected native ndkReleaseObjectHandle(I)V
.end method

.method protected native ndkRestartFilePlay(I)I
.end method

.method protected native ndkResumeFilePlay(I)I
.end method

.method protected native ndkResumeScan(I)I
.end method

.method protected native ndkRollbackDataStorage(I)I
.end method

.method protected native ndkSelectAudio(II[B)I
.end method

.method protected native ndkSelectScan(II)I
.end method

.method protected native ndkSendMessage(IIII)Z
.end method

.method protected native ndkSetApplicationContext(Ljava/lang/Object;)I
.end method

.method protected native ndkSetChannelList(IILcom/valups/brengine/channellist/T1ChannelListRetriever;)I
.end method

.method protected native ndkSetParam(II[BLcom/valups/brengine/BREngine$MutableBoolean;)I
.end method

.method protected native ndkSetPositionFilePlay(IJ)I
.end method

.method protected native ndkSetScanDataProperty(IILcom/valups/brengine/scanlist/T1ScanDataProperty;)I
.end method

.method protected native ndkSetVideoView(ILandroid/view/View;)I
.end method

.method protected native ndkSetView(ILandroid/view/View;ILjava/lang/Object;)I
.end method

.method protected native ndkStartFilePlay(I)I
.end method

.method protected native ndkStartRecord(I)I
.end method

.method protected native ndkStartScan(ILjava/lang/String;)I
.end method

.method protected native ndkStop(I)I
.end method

.method protected native ndkStopFilePlay(I)I
.end method

.method protected native ndkStopRecord(I)I
.end method

.method protected native ndkStopScan(II)I
.end method

.method protected native ndkSubscribeMessage(IJ)I
.end method

.method protected native ndkSwitchStreamMode(II)I
.end method

.method protected native ndkTune(ILjava/lang/String;)I
.end method

.method protected native ndkUnsubscribeMessage(IJ)I
.end method

.method protected native ndkUpgradeReceiverFirmware(I[B)I
.end method

.method public onEvent(III)I
    .locals 6
    .param p1, "message"    # I
    .param p2, "param1"    # I
    .param p3, "param2"    # I

    .prologue
    const/4 v4, 0x0

    .line 249
    iget-object v5, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v5, :cond_1

    .line 264
    :cond_0
    :goto_0
    return v4

    .line 253
    :cond_1
    const/4 v0, 0x0

    .line 254
    .local v0, "cnt":I
    iget-object v5, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 255
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/os/Handler;>;"
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_2

    .line 264
    if-lez v0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    .line 256
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    .line 257
    .local v1, "hndl":Landroid/os/Handler;
    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v3

    .line 258
    .local v3, "msg":Landroid/os/Message;
    iput p1, v3, Landroid/os/Message;->what:I

    .line 259
    iput p2, v3, Landroid/os/Message;->arg1:I

    .line 260
    iput p3, v3, Landroid/os/Message;->arg2:I

    .line 261
    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 262
    add-int/lit8 v0, v0, 0x1

    goto :goto_1
.end method

.method public openLog(Ljava/lang/String;Z)V
    .locals 1
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "alwaysCreate"    # Z

    .prologue
    .line 269
    if-eqz p2, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/valups/brengine/BREngine;->ndkOpenLog(Ljava/lang/String;I)I

    .line 270
    return-void

    .line 269
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public paramToObject(ILjava/lang/Object;)Z
    .locals 1
    .param p1, "param"    # I
    .param p2, "target"    # Ljava/lang/Object;

    .prologue
    .line 1442
    invoke-virtual {p0, p1, p2}, Lcom/valups/brengine/BREngine;->ndkParamToObject(ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public paramToString(I)Ljava/lang/String;
    .locals 2
    .param p1, "param"    # I

    .prologue
    .line 1096
    invoke-virtual {p0, p1}, Lcom/valups/brengine/BREngine;->ndkParamToByteArray(I)[B

    move-result-object v0

    .line 1097
    .local v0, "stringData":[B
    invoke-static {v0}, Lcom/valups/util/StringConvert;->byteToString([B)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public parseParams()Z
    .locals 1

    .prologue
    .line 1102
    invoke-virtual {p0}, Lcom/valups/brengine/BREngine;->ndkParseParams()Z

    move-result v0

    return v0
.end method

.method public pauseFilePlay()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 415
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkPauseFilePlay(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pauseScan()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 375
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkPauseScan(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public play()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 355
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkPlay(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public prepareFilePlay(Ljava/lang/String;)Z
    .locals 2
    .param p1, "prepareString"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 405
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkPrepareFilePlay(ILjava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public prepareRecord(Ljava/lang/String;)Z
    .locals 2
    .param p1, "prepareString"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 385
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkPrepareRecord(ILjava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public removeEventHandler(Landroid/os/Handler;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 230
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v0, :cond_0

    .line 234
    :goto_0
    return-void

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public restartFilePlay()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 425
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkRestartFilePlay(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public resumeFilePlay()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 420
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkResumeFilePlay(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public resumeScan()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 380
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkResumeScan(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public rollbackDataStorage()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 474
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkRollbackDataStorage(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public selectAudio(I[B)Z
    .locals 2
    .param p1, "mode"    # I
    .param p2, "extra"    # [B

    .prologue
    const/4 v0, 0x1

    .line 484
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkSelectAudio(II[B)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public selectScan(I)Z
    .locals 2
    .param p1, "ScanDataID"    # I

    .prologue
    const/4 v0, 0x1

    .line 1433
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkSelectScan(II)I

    move-result v1

    if-eq v1, v0, :cond_0

    .line 1435
    const/4 v0, 0x0

    .line 1437
    :cond_0
    return v0
.end method

.method public sendEngineMessage(III)Z
    .locals 1
    .param p1, "message"    # I
    .param p2, "param1"    # I
    .param p3, "param2"    # I

    .prologue
    .line 1386
    iget v0, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/valups/brengine/BREngine;->ndkSendMessage(IIII)Z

    move-result v0

    return v0
.end method

.method public setAACSupport(Z)I
    .locals 4
    .param p1, "support"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 997
    const/16 v3, 0xbbc

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public setAC3Support(Z)I
    .locals 4
    .param p1, "support"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1001
    const/16 v3, 0xbc3

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public setAddPIDForTS(I)I
    .locals 1
    .param p1, "pid"    # I

    .prologue
    .line 1031
    const/16 v0, 0xbbe

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setAutoShutdownTime(I)I
    .locals 1
    .param p1, "timeout"    # I

    .prologue
    .line 867
    const/16 v0, 0x7dc

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setChMode(Ljava/lang/String;)Z
    .locals 1
    .param p1, "mode"    # Ljava/lang/String;

    .prologue
    .line 1241
    const/16 v0, 0x7f8

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setStringParam(ILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public setChannelList(ILcom/valups/brengine/channellist/T1ChannelListRetriever;)Z
    .locals 2
    .param p1, "opMode"    # I
    .param p2, "listRetriever"    # Lcom/valups/brengine/channellist/T1ChannelListRetriever;

    .prologue
    const/4 v0, 0x1

    .line 479
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkSetChannelList(IILcom/valups/brengine/channellist/T1ChannelListRetriever;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setClientPlatform(I)I
    .locals 1
    .param p1, "clientPlatform"    # I

    .prologue
    .line 922
    const/16 v0, 0x7ee

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setConfirmMessage(I)I
    .locals 1
    .param p1, "confirm"    # I

    .prologue
    .line 1060
    const/16 v0, 0xbc2

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setDVBCTransponderIndex(I)V
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 1299
    const/16 v0, 0x403

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    .line 1300
    return-void
.end method

.method public setDVBSSatelliteIndex(I)V
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 1269
    const/16 v0, 0x3f4

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    .line 1270
    return-void
.end method

.method public setDeviceFinderDeviceIndex(I)V
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 1350
    const/16 v0, 0x3fb

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    .line 1351
    return-void
.end method

.method public setDeviceFinderOption(I)V
    .locals 1
    .param p1, "option"    # I

    .prologue
    .line 1333
    const/16 v0, 0x3f8

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    .line 1334
    return-void
.end method

.method public setDeviceFinderStart()V
    .locals 2

    .prologue
    .line 1338
    const/16 v0, 0x3f9

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    .line 1339
    return-void
.end method

.method public setDeviceFinderTimeout(I)V
    .locals 1
    .param p1, "timeout"    # I

    .prologue
    .line 1328
    const/16 v0, 0x3f7

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    .line 1329
    return-void
.end method

.method public setDumpTsPath(Ljava/lang/String;)Z
    .locals 1
    .param p1, "pathString"    # Ljava/lang/String;

    .prologue
    .line 937
    const/16 v0, 0xbb8

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setStringParam(ILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public setEnableSnapShot(Z)I
    .locals 4
    .param p1, "enable"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 942
    const/16 v3, 0x1770

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public setEnableSubscribeMessage(Z)I
    .locals 4
    .param p1, "enable"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 932
    const/16 v3, 0x3e9

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public setEpgSaveTerm(I)I
    .locals 1
    .param p1, "saveTerm"    # I

    .prologue
    .line 987
    const/16 v0, 0xbb9

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setEventHandler(Landroid/os/Handler;)V
    .locals 1
    .param p1, "handler"    # Landroid/os/Handler;

    .prologue
    .line 238
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v0, :cond_0

    .line 239
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 241
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 242
    if-eqz p1, :cond_1

    .line 243
    iget-object v0, p0, Lcom/valups/brengine/BREngine;->handlerList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 245
    :cond_1
    return-void
.end method

.method public setFactoryReset()Z
    .locals 2

    .prologue
    .line 1231
    const/16 v0, 0x7f6

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    return v0
.end method

.method public setGatewayUse(I)I
    .locals 1
    .param p1, "gatewayUse"    # I

    .prologue
    .line 909
    const/16 v0, 0x7e9

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setH264Support(Z)I
    .locals 4
    .param p1, "support"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 992
    const/16 v3, 0xbba

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public setIntParam(II)Z
    .locals 8
    .param p1, "paramId"    # I
    .param p2, "value"    # I

    .prologue
    const/4 v4, 0x1

    .line 717
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 718
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 720
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v6, p2

    :try_start_0
    invoke-virtual {v3, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 724
    :goto_0
    new-instance v2, Lcom/valups/brengine/BREngine$MutableBoolean;

    invoke-direct {v2, p0}, Lcom/valups/brengine/BREngine$MutableBoolean;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 725
    .local v2, "result":Lcom/valups/brengine/BREngine$MutableBoolean;
    iget v5, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-virtual {p0, v5, p1, v6, v2}, Lcom/valups/brengine/BREngine;->ndkSetParam(II[BLcom/valups/brengine/BREngine$MutableBoolean;)I

    move-result v5

    if-ne v5, v4, :cond_0

    .line 727
    :goto_1
    return v4

    .line 721
    .end local v2    # "result":Lcom/valups/brengine/BREngine$MutableBoolean;
    :catch_0
    move-exception v0

    .line 722
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 727
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v2    # "result":Lcom/valups/brengine/BREngine$MutableBoolean;
    :cond_0
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public setMainActivity(Ljava/lang/Object;)Z
    .locals 2
    .param p1, "activity"    # Ljava/lang/Object;

    .prologue
    .line 1225
    invoke-virtual {p0, p1}, Lcom/valups/brengine/BREngine;->ndkGetObjectHandle(Ljava/lang/Object;)I

    move-result v0

    .line 1226
    .local v0, "objInt":I
    const/16 v1, 0xfaa

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v1

    return v1
.end method

.method public setMaxRecordingFileSize(I)I
    .locals 1
    .param p1, "MaxFileSize"    # I

    .prologue
    .line 1015
    const/16 v0, 0x1774

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setMultiSoundLang(I)I
    .locals 1
    .param p1, "LangCode"    # I

    .prologue
    .line 1190
    const/16 v0, 0xbc5

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1191
    const/4 v0, 0x1

    .line 1192
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setPESBufferingTimeConfig(I)I
    .locals 1
    .param p1, "ConfigTime"    # I

    .prologue
    .line 1011
    const/16 v0, 0xfa7

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setPositionFilePlay(J)Z
    .locals 3
    .param p1, "second"    # J

    .prologue
    const/4 v0, 0x1

    .line 435
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkSetPositionFilePlay(IJ)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setPreferMultiSoundLang(I)I
    .locals 1
    .param p1, "LangCode"    # I

    .prologue
    .line 1204
    const/16 v0, 0xbc9

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1205
    const/4 v0, 0x1

    .line 1206
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setReceiverStop()Z
    .locals 2

    .prologue
    .line 1112
    const/16 v0, 0x3eb

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    return v0
.end method

.method public setReceiverTune(Ljava/lang/String;)Z
    .locals 1
    .param p1, "tuneString"    # Ljava/lang/String;

    .prologue
    .line 1107
    const/16 v0, 0x3ea

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setStringParam(ILjava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public setRemotePowerOff()I
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 927
    const/16 v1, 0x7ef

    invoke-virtual {p0, v1, v0}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public setScanAPList()Z
    .locals 2

    .prologue
    .line 1236
    const/16 v0, 0x7f7

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    return v0
.end method

.method public setScanDataProperty(ILcom/valups/brengine/scanlist/T1ScanDataProperty;)Z
    .locals 3
    .param p1, "ScanDataID"    # I
    .param p2, "Property"    # Lcom/valups/brengine/scanlist/T1ScanDataProperty;

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1412
    if-nez p2, :cond_1

    .line 1419
    :cond_0
    :goto_0
    return v0

    .line 1415
    :cond_1
    iget v2, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v2, p1, p2}, Lcom/valups/brengine/BREngine;->ndkSetScanDataProperty(IILcom/valups/brengine/scanlist/T1ScanDataProperty;)I

    move-result v2

    if-ne v2, v1, :cond_0

    move v0, v1

    .line 1419
    goto :goto_0
.end method

.method public setServiceType(I)I
    .locals 1
    .param p1, "serviceType"    # I

    .prologue
    .line 1026
    const/16 v0, 0xbbd

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setSnapShotImageScale(I)I
    .locals 1
    .param p1, "ConfigScale"    # I

    .prologue
    .line 974
    const/16 v0, 0xfa3

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setSnapShotWaitTime(I)I
    .locals 1
    .param p1, "ConfigTime"    # I

    .prologue
    .line 961
    const/16 v0, 0x1772

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected setStringParam(ILjava/lang/String;)Z
    .locals 4
    .param p1, "paramId"    # I
    .param p2, "value"    # Ljava/lang/String;

    .prologue
    const/4 v1, 0x1

    .line 732
    new-instance v0, Lcom/valups/brengine/BREngine$MutableBoolean;

    invoke-direct {v0, p0}, Lcom/valups/brengine/BREngine$MutableBoolean;-><init>(Lcom/valups/brengine/BREngine;)V

    .line 733
    .local v0, "result":Lcom/valups/brengine/BREngine$MutableBoolean;
    iget v2, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-virtual {p0, v2, p1, v3, v0}, Lcom/valups/brengine/BREngine;->ndkSetParam(II[BLcom/valups/brengine/BREngine$MutableBoolean;)I

    move-result v2

    if-ne v2, v1, :cond_0

    .line 735
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public setSubPIDForTS(I)I
    .locals 1
    .param p1, "pid"    # I

    .prologue
    .line 1036
    const/16 v0, 0xbbf

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setUsbMode(I)I
    .locals 1
    .param p1, "usbMode"    # I

    .prologue
    .line 896
    const/16 v0, 0x7df

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setVideoResolutionLimitConfig(I)I
    .locals 1
    .param p1, "Config"    # I

    .prologue
    .line 1006
    const/16 v0, 0xfa5

    invoke-virtual {p0, v0, p1}, Lcom/valups/brengine/BREngine;->setIntParam(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setVideoView(Landroid/view/View;)Z
    .locals 2
    .param p1, "view_q"    # Landroid/view/View;

    .prologue
    const/4 v0, 0x1

    .line 325
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkSetVideoView(ILandroid/view/View;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setView(Landroid/view/View;ILjava/lang/Object;)Z
    .locals 2
    .param p1, "view_q"    # Landroid/view/View;
    .param p2, "viewType"    # I
    .param p3, "arg"    # Ljava/lang/Object;

    .prologue
    const/4 v0, 0x1

    .line 330
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2, p3}, Lcom/valups/brengine/BREngine;->ndkSetView(ILandroid/view/View;ILjava/lang/Object;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public startFilePlay()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 410
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkStartFilePlay(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public startRecord()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 390
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkStartRecord(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public startScan(Ljava/lang/String;)Z
    .locals 2
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 365
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkStartScan(ILjava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public stop()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 360
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkStop(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public stopFilePlay()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 430
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkStopFilePlay(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public stopRecord()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 395
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1}, Lcom/valups/brengine/BREngine;->ndkStopRecord(I)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public stopScan(Z)Z
    .locals 4
    .param p1, "isCancel"    # Z

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 370
    iget v3, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {p0, v3, v0}, Lcom/valups/brengine/BREngine;->ndkStopScan(II)I

    move-result v0

    if-ne v0, v1, :cond_1

    :goto_1
    return v1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public subscribeMessage(J)Z
    .locals 3
    .param p1, "msgId"    # J

    .prologue
    const/4 v0, 0x1

    .line 335
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1, p2}, Lcom/valups/brengine/BREngine;->ndkSubscribeMessage(IJ)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public switchStreamMode(I)Z
    .locals 2
    .param p1, "mode"    # I

    .prologue
    const/4 v0, 0x1

    .line 464
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkSwitchStreamMode(II)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public tune(Ljava/lang/String;)Z
    .locals 2
    .param p1, "info"    # Ljava/lang/String;

    .prologue
    const/4 v0, 0x1

    .line 350
    iget v1, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v1, p1}, Lcom/valups/brengine/BREngine;->ndkTune(ILjava/lang/String;)I

    move-result v1

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public upgradeReceiverFirmware(I)Z
    .locals 6
    .param p1, "firmwareResourceId"    # I

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 799
    iget-object v5, p0, Lcom/valups/brengine/BREngine;->applicationContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v2

    .line 801
    .local v2, "in":Ljava/io/InputStream;
    :try_start_0
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v5

    new-array v0, v5, [B

    .line 802
    .local v0, "data":[B
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 809
    iget v5, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v5, v0}, Lcom/valups/brengine/BREngine;->ndkUpgradeReceiverFirmware(I[B)I

    move-result v5

    if-ne v5, v3, :cond_0

    .end local v0    # "data":[B
    :goto_0
    return v3

    .line 803
    :catch_0
    move-exception v1

    .line 804
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 805
    const-string v3, "BREngine"

    const-string v5, "Cannot read the FIRMWARE from the resource"

    invoke-static {v3, v5}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    move v3, v4

    .line 806
    goto :goto_0

    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v0    # "data":[B
    :cond_0
    move v3, v4

    .line 809
    goto :goto_0
.end method

.method public upgradeReceiverFirmware(Ljava/io/InputStream;)Z
    .locals 5
    .param p1, "inputStream"    # Ljava/io/InputStream;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 816
    :try_start_0
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v4

    new-array v0, v4, [B

    .line 817
    .local v0, "data":[B
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 823
    iget v4, p0, Lcom/valups/brengine/BREngine;->nativeHandle:I

    invoke-virtual {p0, v4, v0}, Lcom/valups/brengine/BREngine;->ndkUpgradeReceiverFirmware(I[B)I

    move-result v4

    if-ne v4, v2, :cond_0

    .end local v0    # "data":[B
    :goto_0
    return v2

    .line 818
    :catch_0
    move-exception v1

    .line 819
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 820
    const-string v2, "BREngine"

    const-string v4, "Cannot read the FIRMWARE from the resource"

    invoke-static {v2, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    move v2, v3

    .line 821
    goto :goto_0

    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v0    # "data":[B
    :cond_0
    move v2, v3

    .line 823
    goto :goto_0
.end method
