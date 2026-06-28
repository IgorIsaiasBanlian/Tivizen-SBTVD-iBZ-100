.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;
.super Lkr/co/icube/baristar/ui/BNFragment;
.source "MoviePlayerFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MultiLangItemAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverLayChannelListHolder;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    }
.end annotation


# static fields
.field public static final BATTERY_NOTIFICATION:I = 0x0

.field private static final DEFAULT_RECORD_TIME_POSITION:I = 0x1

.field private static final GET_INFO_TIME_CYCLE:I = 0x1388

.field private static final MOVED_RECORD_TIME_POSITION:I = 0x2

.field private static final QASUPPORT_TIME_CYCLE:I = 0x3e8

.field private static QASupportArea:Landroid/widget/RelativeLayout; = null

.field public static final RATIO_16X9:F = 0.5625f

.field public static final RATIO_4X3:F = 0.75f

.field public static final SIGNAL_NOTIFICATION:I = 0x1

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final DUP_RECORD_SECOND:I

.field private EPG_PROCESS_COUNT_PER_SECOND:I

.field private final MIN_RECORD_SECOND:I

.field private final NO_SIGNAL_RECORD_STOP_MILLI_SECOND:I

.field private QASupportMsg:Landroid/os/Handler;

.field private QASupportStrTitle:Ljava/lang/StringBuffer;

.field private QASupportStrValue:Ljava/lang/StringBuffer;

.field private RECORD_SAVE_TERM:I

.field private final RESUME_OVERLAY_SECOND:I

.field private final SWIPE_MIN_DISTANCE:I

.field private final SWIPE_THRESHOLD_VELOCITY:I

.field private TivitTimerTask:Ljava/util/TimerTask;

.field private UI_UPDATE_INTERVAL:I

.field private addEngineCount:I

.field private appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

.field private bAutoRecordStarted:Z

.field private bHdMsgDisplayedForThisChannel:Z

.field private bPreparingPlay:Z

.field private bProcessingServiceId:Z

.field private bRecordFirstSave:Z

.field private bRecordPrepared:Z

.field private bottomBar:Landroid/widget/LinearLayout;

.field private final captionScreenTAG:Ljava/lang/String;

.field private channelInfoUpdated:Z

.field private currentAirTime:J

.field private currentBatteryCharging:Z

.field private currentBatteryLevel:I

.field private currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

.field private currentSignal:I

.field private dataReceive:Z

.field private defaultRecordTextAreaLeftPadding:F

.field private defaultRecordTextAreaTopPadding:F

.field private dvbt2_logo_layout:Landroid/widget/FrameLayout;

.field private engine:Lcom/valups/brengine/BREngine;

.field private engineHandler:Landroid/os/Handler;

.field private epgProgramInfoUpdated:Z

.field private epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

.field private epgUpdateTime:I

.field private epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

.field private getInfohandler:Landroid/os/Handler;

.field private globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

.field private handleFileModeMsg:Landroid/os/Handler;

.field private handler_RecordWeekSignalTimeout:Landroid/os/Handler;

.field private handler_TuneTimeout:Landroid/os/Handler;

.field private horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

.field private horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

.field private isEnableRecord_Signal:Z

.field private isFilePaused:Z

.field private isFilePlaying:Z

.field private isFirstStarted:Z

.field private isInitFilePlay:Z

.field private lastAirTimeMilli:J

.field private lastVideoScreenWidthInNonFullScreenMode:I

.field private layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private loading_spinner:Landroid/widget/ImageView;

.field private mAudioOnlyView:Landroid/widget/FrameLayout;

.field private mCaptionViewL:Landroid/widget/FrameLayout;

.field private mChannelSplashView:Landroid/widget/FrameLayout;

.field private mFileOnlyView:Landroid/widget/FrameLayout;

.field private mIntentFilter:Landroid/content/IntentFilter;

.field private mIntentFilterReceiver:Landroid/content/BroadcastReceiver;

.field private mOverlayInfoView:Landroid/widget/RelativeLayout;

.field private mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private mParentLayout:Landroid/widget/LinearLayout;

.field private mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

.field private mRootView:Landroid/view/View;

.field private mTouchWrapper:Landroid/widget/FrameLayout;

.field private mVideoView:Landroid/widget/FrameLayout;

.field private mWeakSignalView:Landroid/widget/FrameLayout;

.field private moveRecordTextAreaLeftPadding:F

.field private moveRecordTextAreaTopPadding:F

.field private multiLangList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private multiLangListView:Landroid/widget/ListView;

.field private nProgramFinishTime:J

.field private nRecordFinishTime:J

.field private nextRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

.field public overlayCaptionOffBtn:Landroid/widget/ImageButton;

.field public overlayCaptionOnBtn:Landroid/widget/ImageButton;

.field private overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

.field private overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

.field private overlayChannelRadioBtn:Landroid/widget/ImageButton;

.field private overlayChannelTvBtn:Landroid/widget/ImageButton;

.field private overlayInfoAreaTop:Landroid/widget/LinearLayout;

.field private overlayMultiAudioBtn:Landroid/widget/ImageButton;

.field private overlayMultiWindowBtn:Landroid/widget/ImageButton;

.field private overlayPauseBtn:Landroid/widget/ImageButton;

.field private overlayPhoneBattery:Landroid/widget/ImageView;

.field private overlayRecordBtn:Landroid/widget/ImageButton;

.field private overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

.field private overlaySizeModeButton:Landroid/widget/CheckBox;

.field private overlayStartBtn:Landroid/widget/ImageButton;

.field private overlayStatusInfoArea:Landroid/widget/RelativeLayout;

.field private overlayTime:Landroid/widget/TextView;

.field private overlayTvBattery:Landroid/widget/ImageView;

.field private overlayTvSignal:Landroid/widget/ImageView;

.field private overlayVolumeBtn:Landroid/widget/ImageButton;

.field private overlay_file_current_time:Landroid/widget/TextView;

.field private overlay_file_duration_time:Landroid/widget/TextView;

.field private overlay_file_play_progress_area:Landroid/widget/FrameLayout;

.field private overlay_record_time:Landroid/widget/TextView;

.field private overlay_recored_time_area:Landroid/view/ViewGroup;

.field private pendingChIndex:I

.field private playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

.field private playerTimer:Ljava/util/Timer;

.field private recordStartTime:J

.field private recording:Z

.field private removeOSDMsg:Landroid/os/Handler;

.field private seek_bar:Landroid/widget/SeekBar;

.field private serviceIdQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

.field private surfaceReceive:Z

.field private text_QASupportAreaTitle:Landroid/widget/TextView;

.field private text_QASupportAreaValue:Landroid/widget/TextView;

.field private text_overlayChannelTitle:Landroid/widget/TextView;

.field private text_overlayProgramDateTime:Landroid/widget/TextView;

.field private text_overlayProgramTitle:Landroid/widget/TextView;

.field private themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field private tryToTuneCount:I

.field public tuneTimeoutMilli:I

.field private tuningProc:Z

.field private videoScreenSizeFromEngineHeight:I

.field private videoScreenSizeFromEngineWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 58
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    .line 224
    return-void
.end method

.method public constructor <init>()V
    .locals 8

    .prologue
    const-wide/16 v6, 0x0

    const/4 v5, 0x1

    const/4 v4, -0x1

    const/4 v3, 0x0

    const/4 v2, 0x0

    .line 57
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragment;-><init>()V

    .line 65
    const/16 v0, 0x96

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->SWIPE_MIN_DISTANCE:I

    .line 66
    const/16 v0, 0x12c

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->SWIPE_THRESHOLD_VELOCITY:I

    .line 67
    const/16 v0, 0x4e20

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuneTimeoutMilli:I

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "-captionScreenTag"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->captionScreenTAG:Ljava/lang/String;

    .line 74
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nProgramFinishTime:J

    .line 77
    const/16 v0, 0xa

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->MIN_RECORD_SECOND:I

    .line 78
    const/4 v0, 0x3

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->DUP_RECORD_SECOND:I

    .line 79
    const/16 v0, 0x3c

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->RECORD_SAVE_TERM:I

    .line 80
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    .line 81
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bAutoRecordStarted:Z

    .line 82
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordPrepared:Z

    .line 83
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordFirstSave:Z

    .line 84
    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 87
    iput-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    .line 88
    const/16 v0, 0xa

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->RESUME_OVERLAY_SECOND:I

    .line 89
    const/16 v0, 0x7530

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->NO_SIGNAL_RECORD_STOP_MILLI_SECOND:I

    .line 104
    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    .line 130
    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    .line 131
    iput-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TivitTimerTask:Ljava/util/TimerTask;

    .line 132
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    .line 133
    iput v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    .line 134
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    .line 147
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->ASPECT_FIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    .line 150
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bHdMsgDisplayedForThisChannel:Z

    .line 156
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuningProc:Z

    .line 157
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dataReceive:Z

    .line 163
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    .line 175
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    .line 198
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineWidth:I

    .line 199
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineHeight:I

    .line 200
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tryToTuneCount:I

    .line 201
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdateTime:I

    .line 202
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    .line 203
    const/4 v0, 0x2

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->EPG_PROCESS_COUNT_PER_SECOND:I

    .line 204
    iput-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    .line 205
    iput-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastAirTimeMilli:J

    .line 215
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->serviceIdQueue:Ljava/util/Queue;

    .line 227
    iput v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentBatteryLevel:I

    .line 228
    iput v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentSignal:I

    .line 231
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangList:Ljava/util/List;

    .line 234
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 268
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

    .line 2457
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$3;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removeOSDMsg:Landroid/os/Handler;

    .line 2688
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$4;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeMsg:Landroid/os/Handler;

    .line 3026
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$5;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_RecordWeekSignalTimeout:Landroid/os/Handler;

    .line 3061
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$6;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$6;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilterReceiver:Landroid/content/BroadcastReceiver;

    .line 3103
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$7;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$7;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_TuneTimeout:Landroid/os/Handler;

    .line 3115
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$8;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$8;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getInfohandler:Landroid/os/Handler;

    .line 3199
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$9;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$9;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportMsg:Landroid/os/Handler;

    .line 3234
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$10;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$10;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineHandler:Landroid/os/Handler;

    .line 57
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
    .locals 1

    .prologue
    .line 128
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 2794
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setRecordTextAreaPosition(I)V

    return-void
.end method

.method static synthetic access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lcom/valups/brengine/BREngine;
    .locals 1

    .prologue
    .line 129
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    return-object v0
.end method

.method static synthetic access$12(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/SeekBar;
    .locals 1

    .prologue
    .line 124
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    return-object v0
.end method

.method static synthetic access$13(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$14(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;
    .locals 1

    .prologue
    .line 267
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    return-object v0
.end method

.method static synthetic access$15(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 175
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    return v0
.end method

.method static synthetic access$16(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)J
    .locals 2

    .prologue
    .line 87
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    return-wide v0
.end method

.method static synthetic access$17(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPhoneBattery:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$18(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 1865
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->markBufferingFailed()V

    return-void
.end method

.method static synthetic access$19(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 3115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getInfohandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2()Ljava/lang/String;
    .locals 1

    .prologue
    .line 58
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$20(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 226
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentBatteryCharging:Z

    return v0
.end method

.method static synthetic access$21(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)I
    .locals 1

    .prologue
    .line 227
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentBatteryLevel:I

    return v0
.end method

.method static synthetic access$22(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvBattery:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$23(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 226
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentBatteryCharging:Z

    return-void
.end method

.method static synthetic access$24(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 227
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentBatteryLevel:I

    return-void
.end method

.method static synthetic access$25(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/ImageView;
    .locals 1

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvSignal:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$26(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)I
    .locals 1

    .prologue
    .line 228
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentSignal:I

    return v0
.end method

.method static synthetic access$27(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 228
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentSignal:I

    return-void
.end method

.method static synthetic access$28(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Ljava/lang/StringBuffer;
    .locals 1

    .prologue
    .line 218
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportStrTitle:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$29(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Ljava/lang/StringBuffer;)V
    .locals 0

    .prologue
    .line 218
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportStrTitle:Ljava/lang/StringBuffer;

    return-void
.end method

.method static synthetic access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;
    .locals 1

    .prologue
    .line 100
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    return-object v0
.end method

.method static synthetic access$30(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Ljava/lang/StringBuffer;
    .locals 1

    .prologue
    .line 219
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportStrValue:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method static synthetic access$31(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Ljava/lang/StringBuffer;)V
    .locals 0

    .prologue
    .line 219
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportStrValue:Ljava/lang/StringBuffer;

    return-void
.end method

.method static synthetic access$32(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_QASupportAreaTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$33(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 115
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_QASupportAreaValue:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$34(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 3199
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportMsg:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$35(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 210
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isEnableRecord_Signal:Z

    return-void
.end method

.method static synthetic access$36(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 3046
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelRecordWeekSignalTimeoutTimer()V

    return-void
.end method

.method static synthetic access$37(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 2291
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelTuneTimeoutTimer()V

    return-void
.end method

.method static synthetic access$38(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 163
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    return-void
.end method

.method static synthetic access$39(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 157
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dataReceive:Z

    return v0
.end method

.method static synthetic access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 3483
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRecordingButton()V

    return-void
.end method

.method static synthetic access$40(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 163
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    return v0
.end method

.method static synthetic access$41(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 2267
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    return-void
.end method

.method static synthetic access$42(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 157
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dataReceive:Z

    return-void
.end method

.method static synthetic access$43(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 150
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bHdMsgDisplayedForThisChannel:Z

    return-void
.end method

.method static synthetic access$44(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)I
    .locals 1

    .prologue
    .line 133
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    return v0
.end method

.method static synthetic access$45(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 133
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    return-void
.end method

.method static synthetic access$46(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)I
    .locals 1

    .prologue
    .line 200
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tryToTuneCount:I

    return v0
.end method

.method static synthetic access$47(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 200
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tryToTuneCount:I

    return-void
.end method

.method static synthetic access$48(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 2286
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->postTuneTimeoutTimerStart()V

    return-void
.end method

.method static synthetic access$49(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
    .locals 1

    .prologue
    .line 97
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    return-object v0
.end method

.method static synthetic access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 3512
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleStartPlayButton()V

    return-void
.end method

.method static synthetic access$50(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 156
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuningProc:Z

    return v0
.end method

.method static synthetic access$51(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 1750
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->markBufferingEnded()V

    return-void
.end method

.method static synthetic access$52(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$53(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 3038
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->postRecordWeekSignalTimeoutTimerStart()V

    return-void
.end method

.method static synthetic access$54(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 1585
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->finishRecordedFilePlay()V

    return-void
.end method

.method static synthetic access$55(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 202
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    return-void
.end method

.method static synthetic access$56(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 198
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineWidth:I

    return-void
.end method

.method static synthetic access$57(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;I)V
    .locals 0

    .prologue
    .line 199
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineHeight:I

    return-void
.end method

.method static synthetic access$58(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 206
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    return v0
.end method

.method static synthetic access$59(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)I
    .locals 1

    .prologue
    .line 199
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineHeight:I

    return v0
.end method

.method static synthetic access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 3529
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handlePauseButton()V

    return-void
.end method

.method static synthetic access$60(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 150
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bHdMsgDisplayedForThisChannel:Z

    return v0
.end method

.method static synthetic access$61(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Z
    .locals 1

    .prologue
    .line 2120
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->checkHDChannelPlay()Z

    move-result v0

    return v0
.end method

.method static synthetic access$62(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 211
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->channelInfoUpdated:Z

    return-void
.end method

.method static synthetic access$63(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$64(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/RelativeLayout;
    .locals 1

    .prologue
    .line 104
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method static synthetic access$65(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 2483
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    return-void
.end method

.method static synthetic access$66(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V
    .locals 0

    .prologue
    .line 2488
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStop()V

    return-void
.end method

.method static synthetic access$67(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Ljava/util/Queue;
    .locals 1

    .prologue
    .line 215
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->serviceIdQueue:Ljava/util/Queue;

    return-object v0
.end method

.method static synthetic access$68(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Z)V
    .locals 0

    .prologue
    .line 212
    iput-boolean p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgProgramInfoUpdated:Z

    return-void
.end method

.method static synthetic access$69(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/FrameLayout;
    .locals 1

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mWeakSignalView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/widget/SeekBar;)V
    .locals 0

    .prologue
    .line 3540
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleOnStopTrackingTouch(Landroid/widget/SeekBar;)V

    return-void
.end method

.method static synthetic access$70(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$71(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Landroid/widget/ImageButton;
    .locals 1

    .prologue
    .line 121
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic access$72(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    return-object v0
.end method

.method static synthetic access$73(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;
    .locals 1

    .prologue
    .line 120
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    return-object v0
.end method

.method static synthetic access$74(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;
    .locals 1

    .prologue
    .line 119
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    return-object v0
.end method

.method static synthetic access$75(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;
    .locals 1

    .prologue
    .line 120
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    return-object v0
.end method

.method static synthetic access$76(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 1

    .prologue
    .line 220
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    return-object v0
.end method

.method static synthetic access$77(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;ZLjava/lang/Float;Ljava/lang/Integer;ZZ)V
    .locals 0

    .prologue
    .line 1015
    invoke-direct/range {p0 .. p5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showTooShortFileDurationDlg(ZLjava/lang/Float;Ljava/lang/Integer;ZZ)V

    return-void
.end method

.method static synthetic access$78(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Ljava/lang/Float;)V
    .locals 0

    .prologue
    .line 2300
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->channelSwipe(Ljava/lang/Float;)V

    return-void
.end method

.method static synthetic access$79(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Ljava/util/TimerTask;
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TivitTimerTask:Ljava/util/TimerTask;

    return-object v0
.end method

.method static synthetic access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/widget/SeekBar;)V
    .locals 0

    .prologue
    .line 3547
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleOnStartTrackingTouch(Landroid/widget/SeekBar;)V

    return-void
.end method

.method static synthetic access$80(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)Ljava/util/List;
    .locals 1

    .prologue
    .line 231
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangList:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/widget/SeekBar;IZ)V
    .locals 0

    .prologue
    .line 3553
    invoke-direct {p0, p1, p2, p3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleOnProgressChanged(Landroid/widget/SeekBar;IZ)V

    return-void
.end method

.method private cancelRecordWeekSignalTimeoutTimer()V
    .locals 2

    .prologue
    .line 3047
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_RecordWeekSignalTimeout:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 3048
    return-void
.end method

.method private cancelTuneTimeoutTimer()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 2292
    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tryToTuneCount:I

    .line 2293
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_TuneTimeout:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2294
    return-void
.end method

.method private channelSwipe(Ljava/lang/Float;)V
    .locals 3
    .param p1, "velocityX"    # Ljava/lang/Float;

    .prologue
    .line 2301
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSwipeTune(Z)V

    .line 2302
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v0

    .line 2303
    .local v0, "chIndex":I
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 2304
    add-int/lit8 v0, v0, 0x1

    .line 2305
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_0

    .line 2306
    const/4 v0, 0x0

    .line 2314
    :cond_0
    :goto_0
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startPlay(I)Z

    .line 2315
    return-void

    .line 2309
    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 2310
    if-gez v0, :cond_0

    .line 2311
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v0, v1, -0x1

    goto :goto_0
.end method

.method private checkHDChannelPlay()Z
    .locals 1

    .prologue
    .line 2121
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setHdChannelInfoToEngine()V

    .line 2123
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->displayHdChannelWarningNotifyDialog()V

    .line 2124
    const/4 v0, 0x1

    return v0
.end method

.method private clearRecordVariables()V
    .locals 2

    .prologue
    .line 2805
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    .line 2806
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 2807
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    .line 2808
    return-void
.end method

.method private displayHdChannelWarningNotifyDialog()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1127
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isHdChannelMsgShow()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1148
    :goto_0
    return-void

    .line 1130
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_1

    .line 1131
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1133
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1134
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1135
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_hd_channel"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1136
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_hd_channel_warn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1137
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setVisibleShowAgainOption(I)V

    .line 1138
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$38;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$38;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1147
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto :goto_0
.end method

.method private finishRecordedFilePlay()V
    .locals 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x1

    const/16 v5, 0x8

    const/4 v4, 0x0

    .line 1586
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1588
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->stopFilePlay()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1589
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "stop-file failed"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1624
    :goto_0
    return-void

    .line 1594
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1595
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1597
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setStartTime(Ljava/lang/CharSequence;)V

    .line 1598
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setFilePlayProgress(I)V

    .line 1600
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1601
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setFilePlayStatus(I)V

    .line 1602
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v1

    invoke-virtual {v1, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    .line 1603
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 1604
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setLastPlayPosition(J)V

    .line 1605
    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPaused(Z)V

    .line 1606
    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPlaying(Z)V

    .line 1607
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setWatched(Z)V

    .line 1608
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setWatchCompleted(Z)V

    .line 1610
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    .line 1611
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeStop()V

    .line 1612
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStop()V

    .line 1613
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1615
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1616
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1618
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 1619
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 1621
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1623
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method private handleOnProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 4
    .param p1, "seekBar"    # Landroid/widget/SeekBar;
    .param p2, "progress"    # I
    .param p3, "fromUser"    # Z

    .prologue
    .line 3554
    if-eqz p3, :cond_0

    .line 3555
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeStop()V

    .line 3557
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    int-to-long v2, p2

    invoke-static {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3559
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setStartTime(Ljava/lang/CharSequence;)V

    .line 3561
    :cond_0
    return-void
.end method

.method private handleOnStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 5
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 3548
    const-string v0, "DEBUG"

    const-string v1, "handleOnStartTrackingTouch : %d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3549
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pauseRecordedFilePlay()V

    .line 3550
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 3551
    return-void
.end method

.method private handleOnStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 5
    .param p1, "seekBar"    # Landroid/widget/SeekBar;

    .prologue
    .line 3541
    const-string v0, "DEBUG"

    const-string v1, "handleOnStopTrackingTouch : %d"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3542
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->jumpToRecordedFilePlay(I)V

    .line 3543
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 3544
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    .line 3545
    return-void
.end method

.method private handlePauseButton()V
    .locals 2

    .prologue
    .line 3532
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 3533
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 3534
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pauseRecordedFilePlay()V

    .line 3535
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    .line 3537
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    .line 3538
    return-void
.end method

.method private handleRecordingButton()V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 3484
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    if-eqz v0, :cond_1

    .line 3485
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopRecord()Z

    move-result v0

    if-nez v0, :cond_0

    move-object v0, p0

    move-object v3, v2

    move v4, v1

    move v5, v1

    .line 3486
    invoke-direct/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showTooShortFileDurationDlg(ZLjava/lang/Float;Ljava/lang/Integer;ZZ)V

    .line 3488
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v1, "record_start_button"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 3490
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setRecordingStop()V

    .line 3509
    :goto_0
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 3510
    :goto_1
    return-void

    .line 3492
    :cond_1
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bAutoRecordStarted:Z

    .line 3495
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v1, "record_stop_button"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 3497
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setRecordingStart()V

    .line 3499
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->prepareRecord()Z

    move-result v0

    if-nez v0, :cond_2

    .line 3500
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v1, "record_start_button"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 3502
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setRecordingStop()V

    goto :goto_1

    .line 3507
    :cond_2
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startRecord()V

    goto :goto_0
.end method

.method private handleRemoveOSDMsgStart()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 2484
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removeOSDMsg:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2485
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removeOSDMsg:Landroid/os/Handler;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2486
    return-void
.end method

.method private handleRemoveOSDMsgStop()V
    .locals 2

    .prologue
    .line 2489
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removeOSDMsg:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2490
    return-void
.end method

.method private handleStartPlayButton()V
    .locals 3

    .prologue
    .line 3513
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 3515
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 3516
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-nez v0, :cond_0

    .line 3527
    :goto_0
    return-void

    .line 3519
    :cond_0
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isPaused()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_1

    .line 3520
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startFilePlay(I)V

    .line 3521
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 3526
    :goto_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    goto :goto_0

    .line 3523
    :cond_1
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->resumeRecordedFile()V

    .line 3524
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    goto :goto_1
.end method

.method private hideSplashView()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 1934
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSwipeTune(Z)V

    .line 1935
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->loading_spinner:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    .line 1936
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1937
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1938
    return-void
.end method

.method private hideWeakSignalView()V
    .locals 2

    .prologue
    const/16 v1, 0x8

    .line 1951
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mWeakSignalView:Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1952
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1953
    return-void
.end method

.method private jumpToRecordedFilePlay(I)V
    .locals 10
    .param p1, "pos"    # I

    .prologue
    .line 1203
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v3, v6}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1205
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v2

    .line 1206
    .local v2, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-nez v2, :cond_0

    .line 1207
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "fail to get current file"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1262
    :goto_0
    return-void

    .line 1211
    :cond_0
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    if-eqz v3, :cond_1

    .line 1212
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->pauseFilePlay()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1213
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "file-pause failed"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1217
    :cond_1
    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isPaused()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1218
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "User request seek. but play finished. ignore"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1223
    :cond_2
    int-to-long v4, p1

    .line 1224
    .local v4, "posToJump":J
    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v0

    .line 1226
    .local v0, "dur":J
    const-wide/16 v6, 0x0

    cmp-long v3, v6, v0

    if-gez v3, :cond_4

    .line 1227
    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    .line 1228
    const-wide/16 v6, 0x3e8

    div-long/2addr v0, v6

    .line 1230
    const-wide/16 v6, 0xa

    sub-long v6, v0, v6

    cmp-long v3, v6, v4

    if-gez v3, :cond_3

    .line 1231
    const-wide/16 v6, 0xa

    sub-long v4, v0, v6

    .line 1233
    :cond_3
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "File\'s dur is vaild. p%d, d%d"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1235
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3, v4, v5}, Lcom/valups/brengine/BREngine;->setPositionFilePlay(J)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1236
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "move file position failed"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1241
    :cond_4
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v3}, Lcom/valups/brengine/BREngine;->restartFilePlay()Z

    move-result v3

    if-nez v3, :cond_5

    .line 1242
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "file-restart failed"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 1246
    :cond_5
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    const/16 v6, 0x8

    invoke-static {v3, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1247
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-static {v3, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1249
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    const/16 v6, 0x8

    invoke-virtual {v3, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 1250
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 1252
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setFilePlayStatus(I)V

    .line 1254
    const/4 v3, 0x1

    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1256
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPaused(Z)V

    .line 1257
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPlaying(Z)V

    .line 1259
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeStart()V

    .line 1261
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v3, v6}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_0
.end method

.method private markBufferingEnded()V
    .locals 7

    .prologue
    const/16 v6, 0x8

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1751
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFirstStarted:Z

    if-nez v1, :cond_1

    .line 1810
    :cond_0
    :goto_0
    return-void

    .line 1758
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1759
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isInitFilePlay:Z

    if-eqz v1, :cond_2

    .line 1760
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 1761
    .local v0, "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-eqz v0, :cond_0

    .line 1763
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1764
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setFilePlayMax(I)V

    .line 1766
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeMsg:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1767
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeMsg:Landroid/os/Handler;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1769
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1770
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1772
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 1773
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 1775
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationHHMMStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1777
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEndTime(Ljava/lang/CharSequence;)V

    .line 1779
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isInitFilePlay:Z

    .line 1780
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v1

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPlaying(Z)V

    .line 1781
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v1

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setWatched(Z)V

    .line 1782
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    .line 1784
    .end local v0    # "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    :cond_2
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1787
    :cond_3
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFirstStarted:Z

    .line 1788
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    .line 1789
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setMenuScanChannelsEnable()V

    .line 1790
    invoke-direct {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    .line 1792
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideWeakSignalView()V

    .line 1793
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideSplashView()V

    .line 1796
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isCaptionEnable()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1797
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1798
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showCaptionView()V

    .line 1806
    :goto_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0xa

    if-le v1, v2, :cond_0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getBackgroundPlayMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1807
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setAllMultiWindowButtonsEnabled(Z)V

    goto/16 :goto_0

    .line 1800
    :cond_4
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1801
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideCaptionView()V

    goto :goto_1
.end method

.method private markBufferingFailed()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 1866
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dataReceive:Z

    .line 1867
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    .line 1868
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    .line 1869
    invoke-direct {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    .line 1870
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 1871
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showWeakSignalView()V

    .line 1872
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideSplashView()V

    .line 1877
    :goto_0
    return-void

    .line 1874
    :cond_0
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setFailFilePlayInfo()V

    goto :goto_0
.end method

.method private markBufferingStarted()V
    .locals 3

    .prologue
    const/16 v1, 0x8

    const/4 v2, 0x0

    .line 1722
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    .line 1724
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1725
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideWeakSignalView()V

    .line 1728
    :cond_0
    invoke-direct {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    .line 1730
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 1733
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1734
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1735
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideCaptionView()V

    .line 1741
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showSplashView()V

    .line 1744
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xa

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getBackgroundPlayMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1745
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setAllMultiWindowButtonsEnabled(Z)V

    .line 1748
    :cond_1
    return-void
.end method

.method private pauseRecordedFilePlay()V
    .locals 5

    .prologue
    const/16 v4, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1151
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->pauseFilePlay()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1152
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "file-pause failed"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1173
    :goto_0
    return-void

    .line 1156
    :cond_0
    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1157
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePaused:Z

    .line 1159
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 1160
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPaused(Z)V

    .line 1161
    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPlaying(Z)V

    .line 1163
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1164
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1166
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 1167
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 1169
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setFilePlayStatus(I)V

    .line 1171
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 1172
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeStop()V

    goto :goto_0
.end method

.method private postRecordWeekSignalTimeoutTimerStart()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 3040
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_RecordWeekSignalTimeout:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3044
    :goto_0
    return-void

    .line 3043
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_RecordWeekSignalTimeout:Landroid/os/Handler;

    const-wide/16 v2, 0x7530

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0
.end method

.method private postTuneTimeoutTimerStart()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 2287
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_TuneTimeout:Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 2288
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handler_TuneTimeout:Landroid/os/Handler;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuneTimeoutMilli:I

    int-to-long v2, v1

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2289
    return-void
.end method

.method private prepareRecord()Z
    .locals 9

    .prologue
    const/4 v4, 0x0

    .line 2825
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v0

    .line 2826
    .local v0, "currentAirTime_for_record":J
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->buildNewFileProgram(J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v5

    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nextRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 2828
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "RECORD: PrepareString: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nextRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilePrepareString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2829
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nextRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilePrepareString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/valups/brengine/BREngine;->prepareRecord(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 2830
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "RECORD: Prepare record failed"

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2832
    const/4 v3, 0x0

    .line 2834
    .local v3, "isError":Z
    new-instance v2, Lcom/valups/brengine/T1Error;

    invoke-direct {v2}, Lcom/valups/brengine/T1Error;-><init>()V

    .line 2835
    .local v2, "err":Lcom/valups/brengine/T1Error;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v5, v2}, Lcom/valups/brengine/BREngine;->getLastError(Lcom/valups/brengine/T1Error;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2836
    iget v5, v2, Lcom/valups/brengine/T1Error;->errorCode:I

    const/16 v6, 0x1d

    if-ne v5, v6, :cond_0

    .line 2837
    const/4 v3, 0x1

    .line 2841
    :cond_0
    if-nez v3, :cond_1

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileLocation()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_1

    .line 2842
    const/4 v3, 0x1

    .line 2844
    :cond_1
    if-eqz v3, :cond_2

    .line 2845
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStorageShotAndRecordFailDlg()V

    .line 2847
    :cond_2
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->clearRecordVariables()V

    .line 2851
    .end local v2    # "err":Lcom/valups/brengine/T1Error;
    .end local v3    # "isError":Z
    :goto_0
    return v4

    :cond_3
    const/4 v4, 0x1

    goto :goto_0
.end method

.method private resizeVideoScreen(II)V
    .locals 3
    .param p1, "width"    # I
    .param p2, "height"    # I

    .prologue
    .line 2021
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    if-ne v1, p1, :cond_1

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-ne v1, p2, :cond_1

    .line 2040
    :cond_0
    :goto_0
    return-void

    .line 2024
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 2025
    .local v0, "params":Landroid/widget/FrameLayout$LayoutParams;
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 2026
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 2028
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2031
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2032
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenWidth()I

    move-result v1

    if-lt p1, v1, :cond_2

    .line 2033
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenWidth()I

    move-result v1

    const/16 v2, 0x28

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getDp(I)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastVideoScreenWidthInNonFullScreenMode:I

    goto :goto_0

    .line 2036
    :cond_2
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastVideoScreenWidthInNonFullScreenMode:I

    goto :goto_0
.end method

.method private restartRecord()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 2881
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordPrepared:Z

    if-nez v0, :cond_0

    .line 2889
    :goto_0
    return-void

    .line 2884
    :cond_0
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bAutoRecordStarted:Z

    .line 2886
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordFirstSave:Z

    invoke-direct {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->storeRecordInfo(ZZ)Z

    .line 2888
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->startRecord()V

    goto :goto_0
.end method

.method private resumeRecordedFile()V
    .locals 6

    .prologue
    const/16 v5, 0x8

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1176
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1178
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->resumeFilePlay()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1179
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "file-resume failed"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1200
    :goto_0
    return-void

    .line 1183
    :cond_0
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1184
    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePaused:Z

    .line 1186
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 1187
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPaused(Z)V

    .line 1188
    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPlaying(Z)V

    .line 1190
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1191
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1193
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 1194
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 1196
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setFilePlayStatus(I)V

    .line 1198
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 1199
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeStart()V

    goto :goto_0
.end method

.method private scheduleRecord()V
    .locals 10

    .prologue
    const-wide/16 v8, -0x1

    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 2911
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 2912
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    if-nez v2, :cond_1

    .line 2913
    iput-wide v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    .line 2931
    :goto_0
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "RECORD FINISH TIME: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2932
    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 2933
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "RECORD FINISH TIME: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    invoke-static {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2935
    :cond_0
    return-void

    .line 2915
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    const-wide/16 v4, 0x5

    add-long v0, v2, v4

    .line 2916
    .local v0, "nRecordSecond":J
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v3, "RECORD REMAIN SECOND: %d"

    new-array v4, v7, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v6

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2918
    const-wide/16 v2, 0xa

    cmp-long v2, v0, v2

    if-ltz v2, :cond_2

    .line 2919
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    goto :goto_0

    .line 2922
    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v4

    .line 2923
    const/16 v5, 0x14

    .line 2922
    invoke-virtual {v2, v3, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(III)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v2

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 2924
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    if-nez v2, :cond_3

    .line 2925
    iput-wide v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    goto/16 :goto_0

    .line 2927
    :cond_3
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    goto/16 :goto_0
.end method

.method private setBottomBarVisible(Z)V
    .locals 4
    .param p1, "value"    # Z

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 2269
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2270
    if-eqz p1, :cond_2

    .line 2271
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2272
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2284
    :cond_1
    :goto_0
    return-void

    .line 2274
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_0

    .line 2277
    :cond_3
    if-eqz p1, :cond_5

    .line 2278
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2279
    :cond_4
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_0

    .line 2281
    :cond_5
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_0
.end method

.method private setInitValue(I)V
    .locals 6
    .param p1, "index"    # I

    .prologue
    const-wide/16 v4, 0x0

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 1392
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1393
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopRecordedFilePlay()V

    .line 1394
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removePlayerEventHandler()V

    .line 1395
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setAirPlaymode(Z)V

    .line 1396
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addPlayEventHandler()V

    .line 1397
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v2}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    .line 1398
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    .line 1399
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setAirModeVisibility()V

    .line 1402
    :cond_0
    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastAirTimeMilli:J

    .line 1403
    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    .line 1404
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFirstStarted:Z

    .line 1405
    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    .line 1406
    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dataReceive:Z

    .line 1407
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuningProc:Z

    .line 1408
    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isEnableRecord_Signal:Z

    .line 1409
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 1410
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v1, "btn_rec_d"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1412
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEnableRecordButton(Z)V

    .line 1414
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    .line 1415
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentChInfo(I)V

    .line 1417
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    .line 1420
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 1421
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 1422
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1423
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1426
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_2

    .line 1427
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 1428
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1429
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1431
    :cond_2
    return-void
.end method

.method private setRecordTextAreaPosition(I)V
    .locals 3
    .param p1, "type"    # I

    .prologue
    const/4 v2, 0x0

    .line 2795
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 2797
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_recored_time_area:Landroid/view/ViewGroup;

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 2802
    :goto_0
    return-void

    .line 2800
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_recored_time_area:Landroid/view/ViewGroup;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayInfoAreaTop:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    goto :goto_0
.end method

.method private showTooShortFileDurationDlg(ZLjava/lang/Float;Ljava/lang/Integer;ZZ)V
    .locals 8
    .param p1, "isStopMedia"    # Z
    .param p2, "velocityX"    # Ljava/lang/Float;
    .param p3, "position"    # Ljava/lang/Integer;
    .param p4, "fromChannelEdit"    # Z
    .param p5, "fromSelectCountry"    # Z

    .prologue
    .line 1017
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_0

    .line 1018
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1019
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1020
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_record_failed"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1021
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_record_over_10sec"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1022
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1023
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;

    move-object v1, p0

    move v2, p1

    move-object v3, p3

    move-object v4, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$33;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;ZLjava/lang/Integer;Ljava/lang/Float;ZZ)V

    invoke-virtual {v7, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1048
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1049
    return-void
.end method

.method private showWeakSignalView()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 1941
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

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

    .line 1943
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mWeakSignalView:Landroid/widget/FrameLayout;

    invoke-static {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1944
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1945
    return-void
.end method

.method private startRecord()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 2858
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nextRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 2860
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0}, Lcom/valups/brengine/BREngine;->startRecord()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2861
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "RECORD: Start record failed"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2862
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->clearRecordVariables()V

    .line 2875
    :goto_0
    return-void

    .line 2866
    :cond_0
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordFirstSave:Z

    .line 2868
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->scheduleRecord()V

    .line 2870
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->clearRecordingStatus()V

    .line 2871
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_recored_time_area:Landroid/view/ViewGroup;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2872
    iput-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    .line 2874
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->forceMediaScanToPhone(Landroid/content/Context;)V

    goto :goto_0
.end method

.method private storeRecordInfo(ZZ)Z
    .locals 10
    .param p1, "bFirstSave"    # Z
    .param p2, "bFinalSave"    # Z

    .prologue
    .line 2944
    const/4 v4, 0x0

    .line 2946
    .local v4, "res":Z
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bFirstSave = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", bFinalSave = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2949
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "RECORD: RecordingFile: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v7, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilePlayString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2951
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x3e8

    add-long v0, v6, v8

    .line 2953
    .local v0, "duration":J
    const-wide/16 v6, 0x2710

    cmp-long v5, v0, v6

    if-gez v5, :cond_4

    .line 2954
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "RECORD: duration = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v8, 0x3e8

    div-long v8, v0, v8

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2956
    iget-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bAutoRecordStarted:Z

    if-nez v5, :cond_3

    const/4 v4, 0x0

    .line 2957
    :goto_0
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->deleteRecordedFile(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 2980
    :cond_0
    :goto_1
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    .line 2981
    if-eqz p2, :cond_1

    .line 2982
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->forceMediaScanToPhone(Landroid/content/Context;Ljava/lang/String;)V

    .line 2987
    :cond_1
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_2

    .line 2988
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v5

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v5

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v6

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    .line 2991
    :cond_2
    return v4

    .line 2956
    :cond_3
    const/4 v4, 0x1

    goto :goto_0

    .line 2959
    :cond_4
    const/4 v4, 0x1

    .line 2960
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    if-nez v5, :cond_5

    .line 2961
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setEmptyEpg(Z)V

    .line 2970
    :goto_2
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v5, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setRecordDurationMilli(J)V

    .line 2971
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v6

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v6

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setIsAudioOnly(Z)V

    .line 2972
    if-eqz p1, :cond_6

    .line 2973
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 2974
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v5

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->addToFirst(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 2975
    const/4 v5, 0x0

    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordFirstSave:Z

    goto :goto_1

    .line 2963
    :cond_5
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v6, v8

    iget-wide v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    add-long v2, v6, v8

    .line 2964
    .local v2, "nStartTime":J
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v5, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setEpgStartTimeMilli(J)V

    .line 2966
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setEpgEndTimeMilli(J)V

    .line 2967
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setProgramName(Ljava/lang/String;)V

    .line 2968
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setEmptyEpg(Z)V

    goto :goto_2

    .line 2978
    .end local v2    # "nStartTime":J
    :cond_6
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getRecordFileList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;

    move-result-object v5

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentRecordProgram:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->replaceFirst(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    goto/16 :goto_1
.end method

.method private updateEpgRecording()V
    .locals 7

    .prologue
    const/4 v6, 0x1

    .line 2814
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    .line 2815
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->scheduleRecord()V

    .line 2822
    :cond_0
    :goto_0
    return-void

    .line 2817
    :cond_1
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v2

    const-wide/16 v4, 0x3

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    .line 2818
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->prepareRecord()Z

    move-result v0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordPrepared:Z

    .line 2819
    :cond_2
    iget-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nRecordFinishTime:J

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 2820
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->restartRecord()V

    goto :goto_0
.end method


# virtual methods
.method public addPlayEventHandler()V
    .locals 7

    .prologue
    const/16 v1, 0x8

    const-wide/16 v2, 0x3e8

    const/4 v6, 0x0

    .line 1643
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    if-nez v0, :cond_3

    .line 1644
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1645
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isQASupport()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1646
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportArea:Landroid/widget/RelativeLayout;

    invoke-static {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1647
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportMsg:Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->removeMessages(I)V

    .line 1648
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportMsg:Landroid/os/Handler;

    invoke-virtual {v0, v6, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1651
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1652
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1654
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    if-nez v0, :cond_2

    .line 1655
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    .line 1656
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setTimerTask()V

    .line 1657
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    .line 1658
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TivitTimerTask:Ljava/util/TimerTask;

    move-wide v4, v2

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    .line 1662
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->addEventHandler(Landroid/os/Handler;)V

    .line 1663
    iput v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tryToTuneCount:I

    .line 1664
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    .line 1666
    :cond_3
    return-void
.end method

.method public addVideoView()V
    .locals 4

    .prologue
    .line 873
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 874
    .local v0, "viewGroup":Landroid/view/ViewGroup;
    if-eqz v0, :cond_0

    .line 875
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 877
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->addView(Landroid/view/View;I)V

    .line 878
    return-void
.end method

.method public applyOrientationLayout(I)V
    .locals 1
    .param p1, "orientation"    # I

    .prologue
    .line 2070
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->applyOrientationLayout(Z)V

    .line 2071
    return-void

    .line 2070
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public applyOrientationLayout(Z)V
    .locals 10
    .param p1, "fullscreen"    # Z

    .prologue
    const/4 v3, 0x2

    const/4 v4, 0x1

    const/high16 v7, 0x3f100000    # 0.5625f

    .line 2075
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setOverlayLayout(Z)V

    .line 2076
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setComponentStatusChange(Z)V

    .line 2077
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v6

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 2078
    if-eqz p1, :cond_0

    :goto_0
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSize(I)V

    .line 2105
    :goto_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSizeChangeButtonByAutoRotationSettings()V

    .line 2107
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelShowingOSD()V

    .line 2108
    return-void

    :cond_0
    move v3, v4

    .line 2078
    goto :goto_0

    .line 2081
    :cond_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v2, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2082
    .local v2, "w":I
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v0, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 2083
    .local v0, "h":I
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v1, v5, Landroid/content/res/Configuration;->orientation:I

    .line 2085
    .local v1, "o":I
    if-eqz p1, :cond_3

    .line 2087
    if-ne v1, v4, :cond_2

    .line 2088
    int-to-float v5, v2

    mul-float/2addr v5, v7

    float-to-int v0, v5

    .line 2099
    :cond_2
    :goto_2
    const-string v5, "DEBUG"

    const-string v6, "[f:%s, o:%d]w:%d h:%d"

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v7, v3

    const/4 v3, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v7, v3

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2101
    invoke-virtual {p0, v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSize(II)V

    goto :goto_1

    .line 2091
    :cond_3
    if-ne v1, v3, :cond_4

    .line 2092
    div-int/lit8 v5, v2, 0x2

    const/16 v6, 0x14

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getDp(I)I

    move-result v6

    sub-int v2, v5, v6

    .line 2093
    int-to-float v5, v2

    mul-float/2addr v5, v7

    float-to-int v0, v5

    .line 2094
    goto :goto_2

    .line 2095
    :cond_4
    const/16 v5, 0xa0

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getDp(I)I

    move-result v5

    sub-int/2addr v2, v5

    .line 2096
    int-to-float v5, v2

    mul-float/2addr v5, v7

    float-to-int v0, v5

    goto :goto_2
.end method

.method public cancelShowingOSD()V
    .locals 1

    .prologue
    .line 2451
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStop()V

    .line 2453
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideOSD()V

    .line 2454
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setRecordTextAreaPosition(I)V

    .line 2455
    return-void
.end method

.method public clearRecordingStatus()V
    .locals 2

    .prologue
    .line 3020
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_CALL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3022
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    .line 3023
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_record_time:Landroid/widget/TextView;

    const-string v1, "00:00:00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3024
    return-void
.end method

.method public closeMultiLangList()V
    .locals 2

    .prologue
    .line 3630
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    if-eqz v0, :cond_0

    .line 3631
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 3632
    :cond_0
    return-void
.end method

.method public displayCurrentTime()V
    .locals 6

    .prologue
    .line 1266
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1267
    .local v2, "time":J
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 1270
    .local v1, "now":Ljava/util/Date;
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1271
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v4, "HH:mm"

    invoke-direct {v0, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1273
    .local v0, "clock":Ljava/text/SimpleDateFormat;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTime:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1278
    :goto_0
    return-void

    .line 1275
    .end local v0    # "clock":Ljava/text/SimpleDateFormat;
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v4, "h:mm a"

    invoke-direct {v0, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1276
    .restart local v0    # "clock":Ljava/text/SimpleDateFormat;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTime:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public engineStop(Z)Z
    .locals 7
    .param p1, "isContinuePlay"    # Z

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1513
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    const-string v6, "engineStop()"

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1515
    if-nez p1, :cond_0

    .line 1516
    const/4 v4, -0x1

    iput v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    .line 1519
    :cond_0
    new-instance v0, Lcom/valups/brengine/T1Status;

    invoke-direct {v0}, Lcom/valups/brengine/T1Status;-><init>()V

    .line 1520
    .local v0, "st":Lcom/valups/brengine/T1Status;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v0}, Lcom/valups/brengine/BREngine;->getStatus(Lcom/valups/brengine/T1Status;)Z

    .line 1522
    iget-boolean v4, v0, Lcom/valups/brengine/T1Status;->isPlaying:Z

    if-nez v4, :cond_1

    .line 1541
    :goto_0
    return v2

    .line 1526
    :cond_1
    const/4 v1, 0x0

    .line 1528
    .local v1, "totalSleepTime":I
    :cond_2
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4}, Lcom/valups/brengine/BREngine;->stop()Z

    .line 1529
    const-wide/16 v4, 0x64

    invoke-static {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->Sleep(J)V

    .line 1530
    add-int/lit8 v1, v1, 0x64

    .line 1531
    const/16 v4, 0xbb8

    if-lt v1, v4, :cond_3

    .line 1535
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v4, "timeout occurred"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1538
    :cond_3
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v4, v0}, Lcom/valups/brengine/BREngine;->getStatus(Lcom/valups/brengine/T1Status;)Z

    .line 1539
    iget-boolean v4, v0, Lcom/valups/brengine/T1Status;->isPlaying:Z

    if-nez v4, :cond_2

    .line 1540
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-array v5, v3, [Ljava/lang/Object;

    const-string v6, "engineStop()"

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_RETURN(Ljava/lang/String;[Ljava/lang/Object;)V

    move v2, v3

    .line 1541
    goto :goto_0
.end method

.method public getAudioOnlyViewVisibility()I
    .locals 1

    .prologue
    .line 919
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    return v0
.end method

.method public getDp(F)F
    .locals 2
    .param p1, "dp"    # F

    .prologue
    .line 3564
    const/4 v0, 0x1

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v0, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    return v0
.end method

.method public getDp(I)I
    .locals 1
    .param p1, "dp"    # I

    .prologue
    .line 3568
    int-to-float v0, p1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getDp(F)F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getLastVideoScreenWidthInNonFullScreenMode()I
    .locals 1

    .prologue
    .line 859
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastVideoScreenWidthInNonFullScreenMode:I

    return v0
.end method

.method public getMoviePlayerFragmentView()Landroid/view/View;
    .locals 1

    .prologue
    .line 2297
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public getSizeMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    .locals 1

    .prologue
    .line 3480
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    return-object v0
.end method

.method public getVideoView()Landroid/view/View;
    .locals 1

    .prologue
    .line 869
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public getVideoViewVisibility()I
    .locals 1

    .prologue
    .line 865
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    return v0
.end method

.method public handleFileModeStart()V
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 2680
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeMsg:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2681
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeMsg:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 2682
    return-void
.end method

.method public handleFileModeStop()V
    .locals 2

    .prologue
    .line 2685
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeMsg:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2686
    return-void
.end method

.method public hideAudioOnlyView()V
    .locals 2

    .prologue
    .line 927
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 928
    return-void
.end method

.method public hideCaptionView()V
    .locals 2

    .prologue
    .line 1817
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mCaptionViewL:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1818
    return-void
.end method

.method public hideChannelSplashChannelAndProgramName()V
    .locals 3

    .prologue
    .line 906
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 907
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const-string v2, "loading_spinner"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 908
    .local v0, "loadingSpinner":Landroid/widget/ImageView;
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 909
    return-void
.end method

.method public hideFileOnlyView()V
    .locals 2

    .prologue
    .line 931
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 932
    return-void
.end method

.method public hideOSD()V
    .locals 2

    .prologue
    .line 2474
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2478
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setSystemBarVisibility(Z)V

    .line 2480
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->closeMultiLangList()V

    .line 2481
    return-void
.end method

.method public hideOverlayUI()V
    .locals 2

    .prologue
    .line 912
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 913
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->closeMultiLangList()V

    .line 915
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStop()V

    .line 916
    return-void
.end method

.method public hideVideoView()V
    .locals 2

    .prologue
    .line 881
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 882
    return-void
.end method

.method public initData()V
    .locals 1

    .prologue
    .line 443
    const/16 v0, 0x8

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->dpToPixelConverter(I)F

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->defaultRecordTextAreaTopPadding:F

    .line 444
    const/16 v0, 0xa

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->dpToPixelConverter(I)F

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->defaultRecordTextAreaLeftPadding:F

    .line 445
    const/16 v0, 0x52

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->dpToPixelConverter(I)F

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->moveRecordTextAreaTopPadding:F

    .line 446
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->defaultRecordTextAreaLeftPadding:F

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->moveRecordTextAreaLeftPadding:F

    .line 447
    return-void
.end method

.method public initLayout()V
    .locals 0

    .prologue
    .line 450
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->retrieveUIObjRefs()V

    .line 451
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->registerUIActionHandler()V

    .line 452
    return-void
.end method

.method public isChannelChangeEnable()Z
    .locals 1

    .prologue
    .line 170
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    return v0
.end method

.method public isChannelPlaying()Z
    .locals 2

    .prologue
    .line 181
    new-instance v0, Lcom/valups/brengine/T1Status;

    invoke-direct {v0}, Lcom/valups/brengine/T1Status;-><init>()V

    .line 182
    .local v0, "st":Lcom/valups/brengine/T1Status;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1, v0}, Lcom/valups/brengine/BREngine;->getStatus(Lcom/valups/brengine/T1Status;)Z

    .line 184
    iget-boolean v1, v0, Lcom/valups/brengine/T1Status;->isPlaying:Z

    return v1
.end method

.method public isDataReceive()Z
    .locals 1

    .prologue
    .line 160
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dataReceive:Z

    return v0
.end method

.method public isFilePlaying()Z
    .locals 1

    .prologue
    .line 191
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    return v0
.end method

.method public isPreparingPlay()Z
    .locals 1

    .prologue
    .line 153
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    return v0
.end method

.method public isRecording()Z
    .locals 1

    .prologue
    .line 195
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    return v0
.end method

.method public isSurfaceReceive()Z
    .locals 1

    .prologue
    .line 166
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->surfaceReceive:Z

    return v0
.end method

.method public loadAnimation()V
    .locals 4

    .prologue
    .line 544
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "loadAnimation() called."

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 545
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    const/high16 v2, 0x7f040000

    invoke-static {v1, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    .line 546
    .local v0, "rotation":Landroid/view/animation/Animation;
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 547
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->loading_spinner:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 548
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 378
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 379
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "onActivityCreated() Start"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 380
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setRetainInstance(Z)V

    .line 381
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "onActivityCreated() End"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 384
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 385
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->doStart()V

    .line 386
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->doResume()V

    .line 388
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 5
    .param p1, "inflater"    # Landroid/view/LayoutInflater;
    .param p2, "container"    # Landroid/view/ViewGroup;
    .param p3, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v4, 0x0

    .line 346
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 347
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "onCreateView() Start"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 349
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    .line 350
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->registerObserver(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;)V

    .line 352
    const-string v0, "fragment_movie_player"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    .line 353
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 355
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 356
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTvnbEngine()Lcom/valups/brengine/BREngine;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    .line 358
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->setVolumeControlStream(I)V

    .line 360
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->initLayout()V

    .line 361
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->initData()V

    .line 362
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->prepareToLoad()V

    .line 364
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    const-wide/16 v2, 0x7d0

    invoke-direct {v0, p0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;J)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    .line 365
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;->start()V

    .line 369
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setIsMoviePlayerFragmentOnCreateViewDone(Z)V

    .line 372
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "onCreateView() End"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 373
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    return-object v0
.end method

.method public onDestroyView()V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 426
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDestroyView Call"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 427
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onDestroyView()V

    .line 429
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 430
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;->interrupt()V

    .line 431
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdaterThread:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;

    iput-boolean v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$EpgUpdaterThread;->done:Z

    .line 434
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerStateObserver:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->unregisterObserver(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$PlayerStateObserver;)V

    .line 436
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 438
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopNotification(I)V

    .line 439
    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopNotification(I)V

    .line 440
    return-void
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 416
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onPause()V

    .line 417
    return-void
.end method

.method public onResume()V
    .locals 6

    .prologue
    const/4 v3, 0x1

    const/4 v5, 0x0

    .line 398
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onResume()V

    .line 401
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 402
    .local v0, "currentViewGroup":Landroid/view/ViewGroup;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    if-eq v0, v1, :cond_0

    .line 405
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "[%s] currentViewGroup != mParentScreen"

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

    .line 406
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getTivizenService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v1, v2, v3, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;->moveVideoViewToViewGroup(Landroid/view/View;Landroid/view/ViewGroup;I)V

    .line 412
    :goto_0
    return-void

    .line 409
    :cond_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "[%s] currentViewGroup == mParentScreen"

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

    goto :goto_0
.end method

.method public onStart()V
    .locals 0

    .prologue
    .line 392
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStart()V

    .line 394
    return-void
.end method

.method public onStop()V
    .locals 0

    .prologue
    .line 421
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragment;->onStop()V

    .line 422
    return-void
.end method

.method public openMultiLangList()V
    .locals 23

    .prologue
    .line 3573
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    move-object/from16 v17, v0

    if-nez v17, :cond_0

    .line 3574
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    move-object/from16 v17, v0

    const-string v18, "multiLangList"

    invoke-static/range {v18 .. v18}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v18

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/ListView;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    .line 3575
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    move-object/from16 v17, v0

    new-instance v18, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MultiLangItemAdapter;

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangList:Ljava/util/List;

    move-object/from16 v20, v0

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    invoke-direct {v0, v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MultiLangItemAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 3577
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    move-object/from16 v17, v0

    new-instance v18, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$42;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$42;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 3588
    :cond_0
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangList:Ljava/util/List;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->clear()V

    .line 3590
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/valups/brengine/BREngine;->getMultiSoundLangInfo()Lcom/valups/brengine/multisound/MultiSoundLangInfo;

    move-result-object v10

    .line 3591
    .local v10, "msli":Lcom/valups/brengine/multisound/MultiSoundLangInfo;
    if-eqz v10, :cond_1

    .line 3592
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    iget v0, v10, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mNumberOfLang:I

    move/from16 v17, v0

    move/from16 v0, v17

    if-lt v6, v0, :cond_3

    .line 3597
    .end local v6    # "i":I
    :cond_1
    const/4 v9, 0x0

    .line 3598
    .local v9, "max":F
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangList:Ljava/util/List;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :cond_2
    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-nez v18, :cond_4

    .line 3614
    const/16 v17, 0x2

    move/from16 v0, v17

    new-array v7, v0, [I

    .line 3615
    .local v7, "location":[I
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiAudioBtn:Landroid/widget/ImageButton;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v7}, Landroid/widget/ImageButton;->getLocationOnScreen([I)V

    .line 3616
    const-string v17, "DEBUG"

    const-string v18, "(%d %d)"

    const/16 v19, 0x2

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    const/16 v21, 0x0

    aget v21, v7, v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v19, v20

    const/16 v20, 0x1

    const/16 v21, 0x1

    aget v21, v7, v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v19, v20

    invoke-static/range {v17 .. v19}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3618
    const/16 v17, 0x0

    aget v17, v7, v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiAudioBtn:Landroid/widget/ImageButton;

    move-object/from16 v18, v0

    invoke-virtual/range {v18 .. v18}, Landroid/widget/ImageButton;->getWidth()I

    move-result v18

    add-int v13, v17, v18

    .line 3619
    .local v13, "paddingRight":I
    const-string v17, "DEBUG"

    const-string v18, "padding : %d"

    const/16 v19, 0x1

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    const/16 v20, 0x0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v19, v20

    invoke-static/range {v17 .. v19}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3621
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Landroid/widget/LinearLayout$LayoutParams;

    .line 3622
    .local v14, "params":Landroid/widget/LinearLayout$LayoutParams;
    float-to-int v0, v9

    move/from16 v17, v0

    const/16 v18, 0x48

    move-object/from16 v0, p0

    move/from16 v1, v18

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getDp(I)I

    move-result v18

    add-int v17, v17, v18

    move/from16 v0, v17

    iput v0, v14, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 3624
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v17

    check-cast v17, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MultiLangItemAdapter;

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MultiLangItemAdapter;->notifyDataSetChanged()V

    .line 3626
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangListView:Landroid/widget/ListView;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ListView;->setVisibility(I)V

    .line 3627
    return-void

    .line 3593
    .end local v7    # "location":[I
    .end local v9    # "max":F
    .end local v13    # "paddingRight":I
    .end local v14    # "params":Landroid/widget/LinearLayout$LayoutParams;
    .restart local v6    # "i":I
    :cond_3
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->multiLangList:Ljava/util/List;

    move-object/from16 v17, v0

    iget-object v0, v10, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mLangCodeList:[I

    move-object/from16 v18, v0

    aget v18, v18, v6

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-interface/range {v17 .. v18}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3592
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 3598
    .end local v6    # "i":I
    .restart local v9    # "max":F
    :cond_4
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Integer;

    .line 3599
    .local v16, "x":Ljava/lang/Integer;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v18

    invoke-static/range {v18 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->getAudioEnc(I)Ljava/lang/String;

    move-result-object v5

    .line 3600
    .local v5, "enc":Ljava/lang/String;
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    .line 3601
    .local v12, "p":Landroid/graphics/Paint;
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-object/from16 v18, v0

    const v19, 0x1030044

    const/16 v20, 0x1

    move/from16 v0, v20

    new-array v0, v0, [I

    move-object/from16 v20, v0

    const/16 v21, 0x0

    const v22, 0x1010095

    aput v22, v20, v21

    invoke-virtual/range {v18 .. v20}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v4

    .line 3602
    .local v4, "a":Landroid/content/res/TypedArray;
    const/16 v18, 0x0

    const/16 v19, -0x1

    move/from16 v0, v18

    move/from16 v1, v19

    invoke-virtual {v4, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v15

    .line 3603
    .local v15, "textSize":I
    int-to-float v0, v15

    move/from16 v18, v0

    move/from16 v0, v18

    invoke-virtual {v12, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 3604
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    invoke-static {v0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/MultiAudio;->getEncodeDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 3605
    .local v11, "name":Ljava/lang/String;
    invoke-virtual {v12, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    .line 3607
    .local v8, "m":F
    const-string v18, "DEBUG"

    const-string v19, "[%s] name:%s => %f"

    const/16 v20, 0x3

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v20, v0

    const/16 v21, 0x0

    aput-object v5, v20, v21

    const/16 v21, 0x1

    aput-object v11, v20, v21

    const/16 v21, 0x2

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v22

    aput-object v22, v20, v21

    invoke-static/range {v18 .. v20}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3609
    cmpl-float v18, v8, v9

    if-lez v18, :cond_2

    .line 3610
    move v9, v8

    goto/16 :goto_1
.end method

.method public playerScreenUIUpdater()V
    .locals 10

    .prologue
    const-wide/16 v6, 0x0

    const/4 v5, 0x3

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 2493
    const/4 v0, 0x0

    .line 2495
    .local v0, "bUiChanged":Z
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2496
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2497
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v4, "btn_fullscreen_d"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2522
    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 2523
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSizeChangeButtonByAutoRotationSettings()V

    .line 2526
    :cond_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v3

    if-ne v3, v5, :cond_7

    .line 2615
    :cond_2
    :goto_1
    return-void

    .line 2499
    :cond_3
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v3

    if-ne v3, v5, :cond_5

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v3

    if-nez v3, :cond_5

    .line 2500
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v3

    if-gez v3, :cond_4

    .line 2501
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2502
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v4, "btn_fullscreen_d"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2503
    const/4 v0, 0x1

    .line 2504
    goto :goto_0

    :cond_4
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2505
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v9}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2506
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v4, "full_screen_button"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2507
    const/4 v0, 0x1

    .line 2509
    goto :goto_0

    :cond_5
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v3

    if-eq v3, v5, :cond_0

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2510
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v3

    if-gez v3, :cond_6

    .line 2511
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2512
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v4, "btn_fullscreen_d"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2513
    const/4 v0, 0x1

    .line 2514
    goto :goto_0

    :cond_6
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2515
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v9}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2516
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v4, "full_screen_button"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2517
    const/4 v0, 0x1

    goto/16 :goto_0

    .line 2529
    :cond_7
    const/4 v2, 0x0

    .line 2530
    .local v2, "needUIUpdate":Z
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdateTime:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdateTime:I

    .line 2532
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    if-nez v3, :cond_2

    .line 2536
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isDeviceNotconnect()Z

    move-result v3

    if-nez v3, :cond_2

    .line 2539
    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    cmp-long v3, v4, v6

    if-nez v3, :cond_8

    .line 2540
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    if-nez v3, :cond_8

    .line 2542
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v4, "RECORD: Change to start_button"

    new-array v5, v8, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2543
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v4, "record_start_button"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2544
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setRecordingStop()V

    .line 2547
    :cond_8
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v4

    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    .line 2550
    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    cmp-long v3, v4, v6

    if-lez v3, :cond_9

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v4

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_9

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v3

    if-nez v3, :cond_9

    .line 2551
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v4

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v1

    .line 2552
    .local v1, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateIplateAirProgress(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    .line 2555
    .end local v1    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_9
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    if-eqz v3, :cond_b

    .line 2556
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateRecordingStatus()V

    .line 2557
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateEpgRecording()V

    .line 2579
    :cond_a
    :goto_2
    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    cmp-long v3, v4, v6

    if-nez v3, :cond_d

    .line 2580
    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastAirTimeMilli:J

    goto/16 :goto_1

    .line 2560
    :cond_b
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isEnableRecord_Signal:Z

    if-eqz v3, :cond_c

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v3

    if-nez v3, :cond_c

    .line 2562
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_a

    .line 2563
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v4, "record_start_button"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2564
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v9}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2566
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v3, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEnableRecordButton(Z)V

    goto :goto_2

    .line 2570
    :cond_c
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 2571
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v4, "btn_rec_d"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2572
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2574
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v3, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEnableRecordButton(Z)V

    goto :goto_2

    .line 2584
    :cond_d
    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    iput-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastAirTimeMilli:J

    .line 2588
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    const/16 v4, 0xa

    if-lt v3, v4, :cond_e

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v3

    if-nez v3, :cond_2

    .line 2596
    :cond_e
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgProgramInfoUpdated:Z

    if-nez v3, :cond_f

    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->channelInfoUpdated:Z

    if-eqz v3, :cond_10

    :cond_f
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdateTime:I

    iget v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    if-lt v3, v4, :cond_10

    .line 2597
    iput-boolean v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgProgramInfoUpdated:Z

    .line 2598
    iput-boolean v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->channelInfoUpdated:Z

    .line 2599
    const/4 v2, 0x1

    .line 2600
    iput v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->epgUpdateTime:I

    .line 2601
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    const/16 v4, 0x1e

    if-ge v3, v4, :cond_10

    .line 2602
    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->UI_UPDATE_INTERVAL:I

    .line 2606
    :cond_10
    iget-wide v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nProgramFinishTime:J

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-gez v3, :cond_11

    .line 2607
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v4, "FINISH  TIME: %d"

    new-array v5, v9, [Ljava/lang/Object;

    iget-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nProgramFinishTime:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2608
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v4, "CURRENT TIME: %d"

    new-array v5, v9, [Ljava/lang/Object;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2609
    const/4 v2, 0x1

    .line 2612
    :cond_11
    if-eqz v2, :cond_2

    .line 2613
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateUIEpg()V

    goto/16 :goto_1
.end method

.method public prepareToLoad()V
    .locals 10

    .prologue
    const/16 v9, 0x32

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v6, -0x2

    const/4 v5, 0x0

    .line 821
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Lcom/valups/brengine/BREngine;->setVideoView(Landroid/view/View;)Z

    .line 824
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mCaptionViewL:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->captionScreenTAG:Ljava/lang/String;

    invoke-virtual {v2, v3, v8, v4}, Lcom/valups/brengine/BREngine;->setView(Landroid/view/View;ILjava/lang/Object;)Z

    .line 825
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mCaptionViewL:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->captionScreenTAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 826
    .local v0, "captionTextView":Landroid/widget/TextView;
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v8, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 827
    const v2, -0xf0f10

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 828
    const/high16 v2, 0x40600000    # 3.5f

    const/high16 v3, -0x1000000

    invoke-virtual {v0, v2, v5, v5, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 829
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 830
    .local v1, "flp":Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, 0x5

    invoke-virtual {v1, v9, v7, v9, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 831
    const/16 v2, 0x51

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 832
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 833
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 836
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    .line 837
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 838
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 840
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 841
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 842
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.TIME_TICK"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 843
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.TIME_SET"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 844
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 847
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->displayCurrentTime()V

    .line 848
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->registerInfoReceiver()V

    .line 849
    return-void
.end method

.method public refreshOverlayChannelList()Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 1500
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 1501
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1502
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1505
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getChannelList(I)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 1506
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1507
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1509
    return v3
.end method

.method public registerInfoReceiver()V
    .locals 4

    .prologue
    .line 3056
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilterReceiver:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3058
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getInfohandler:Landroid/os/Handler;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 3059
    return-void
.end method

.method public registerUIActionHandler()V
    .locals 7

    .prologue
    .line 552
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;)V

    .line 553
    .local v1, "gestureListener":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$MoviePlayerGestureListener;
    new-instance v0, Landroid/view/GestureDetector;

    invoke-direct {v0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/view/GestureDetector$OnGestureListener;)V

    .line 555
    .local v0, "gestureDetector":Landroid/view/GestureDetector;
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$11;

    invoke-direct {v3, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$11;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/view/GestureDetector;)V

    .line 564
    .local v3, "touchListener":Landroid/view/View$OnTouchListener;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiWindowBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$12;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$12;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 573
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayVolumeBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$13;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$13;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 582
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$14;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$14;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 591
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$15;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$15;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 603
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$16;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$16;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 616
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayInfoAreaTop:Landroid/widget/LinearLayout;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$17;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$17;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 628
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v6, "cell_overlay_channel_name"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v4, p0, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/content/Context;I)V

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    .line 629
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v6, "cell_overlay_channel_name"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v4, p0, v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Landroid/content/Context;I)V

    iput-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    .line 631
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$18;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$18;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 647
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$19;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$19;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 659
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$20;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$20;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 677
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$21;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$21;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 689
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$22;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$22;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 698
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$23;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$23;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 706
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$24;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$24;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 713
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$25;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$25;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 727
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$26;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$26;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 748
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$27;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$27;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 771
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$28;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$28;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 790
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->loadSizeMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    move-result-object v2

    .line 791
    .local v2, "mode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    if-eqz v2, :cond_1

    .end local v2    # "mode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    :goto_0
    iput-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    .line 792
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    sget-object v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->SCREEN_FIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    if-ne v4, v6, :cond_2

    const/4 v4, 0x1

    :goto_1
    invoke-virtual {v5, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 793
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$29;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$29;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 805
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 806
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 808
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v4, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 809
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mTouchWrapper:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 811
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiAudioBtn:Landroid/widget/ImageButton;

    new-instance v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$30;

    invoke-direct {v5, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$30;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 818
    return-void

    .line 791
    .restart local v2    # "mode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    :cond_1
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->ASPECT_FIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    goto :goto_0

    .line 792
    .end local v2    # "mode":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;
    :cond_2
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public relocateVideoScreen(II)V
    .locals 16
    .param p1, "screenMaxWidth"    # I
    .param p2, "screenMaxHeight"    # I

    .prologue
    .line 1988
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v11

    iget v11, v11, Landroid/content/res/Configuration;->orientation:I

    const/4 v12, 0x1

    if-ne v11, v12, :cond_1

    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->isFullscreen()Z

    move-result v11

    if-eqz v11, :cond_1

    const/4 v2, 0x1

    .line 1989
    .local v2, "portraitAndFullscreen":Z
    :goto_0
    if-nez v2, :cond_2

    move-object/from16 v0, p0

    iget-object v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    sget-object v12, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->SCREEN_FIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    if-eq v11, v12, :cond_0

    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineWidth:I

    if-eqz v11, :cond_0

    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineHeight:I

    if-nez v11, :cond_2

    .line 1990
    :cond_0
    invoke-direct/range {p0 .. p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->resizeVideoScreen(II)V

    .line 2015
    :goto_1
    return-void

    .line 1988
    .end local v2    # "portraitAndFullscreen":Z
    :cond_1
    const/4 v2, 0x0

    goto :goto_0

    .line 1998
    .restart local v2    # "portraitAndFullscreen":Z
    :cond_2
    move/from16 v0, p1

    int-to-double v12, v0

    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineWidth:I

    int-to-double v14, v11

    div-double v8, v12, v14

    .line 1999
    .local v8, "tempRatioWidth":D
    move/from16 v0, p2

    int-to-double v12, v0

    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineHeight:I

    int-to-double v14, v11

    div-double v6, v12, v14

    .line 2001
    .local v6, "tempRatioHeight":D
    cmpl-double v11, v8, v6

    if-lez v11, :cond_3

    .line 2002
    move-wide v4, v6

    .line 2006
    .local v4, "resizeRatio":D
    :goto_2
    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineWidth:I

    int-to-double v12, v11

    mul-double/2addr v12, v4

    double-to-int v10, v12

    .line 2007
    .local v10, "videoScreenWidth":I
    move-object/from16 v0, p0

    iget v11, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->videoScreenSizeFromEngineHeight:I

    int-to-double v12, v11

    mul-double/2addr v12, v4

    double-to-int v3, v12

    .line 2014
    .local v3, "videoScreenHeight":I
    move-object/from16 v0, p0

    invoke-direct {v0, v10, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->resizeVideoScreen(II)V

    goto :goto_1

    .line 2004
    .end local v3    # "videoScreenHeight":I
    .end local v4    # "resizeRatio":D
    .end local v10    # "videoScreenWidth":I
    :cond_3
    move-wide v4, v8

    .restart local v4    # "resizeRatio":D
    goto :goto_2
.end method

.method public removePlayerEventHandler()V
    .locals 6

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 1669
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    if-nez v0, :cond_0

    .line 1718
    :goto_0
    return-void

    .line 1671
    :cond_0
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    .line 1673
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1674
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isQASupport()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1675
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportArea:Landroid/widget/RelativeLayout;

    invoke-static {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1676
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportMsg:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 1680
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1681
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1694
    :goto_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    if-eqz v0, :cond_2

    .line 1695
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1696
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TivitTimerTask:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 1697
    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->playerTimer:Ljava/util/Timer;

    .line 1698
    iput-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TivitTimerTask:Ljava/util/TimerTask;

    .line 1700
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->loading_spinner:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 1701
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->loading_spinner:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->clearAnimation()V

    .line 1704
    :cond_3
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideWeakSignalView()V

    .line 1705
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideSplashView()V

    .line 1708
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelTuneTimeoutTimer()V

    .line 1709
    iput-boolean v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    .line 1711
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/valups/brengine/BREngine;->removeEventHandler(Landroid/os/Handler;)V

    .line 1712
    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addEngineCount:I

    .line 1713
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 1714
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1716
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 1717
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    goto :goto_0

    .line 1685
    :cond_4
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvSignal:Landroid/widget/ImageView;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1686
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants;->getPackageId()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    move-result-object v0

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;->EU_DVBT_WIFI:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/constants/Constants$PACKAGE_ID;

    if-ne v0, v1, :cond_5

    .line 1687
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvBattery:Landroid/widget/ImageView;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1691
    :goto_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0, v4}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    .line 1692
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    goto :goto_1

    .line 1689
    :cond_5
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvBattery:Landroid/widget/ImageView;

    invoke-static {v0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_2
.end method

.method public requestEPGUpdate(I)V
    .locals 2
    .param p1, "serviceId"    # I

    .prologue
    .line 3728
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->serviceIdQueue:Ljava/util/Queue;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Queue;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3729
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->serviceIdQueue:Ljava/util/Queue;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 3730
    :cond_0
    return-void
.end method

.method public retrieveUIObjRefs()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/16 v2, 0x8

    .line 455
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "parent_layout"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentLayout:Landroid/widget/LinearLayout;

    .line 456
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "parent_screen"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    .line 457
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "video_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    .line 458
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "touch_wrapper"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mTouchWrapper:Landroid/widget/FrameLayout;

    .line 459
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "channel_splash_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    .line 460
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "weak_signal_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mWeakSignalView:Landroid/widget/FrameLayout;

    .line 461
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "audio_only_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    .line 462
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "file_only_view"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    .line 463
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "caption_view_landscape"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mCaptionViewL:Landroid/widget/FrameLayout;

    .line 464
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "QASupportArea"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->QASupportArea:Landroid/widget/RelativeLayout;

    .line 465
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_QASupportAreaTitle"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_QASupportAreaTitle:Landroid/widget/TextView;

    .line 466
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "text_QASupportAreaValue"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_QASupportAreaValue:Landroid/widget/TextView;

    .line 467
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_file_play_progress_area"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_play_progress_area:Landroid/widget/FrameLayout;

    .line 468
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_recored_time_area"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_recored_time_area:Landroid/view/ViewGroup;

    .line 469
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_info_area"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    .line 470
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_channel_title"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    .line 471
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_program_title"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    .line 472
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_program_datetime"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    .line 473
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayStatusInfoArea"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStatusInfoArea:Landroid/widget/RelativeLayout;

    .line 474
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_tv_signal"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvSignal:Landroid/widget/ImageView;

    .line 475
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_tv_battery"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvBattery:Landroid/widget/ImageView;

    .line 476
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_time"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTime:Landroid/widget/TextView;

    .line 477
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_phone_battery"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPhoneBattery:Landroid/widget/ImageView;

    .line 478
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "horizontalVideolistview"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    .line 479
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "horizontalRadiolistview"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    .line 480
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_file_current_time"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    .line 481
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_file_duration_time"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    .line 482
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayChannelTvBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    .line 483
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayChannelRadioBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    .line 484
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlaySizeModeBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    .line 486
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayMultiWindowBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiWindowBtn:Landroid/widget/ImageButton;

    .line 487
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setOverlayMultiWindowBtnEnabled(Z)V

    .line 488
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xa

    if-gt v0, v1, :cond_0

    .line 490
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiWindowBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 493
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayVolumeBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayVolumeBtn:Landroid/widget/ImageButton;

    .line 494
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayRecordBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    .line 495
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayStartBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    .line 496
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayPauseBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    .line 497
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayScreenBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    .line 498
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayMultiAudioBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiAudioBtn:Landroid/widget/ImageButton;

    .line 500
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiAudioBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 502
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayCaptionOffBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOnBtn:Landroid/widget/ImageButton;

    .line 503
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlayCaptionOnBtn"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayCaptionOffBtn:Landroid/widget/ImageButton;

    .line 505
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "seek_bar"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    .line 507
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_info_area_top"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayInfoAreaTop:Landroid/widget/LinearLayout;

    .line 508
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "overlay_record_time"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_record_time:Landroid/widget/TextView;

    .line 509
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "bottombar"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    .line 512
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "loading_spinner"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->loading_spinner:Landroid/widget/ImageView;

    .line 514
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 515
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    const-string v1, "btn_rec_d"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 516
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 517
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v1, "btn_fullscreen_d"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 519
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 520
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 521
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mWeakSignalView:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 523
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 524
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStatusInfoArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 526
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 529
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mRootView:Landroid/view/View;

    const-string v1, "dvbt2_logo_layout"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dvbt2_logo_layout:Landroid/widget/FrameLayout;

    .line 539
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dvbt2_logo_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 541
    return-void
.end method

.method public setAirModeVisibility()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    const/4 v1, 0x0

    .line 1956
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvSignal:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1957
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1958
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1959
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1960
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1961
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1962
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_record_time:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1963
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1964
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1966
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_play_progress_area:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1968
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->showAirModeControllers()V

    .line 1969
    return-void
.end method

.method public setChannelSplashChannelName(Ljava/lang/String;)V
    .locals 3
    .param p1, "channelName"    # Ljava/lang/String;

    .prologue
    .line 889
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const-string v2, "channelName"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 890
    .local v0, "channelNameTextView":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 891
    return-void
.end method

.method public setChannelSplashProgramName(Ljava/lang/String;)V
    .locals 3
    .param p1, "programName"    # Ljava/lang/String;

    .prologue
    .line 894
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const-string v2, "programName"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 895
    .local v0, "programNameTextView":Landroid/widget/TextView;
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 896
    return-void
.end method

.method public setComponentStatusChange(Z)V
    .locals 4
    .param p1, "fullscreen"    # Z

    .prologue
    const/4 v3, 0x0

    const/16 v2, 0x8

    .line 2170
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2171
    if-eqz p1, :cond_1

    .line 2172
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2173
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2174
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2182
    :cond_0
    :goto_0
    if-eqz p1, :cond_2

    .line 2183
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v1, "small_screen_button"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2194
    :goto_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->dvbt2_logo_layout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2196
    return-void

    .line 2176
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2177
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2178
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 2185
    :cond_2
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const-string v1, "full_screen_button"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto :goto_1
.end method

.method public setFailFilePlayInfo()V
    .locals 6

    .prologue
    const/16 v5, 0x8

    const/4 v4, 0x0

    .line 2215
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->cancelTuneTimeoutTimer()V

    .line 2216
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bPreparingPlay:Z

    .line 2217
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopRecordedFilePlay()V

    .line 2218
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideSplashView()V

    .line 2219
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 2220
    .local v0, "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-eqz v0, :cond_0

    .line 2221
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2222
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationHHMMStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2228
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEndTime(Ljava/lang/CharSequence;)V

    .line 2230
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2231
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    const-string v2, "00:00:00"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2233
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setFilePlayMax(I)V

    .line 2234
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setFilePlayProgress(I)V

    .line 2235
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setStartTime(Ljava/lang/CharSequence;)V

    .line 2237
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2238
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2239
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2240
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2242
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 2243
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v1, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 2245
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    .line 2246
    return-void

    .line 2224
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2225
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    const-string v2, "00:00:00"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public setFileInitUI()V
    .locals 8

    .prologue
    const/16 v7, 0x8

    const/4 v6, 0x0

    .line 1821
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 1822
    .local v0, "fileProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1823
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bottomBar:Landroid/widget/LinearLayout;

    invoke-static {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1826
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    .line 1827
    if-nez v0, :cond_0

    .line 1828
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setInitRecordFileInfo()V

    .line 1863
    :goto_0
    return-void

    .line 1830
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v4

    long-to-int v3, v4

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1831
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getLastPlayPosition()J

    move-result-wide v2

    long-to-int v1, v2

    .line 1832
    .local v1, "pos":I
    if-nez v1, :cond_1

    .line 1833
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v2

    long-to-int v1, v2

    .line 1835
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1837
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getMax()I

    move-result v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setFilePlayMax(I)V

    .line 1838
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getProgress()I

    move-result v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setFilePlayProgress(I)V

    .line 1840
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1841
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v2, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1843
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v2, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPlayButton(I)V

    .line 1844
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v2, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setVisibilityPauseButton(I)V

    .line 1846
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1847
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1848
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    const-string v3, "caption_unknown"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1849
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    const-string v3, "--:--:--~--:--:--"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1856
    :goto_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    int-to-long v4, v1

    invoke-static {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1857
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationHHMMStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1859
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setStartTime(Ljava/lang/CharSequence;)V

    .line 1860
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEndTime(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 1851
    :cond_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1852
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getEpgStartTime()Ljava/util/Date;

    move-result-object v4

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "~"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1853
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getEpgEndTime()Ljava/util/Date;

    move-result-object v4

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1852
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method

.method public setFileModeVisibility()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/16 v1, 0x8

    .line 1972
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvSignal:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1973
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1974
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1975
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1976
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1977
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayRecordBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1978
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_record_time:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1979
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1980
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1981
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_play_progress_area:Landroid/widget/FrameLayout;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1983
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->showFileModeControllers()V

    .line 1984
    return-void
.end method

.method public setInitRecordFileInfo()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2249
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2250
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->seek_bar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2252
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    const-string v1, "00:00:00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2253
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    const-string v1, "00:00:00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2255
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_current_time:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setStartTime(Ljava/lang/CharSequence;)V

    .line 2256
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_file_duration_time:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEndTime(Ljava/lang/CharSequence;)V

    .line 2258
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2259
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2260
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2262
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayPauseBtn:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2263
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-static {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2264
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2265
    return-void
.end method

.method public setOverlayInfoViewVisible()V
    .locals 0

    .prologue
    .line 109
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showOSD()V

    .line 110
    return-void
.end method

.method public setOverlayLayout(Z)V
    .locals 8
    .param p1, "fullscreen"    # Z

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v0, 0x1

    const/16 v5, 0x8

    const/4 v1, 0x0

    .line 2129
    if-eqz p1, :cond_6

    .line 2130
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v3, "Fullscreen : true"

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2132
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v2

    if-ne v2, v7, :cond_0

    .line 2133
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v3

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedTabType(I)V

    .line 2136
    :cond_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v2

    if-eq v2, v7, :cond_2

    .line 2137
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v2

    if-ne v2, v0, :cond_4

    .line 2138
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    invoke-static {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2139
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    invoke-static {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2140
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2141
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2148
    :cond_1
    :goto_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 2149
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 2152
    :cond_2
    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    .line 2154
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 2155
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v6, :cond_5

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 2166
    :cond_3
    :goto_2
    return-void

    .line 2142
    :cond_4
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v2

    if-ne v2, v6, :cond_1

    .line 2143
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    invoke-static {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2144
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    invoke-static {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2145
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v2, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2146
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_0

    :cond_5
    move v0, v1

    .line 2155
    goto :goto_1

    .line 2158
    :cond_6
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "Fullscreen : false"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2159
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2160
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v2

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    .line 2161
    invoke-direct {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setBottomBarVisible(Z)V

    goto :goto_2
.end method

.method public setOverlayMultiWindowBtnEnabled(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .prologue
    .line 853
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiWindowBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_0

    .line 854
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayMultiWindowBtn:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 856
    :cond_0
    return-void
.end method

.method public setScreenSize(I)V
    .locals 2
    .param p1, "orientation"    # I

    .prologue
    .line 2199
    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 2200
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getLandscapeScreenWidth()I

    move-result v0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getLandscapeScreenHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->relocateVideoScreen(II)V

    .line 2204
    :goto_0
    return-void

    .line 2202
    :cond_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenWidth()I

    move-result v0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->relocateVideoScreen(II)V

    goto :goto_0
.end method

.method public setScreenSize(II)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I

    .prologue
    .line 2207
    if-le p2, p1, :cond_0

    .line 2208
    int-to-float v0, p1

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v0, v1

    float-to-int p2, v0

    .line 2211
    :cond_0
    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->relocateVideoScreen(II)V

    .line 2212
    return-void
.end method

.method public setScreenSizeChangeButtonByAutoRotationSettings()V
    .locals 3

    .prologue
    .line 2111
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isLargeScreen(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2112
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 2113
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayScreenSizeChangeBtn:Landroid/widget/ImageButton;

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    const-string v0, "btn_return_from_fullscreen_d"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 2115
    :cond_0
    return-void

    .line 2113
    :cond_1
    const-string v0, "btn_fullscreen_d"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v0

    goto :goto_0
.end method

.method public setSizeMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;)V
    .locals 4
    .param p1, "mode"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 3467
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    .line 3469
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3470
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->SCREEN_FIT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    if-ne p1, v3, :cond_0

    move v0, v1

    :cond_0
    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3471
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlaySizeModeButton:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3473
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setScreenSize(II)V

    .line 3475
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->saveSizeMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;)V

    .line 3476
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshActionBar()V

    .line 3477
    return-void
.end method

.method public setTimerTask()V
    .locals 1

    .prologue
    .line 2657
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;

    invoke-direct {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$40;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TivitTimerTask:Ljava/util/TimerTask;

    .line 2677
    return-void
.end method

.method public setVideoScreenSizeWithAspectRatio(FF)V
    .locals 2
    .param p1, "rx"    # F
    .param p2, "ry"    # F

    .prologue
    .line 2043
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentScreen:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->getHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setVideoScreenSizeWithAspectRatio(IIFF)V

    .line 2044
    return-void
.end method

.method public setVideoScreenSizeWithAspectRatio(IIFF)V
    .locals 8
    .param p1, "areaW"    # I
    .param p2, "areaH"    # I
    .param p3, "rx"    # F
    .param p4, "ry"    # F

    .prologue
    .line 2048
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 2050
    .local v1, "params":Landroid/widget/FrameLayout$LayoutParams;
    move v2, p3

    .line 2051
    .local v2, "w":F
    move v0, p4

    .line 2052
    .local v0, "h":F
    if-le p1, p2, :cond_0

    cmpl-float v3, p3, p4

    if-lez v3, :cond_0

    .line 2053
    int-to-float v2, p1

    .line 2054
    div-float v3, v2, p3

    mul-float v0, v3, p4

    .line 2060
    :goto_0
    float-to-int v3, v2

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 2061
    float-to-int v3, v0

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 2063
    const-string v3, "DEBUG"

    const-string v4, "w: %f h: %f"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v5, v6

    const/4 v6, 0x1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2065
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2066
    return-void

    .line 2056
    :cond_0
    int-to-float v0, p2

    .line 2057
    div-float v3, v0, p4

    mul-float v2, v3, p3

    goto :goto_0
.end method

.method public showAudioOnlyView()V
    .locals 2

    .prologue
    .line 923
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 924
    return-void
.end method

.method public showCaptionView()V
    .locals 2

    .prologue
    .line 1813
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mCaptionViewL:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1814
    return-void
.end method

.method public showChannelSplashChannelAndProgramName()V
    .locals 3

    .prologue
    .line 899
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 901
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const-string v2, "loading_spinner"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 902
    .local v0, "loadingSpinner":Landroid/widget/ImageView;
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 903
    return-void
.end method

.method public showFileToLargeDlg()V
    .locals 3

    .prologue
    .line 1108
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_0

    .line 1109
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1110
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1111
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_stop_record"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1112
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_record_stopped_filesize"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1113
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1114
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$37;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$37;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1120
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1121
    return-void
.end method

.method public showOSD()V
    .locals 2

    .prologue
    .line 2467
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mOverlayInfoView:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2470
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->setSystemBarVisibility(Z)V

    .line 2471
    return-void
.end method

.method public showOSDForAWhile()V
    .locals 1

    .prologue
    .line 2445
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showOSD()V

    .line 2446
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setRecordTextAreaPosition(I)V

    .line 2447
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleRemoveOSDMsgStart()V

    .line 2448
    return-void
.end method

.method public showSplashView()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 1880
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "showSplashView() called."

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1883
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showVideoView()V

    .line 1884
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->hideChannelSplashChannelAndProgramName()V

    .line 1887
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    invoke-static {v5, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1889
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const-string v6, "channelName"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1890
    .local v1, "channelNameTextView":Landroid/widget/TextView;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mChannelSplashView:Landroid/widget/FrameLayout;

    const-string v6, "programName"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1893
    .local v4, "programNameTextView":Landroid/widget/TextView;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isAirPlaymode()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1895
    const-string v5, "DEBUG"

    const-string v6, "air play mode"

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1897
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    .line 1898
    .local v0, "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1899
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v6

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v2

    .line 1900
    .local v2, "p":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v5

    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1913
    .end local v0    # "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v2    # "p":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :goto_1
    const-string v5, "DEBUG"

    const-string v6, "PASS CHECKER"

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1920
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    new-instance v6, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$39;

    invoke-direct {v6, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$39;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1927
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1928
    return-void

    .line 1900
    .restart local v0    # "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .restart local v2    # "p":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_0
    const-string v5, ""

    goto :goto_0

    .line 1904
    .end local v0    # "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v2    # "p":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_1
    const-string v5, "DEBUG"

    const-string v6, "file play mode"

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1906
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v2

    .line 1907
    .local v2, "p":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1908
    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v3

    .line 1909
    .local v3, "pn":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .end local v3    # "pn":Ljava/lang/String;
    :goto_2
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .restart local v3    # "pn":Ljava/lang/String;
    :cond_2
    const-string v3, ""

    goto :goto_2
.end method

.method public showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V
    .locals 7
    .param p1, "velocityX"    # Ljava/lang/Float;
    .param p2, "isAbnomal"    # Z
    .param p3, "position"    # Ljava/lang/Integer;
    .param p4, "fromChannelEdit"    # Z
    .param p5, "fromSelectCountry"    # Z

    .prologue
    const/4 v3, 0x0

    .line 937
    if-eqz p2, :cond_0

    .line 938
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopRecord()Z

    .line 939
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "Call engineStop(). ...1..."

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 940
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineStop(Z)Z

    .line 1013
    :goto_0
    return-void

    .line 944
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_1

    .line 945
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 946
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 947
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_record"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 948
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_stop_record"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 949
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 950
    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$31;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$31;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;Ljava/lang/Float;Ljava/lang/Integer;ZZ)V

    invoke-virtual {v6, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1001
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$32;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$32;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1012
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto :goto_0
.end method

.method public showStorageShotAndRecordFailDlg()V
    .locals 3

    .prologue
    .line 1092
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_0

    .line 1093
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1094
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1095
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_record_failed"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1096
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_record_failed_storage_min_dur"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1097
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1098
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$36;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$36;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1104
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1105
    return-void
.end method

.method public showStorageShotAndRecordSuccessDlg()V
    .locals 3

    .prologue
    .line 1076
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v0, :cond_0

    .line 1077
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v2, "Theme.Dialog"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1078
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1079
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "caption_insufficient_storage"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1080
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "message_record_stopped_storage"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1081
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1082
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$35;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$35;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1088
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1089
    return-void
.end method

.method public showVideoView()V
    .locals 2

    .prologue
    .line 885
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mVideoView:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 886
    return-void
.end method

.method public showWeekSiganlRecordStopDlg(J)V
    .locals 5
    .param p1, "recordTimeMillis"    # J

    .prologue
    const/4 v4, 0x0

    .line 1053
    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-nez v1, :cond_1

    .line 1054
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "onNotifyRecordStoppedWeekSignal - recordDuration is null"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1055
    const-string v1, "message_record_stopped_signal_2"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1060
    .local v0, "msg":Ljava/lang/String;
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    if-nez v1, :cond_0

    .line 1061
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v3, "Theme.Dialog"

    invoke-static {v3}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1062
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getScreenOrientation()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setAdjustLayoutWidth(I)V

    .line 1063
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v2, "caption_stop_record"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 1064
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeMessage(Ljava/lang/String;)V

    .line 1065
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v1, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeCancelBtnVisible(Z)V

    .line 1066
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$34;

    invoke-direct {v2, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$34;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 1072
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    .line 1073
    return-void

    .line 1057
    .end local v0    # "msg":Ljava/lang/String;
    :cond_1
    const-string v1, "message_record_stopped_signal_disp_dur_2"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-virtual {p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "msg":Ljava/lang/String;
    goto :goto_0
.end method

.method public startFilePlay(I)V
    .locals 11
    .param p1, "index"    # I

    .prologue
    .line 1285
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "[%s]"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    new-instance v9, Ljava/lang/Throwable;

    invoke-direct {v9}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v9}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v9

    const/4 v10, 0x0

    aget-object v9, v9, v10

    invoke-virtual {v9}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1287
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    invoke-virtual {v5}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1288
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayStartBtn:Landroid/widget/ImageButton;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 1291
    :cond_0
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->lastAirTimeMilli:J

    .line 1292
    const-wide/16 v6, 0x0

    iput-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->currentAirTime:J

    .line 1293
    const/4 v5, 0x1

    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFirstStarted:Z

    .line 1296
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->removeChannelSwipeCallback()V

    .line 1302
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isSBMain()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1303
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->removePlayerEventHandler()V

    .line 1304
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setAirPlaymode(Z)V

    .line 1305
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->addPlayEventHandler()V

    .line 1310
    const/4 v5, 0x0

    invoke-virtual {p0, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineStop(Z)Z

    .line 1312
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Lcom/valups/brengine/BREngine;->switchStreamMode(I)Z

    .line 1313
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setIsSBMain(Z)V

    .line 1314
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setFileModeVisibility()V

    .line 1319
    :goto_0
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvSignal:Landroid/widget/ImageView;

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1320
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayTvBattery:Landroid/widget/ImageView;

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1321
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    const/16 v6, 0x8

    invoke-static {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1323
    const/4 v5, 0x1

    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isInitFilePlay:Z

    .line 1324
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    .line 1325
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->pendingChIndex:I

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setCurrentFlIndex(I)V

    .line 1326
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v5

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v5

    const/4 v6, 0x3

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    .line 1327
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v4

    .line 1329
    .local v4, "selectedFile":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilePlayString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v1

    .line 1330
    .local v1, "filepath":Ljava/lang/String;
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "playing file: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1332
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->markBufferingStarted()V

    .line 1333
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->postTuneTimeoutTimerStart()V

    .line 1334
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1335
    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1336
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    const-string v6, "caption_unknown"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1337
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    const-string v6, "--:--:--~--:--:--"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1344
    :goto_1
    invoke-virtual {p0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateIplate(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V

    .line 1346
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeRecordingFilePlayString(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v0

    .line 1347
    .local v0, "composed":Ljava/lang/String;
    const-string v5, "DEBUG"

    const-string v6, "selected filed : {%s} / composed : {%s}"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v4, v7, v8

    const/4 v8, 0x1

    aput-object v0, v7, v8

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1348
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v5, v0}, Lcom/valups/brengine/BREngine;->prepareFilePlay(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 1349
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->markBufferingFailed()V

    .line 1350
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "prepareFilePlay failed"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1388
    :goto_2
    return-void

    .line 1316
    .end local v0    # "composed":Ljava/lang/String;
    .end local v1    # "filepath":Ljava/lang/String;
    .end local v4    # "selectedFile":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    :cond_1
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->stopRecordedFilePlay()V

    goto/16 :goto_0

    .line 1339
    .restart local v1    # "filepath":Ljava/lang/String;
    .restart local v4    # "selectedFile":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    :cond_2
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1340
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getEpgStartTime()Ljava/util/Date;

    move-result-object v7

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "~"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1341
    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getEpgEndTime()Ljava/util/Date;

    move-result-object v7

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1340
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 1354
    .restart local v0    # "composed":Ljava/lang/String;
    :cond_3
    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getLastPlayPosition()J

    move-result-wide v2

    .line 1355
    .local v2, "lastPos":J
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "PPP: File\'s last pos %d"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1356
    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v6

    sub-long/2addr v6, v2

    const-wide/16 v8, 0x2710

    cmp-long v5, v6, v8

    if-gez v5, :cond_5

    .line 1357
    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v6

    const-wide/16 v8, 0x32c8

    sub-long v2, v6, v8

    .line 1361
    :goto_3
    const-wide/16 v6, 0x0

    cmp-long v5, v2, v6

    if-gez v5, :cond_4

    .line 1362
    const-wide/16 v2, 0x0

    .line 1364
    :cond_4
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "PPP: File\'s last pos %d"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1366
    const-wide/16 v6, 0x0

    cmp-long v5, v6, v2

    if-gez v5, :cond_6

    .line 1367
    const-wide/16 v6, 0x3e8

    div-long/2addr v2, v6

    .line 1368
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "PPP: File\'s dur is vaild. %d"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1370
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v5, v2, v3}, Lcom/valups/brengine/BREngine;->setPositionFilePlay(J)Z

    move-result v5

    if-nez v5, :cond_6

    .line 1371
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "PPP: startFilePlay failed. retry from the start."

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1372
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    const-wide/16 v6, 0x0

    invoke-virtual {v5, v6, v7}, Lcom/valups/brengine/BREngine;->setPositionFilePlay(J)Z

    move-result v5

    if-nez v5, :cond_6

    .line 1373
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->markBufferingFailed()V

    .line 1374
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "PPP: move file position failed."

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 1359
    :cond_5
    const-wide/16 v6, 0x2710

    sub-long/2addr v2, v6

    goto :goto_3

    .line 1380
    :cond_6
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v5}, Lcom/valups/brengine/BREngine;->startFilePlay()Z

    move-result v5

    if-nez v5, :cond_7

    .line 1381
    sget-object v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v6, "PPP: startFilePlay failed"

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 1385
    :cond_7
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setFilePlayStatus(I)V

    .line 1386
    const/4 v5, 0x1

    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1387
    const/4 v5, 0x0

    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePaused:Z

    goto/16 :goto_2
.end method

.method public startNotification(IILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "nid"    # I
    .param p2, "icon"    # I
    .param p3, "title"    # Ljava/lang/String;
    .param p4, "text"    # Ljava/lang/String;

    .prologue
    .line 3450
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0, p1, p2, p3, p4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startNotify(IILjava/lang/String;Ljava/lang/String;)V

    .line 3451
    return-void
.end method

.method public startPlay(I)Z
    .locals 8
    .param p1, "index"    # I

    .prologue
    const/4 v3, 0x1

    const/16 v7, 0x8

    const/4 v2, 0x0

    .line 1434
    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v5, "startPlay() called."

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1437
    if-gez p1, :cond_0

    .line 1492
    :goto_0
    return v2

    .line 1441
    :cond_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->removeChannelSwipeCallback()V

    .line 1446
    invoke-direct {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setInitValue(I)V

    .line 1447
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v1

    .line 1449
    .local v1, "selectedChannel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-nez v1, :cond_1

    .line 1450
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v4, "startPlay(). selectedChannel is null."

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1454
    :cond_1
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->markBufferingStarted()V

    .line 1455
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->postTuneTimeoutTimerStart()V

    .line 1457
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1459
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayChannelTitle:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateChannelName(Ljava/lang/CharSequence;)V

    .line 1461
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v4, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1463
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v4

    if-ne v4, v3, :cond_4

    .line 1464
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    invoke-static {v4, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1465
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    invoke-static {v4, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1466
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v4, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1467
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v2, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1474
    :cond_2
    :goto_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterRadio:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1475
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelListAdapterTv:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$OverlayChannelListAdapter;->reloadData()V

    .line 1477
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v4

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v5

    invoke-virtual {v2, v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v0

    .line 1478
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v0, :cond_5

    .line 1479
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1480
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeHHMMStr()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "~"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeHHMMStr()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1486
    :goto_2
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateIplate(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    .line 1488
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineStop(Z)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1489
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuneChannel()V

    :cond_3
    move v2, v3

    .line 1492
    goto/16 :goto_0

    .line 1468
    .end local v0    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_4
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    .line 1469
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelTvBtn:Landroid/widget/ImageButton;

    invoke-static {v4, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1470
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlayChannelRadioBtn:Landroid/widget/ImageButton;

    invoke-static {v4, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1471
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalVideolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v4, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1472
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->horizontalRadiolistview:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-static {v4, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_1

    .line 1482
    .restart local v0    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_5
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1483
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    const-string v4, ""

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2
.end method

.method public stopNotification(I)V
    .locals 1
    .param p1, "nid"    # I

    .prologue
    .line 3455
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->stopNotify(I)V

    .line 3456
    return-void
.end method

.method public stopPlay(Z)V
    .locals 6
    .param p1, "isAbnomal"    # Z

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 1547
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    if-eqz v0, :cond_0

    move-object v0, p0

    move v2, p1

    move-object v3, v1

    move v5, v4

    .line 1548
    invoke-virtual/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->showStopRecordDlg(Ljava/lang/Float;ZLjava/lang/Integer;ZZ)V

    .line 1553
    :goto_0
    return-void

    .line 1550
    :cond_0
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v1, "Call engineStop(). ...6..."

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1551
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engineStop(Z)Z

    goto :goto_0
.end method

.method public stopRecord()Z
    .locals 3

    .prologue
    const/4 v2, 0x3

    .line 2893
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v0}, Lcom/valups/brengine/BREngine;->stopRecord()Z

    .line 2895
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recording:Z

    .line 2896
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_recored_time_area:Landroid/view/ViewGroup;

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 2898
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v0

    if-ne v0, v2, :cond_0

    .line 2899
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->reloadData(I)V

    .line 2902
    :cond_0
    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordFirstSave:Z

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->storeRecordInfo(ZZ)Z

    move-result v0

    return v0
.end method

.method public stopRecordedFilePlay()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 1557
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->FUNCTION_START(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1559
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFile()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    move-result-object v0

    .line 1560
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-nez v0, :cond_1

    .line 1583
    :cond_0
    :goto_0
    return-void

    .line 1563
    :cond_1
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1564
    :cond_2
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->getPositionFilePlay()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setLastPlayPosition(J)V

    .line 1569
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v1}, Lcom/valups/brengine/BREngine;->stopFilePlay()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1570
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v2, "file-stop failed"

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1574
    :cond_3
    iput-boolean v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->isFilePlaying:Z

    .line 1575
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPlaying(Z)V

    .line 1576
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setPaused(Z)V

    .line 1577
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setFilePlayStatus(I)V

    .line 1578
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->saveRecordFileList()V

    .line 1579
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->handleFileModeStop()V

    .line 1581
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mAudioOnlyView:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    .line 1582
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mFileOnlyView:Landroid/widget/FrameLayout;

    invoke-static {v1, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->setViewVisibility(Landroid/view/View;I)V

    goto :goto_0
.end method

.method public toggleSizeMode()V
    .locals 4

    .prologue
    .line 3459
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    move-result-object v2

    array-length v1, v2

    .line 3460
    .local v1, "l":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->sizeMode:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->ordinal()I

    move-result v0

    .line 3462
    .local v0, "i":I
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;->values()[Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;

    move-result-object v2

    add-int/lit8 v3, v0, 0x1

    rem-int/2addr v3, v1

    aget-object v2, v2, v3

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->setSizeMode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$SIZE_MODE;)V

    .line 3463
    return-void
.end method

.method public tuneChannel()V
    .locals 8

    .prologue
    const/4 v7, 0x0

    .line 1627
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannel()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v0

    .line 1629
    .local v0, "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    if-nez v0, :cond_0

    .line 1640
    :goto_0
    return-void

    .line 1633
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getKey()Lcom/valups/brengine/channellist/T1ChannelKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/valups/brengine/channellist/T1ChannelKey;->toTuneString()Ljava/lang/String;

    move-result-object v2

    .line 1634
    .local v2, "tuneString":Ljava/lang/String;
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "#### BRENGINE-TUNE() #### tune parms="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1635
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->engine:Lcom/valups/brengine/BREngine;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getDebugFilePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/valups/brengine/BREngine;->tune(Ljava/lang/String;)Z

    .line 1636
    const/4 v3, 0x0

    iput-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->tuningProc:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1637
    .end local v2    # "tuneString":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 1638
    .local v1, "e":Ljava/lang/Exception;
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->TAG:Ljava/lang/String;

    const-string v4, "#### BRENGINE-TUNE() #### error msg=%s"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public unRegisterInfoReceiver()V
    .locals 2

    .prologue
    .line 3051
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mIntentFilterReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3052
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getInfohandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 3053
    return-void
.end method

.method public updateFileIndex()V
    .locals 2

    .prologue
    .line 2742
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$41;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment$41;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;)V

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2748
    return-void
.end method

.method public updateIplate(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 2
    .param p1, "p"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    .line 2720
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "caption_unknown"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateChannelName(Ljava/lang/CharSequence;)V

    .line 2721
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    :goto_1
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateProgramName(Ljava/lang/CharSequence;)V

    .line 2722
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, ""

    :goto_2
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateSynopsis(Ljava/lang/CharSequence;)V

    .line 2723
    return-void

    .line 2720
    :cond_0
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 2721
    :cond_1
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 2722
    :cond_2
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getDescription()Ljava/lang/String;

    move-result-object v0

    goto :goto_2
.end method

.method public updateIplate(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V
    .locals 2
    .param p1, "p"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .prologue
    .line 2726
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateProgramName(Ljava/lang/CharSequence;)V

    .line 2727
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDescription()Ljava/lang/String;

    move-result-object v0

    :goto_1
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateSynopsis(Ljava/lang/CharSequence;)V

    .line 2728
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeHHMMStr()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setStartTime(Ljava/lang/CharSequence;)V

    .line 2729
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeHHMMStr()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setEndTime(Ljava/lang/CharSequence;)V

    .line 2730
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateIplateAirProgress(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    .line 2731
    return-void

    .line 2726
    :cond_0
    const-string v0, ""

    goto :goto_0

    .line 2727
    :cond_1
    const-string v0, ""

    goto :goto_1

    .line 2728
    :cond_2
    const-string v0, "00:00"

    goto :goto_2

    .line 2729
    :cond_3
    const-string v0, "00:00"

    goto :goto_3
.end method

.method public updateIplateAirProgress(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V
    .locals 6
    .param p1, "p"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .prologue
    const/4 v1, 0x0

    .line 2737
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDurationInMilli()J

    move-result-wide v4

    long-to-int v0, v4

    :goto_0
    invoke-virtual {v2, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateAirMax(I)V

    .line 2738
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->globalPlayerState:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;

    if-eqz p1, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v2

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v1, v2

    :cond_0
    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$GlobalPlayerState;->setIplateAirProgress(I)V

    .line 2739
    return-void

    :cond_1
    move v0, v1

    .line 2737
    goto :goto_0
.end method

.method public updateRecordingStatus()V
    .locals 10

    .prologue
    const-wide/16 v8, 0x3e8

    .line 2997
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->recordStartTime:J

    sub-long v0, v4, v6

    .line 3005
    .local v0, "duration":J
    cmp-long v3, v8, v0

    if-gez v3, :cond_0

    .line 3006
    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMSString(J)Ljava/lang/String;

    move-result-object v2

    .line 3008
    .local v2, "str":Ljava/lang/String;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->overlay_record_time:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3010
    div-long v4, v0, v8

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->RECORD_SAVE_TERM:I

    int-to-long v6, v3

    rem-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-nez v3, :cond_0

    .line 3011
    iget-boolean v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->bRecordFirstSave:Z

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->storeRecordInfo(ZZ)Z

    .line 3012
    const v3, 0x2255100

    iput v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->RECORD_SAVE_TERM:I

    .line 3017
    .end local v2    # "str":Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public updateUIEpg()V
    .locals 4

    .prologue
    .line 2706
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentEpgProgram(II)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v0

    .line 2707
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v0, :cond_0

    .line 2708
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2709
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->text_overlayProgramDateTime:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeHHMMStr()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "~"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeHHMMStr()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2710
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->nProgramFinishTime:J

    .line 2713
    :cond_0
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->updateIplate(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    .line 2715
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->reloadData()V

    .line 2716
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->mParentActivity:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getMContentView()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v1

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getChannelListFragment()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MoviePlayerFragment;->appDelegate:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v2

    invoke-virtual {v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->updateDisplay(I)V

    .line 2717
    return-void
.end method
