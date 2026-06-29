.class public interface abstract Lcom/elgato/eyetv/portablelib/swig/n;
.super Ljava/lang/Object;


# static fields
.field public static final A:I

.field public static final B:I

.field public static final C:I

.field public static final D:I

.field public static final E:I

.field public static final F:I

.field public static final G:I

.field public static final H:I

.field public static final I:I

.field public static final J:I

.field public static final K:I

.field public static final L:I

.field public static final M:I

.field public static final N:I

.field public static final O:I

.field public static final P:I

.field public static final Q:I

.field public static final R:I

.field public static final S:I

.field public static final T:I

.field public static final U:I

.field public static final V:I

.field public static final W:I

.field public static final X:I

.field public static final Y:I

.field public static final Z:I

.field public static final a:I

.field public static final aA:I

.field public static final aB:I

.field public static final aC:I

.field public static final aD:I

.field public static final aE:I

.field public static final aF:I

.field public static final aG:I

.field public static final aH:I

.field public static final aI:I

.field public static final aJ:I

.field public static final aK:I

.field public static final aL:I

.field public static final aM:I

.field public static final aN:I

.field public static final aO:I

.field public static final aP:I

.field public static final aQ:I

.field public static final aR:I

.field public static final aS:I

.field public static final aT:I

.field public static final aU:I

.field public static final aV:I

.field public static final aW:I

.field public static final aX:I

.field public static final aY:I

.field public static final aZ:I

.field public static final aa:I

.field public static final ab:I

.field public static final ac:I

.field public static final ad:I

.field public static final ae:I

.field public static final af:I

.field public static final ag:I

.field public static final ah:I

.field public static final ai:I

.field public static final aj:I

.field public static final ak:I

.field public static final al:I

.field public static final am:I

.field public static final an:I

.field public static final ao:I

.field public static final ap:I

.field public static final aq:I

.field public static final ar:I

.field public static final as:I

.field public static final at:I

.field public static final au:I

.field public static final av:I

.field public static final aw:I

.field public static final ax:I

.field public static final ay:I

.field public static final az:I

.field public static final b:I

.field public static final bA:I

.field public static final bB:I

.field public static final bC:I

.field public static final bD:I

.field public static final bE:I

.field public static final ba:I

.field public static final bb:I

.field public static final bc:I

.field public static final bd:I

.field public static final be:I

.field public static final bf:I

.field public static final bg:I

.field public static final bh:I

.field public static final bi:I

.field public static final bj:I

.field public static final bk:I

.field public static final bl:I

.field public static final bm:I

.field public static final bn:I

.field public static final bo:I

.field public static final bp:I

.field public static final bq:I

.field public static final br:I

.field public static final bs:I

.field public static final bt:I

.field public static final bu:I

.field public static final bv:I

.field public static final bw:I

.field public static final bx:I

.field public static final by:I

.field public static final bz:I

.field public static final c:I

.field public static final d:I

.field public static final e:I

.field public static final f:I

.field public static final g:I

.field public static final h:I

.field public static final i:I

.field public static final j:I

.field public static final k:I

.field public static final l:I

.field public static final m:I

.field public static final n:I

.field public static final o:I

.field public static final p:I

.field public static final q:I

.field public static final r:I

.field public static final s:I

.field public static final t:I

.field public static final u:I

.field public static final v:I

.field public static final w:I

.field public static final x:I

.field public static final y:I

.field public static final z:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultOK_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->a:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultNotOwning_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->b:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultNoSignal_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->c:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultBadParameter_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->d:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultCommunicationError_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->e:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultTimeoutError_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->f:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultNotYet_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->g:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultOSError_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->h:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultBadWeakPtr_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->i:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultUnknownCommand_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->j:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDeviceResultDeviceGone_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->k:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeNone_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->l:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeDVBT_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->m:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeDVBS_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->n:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeDVBC_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->o:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeDVBC_B_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->p:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeClearQAM_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->q:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeATSC_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->r:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeISDBT_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->s:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeJSON_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->t:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeCMMB_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->u:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceTunerTypeVCN_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->v:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceContentProtectionNone_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->w:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceContentProtectionSubscriptionNeeded_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->x:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceContentProtectionSubscribed_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->y:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGEnericDeviceContentProtectionPlaybackNotAllowed_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->z:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyUnknown_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->A:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyHostSystemStatus_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->B:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyInfo_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->C:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyInitializationState_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->D:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFactoryReset_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->E:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFirmwareVersion_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->F:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFirmwareName_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->G:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyDeviceID_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->H:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySerial_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->I:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyAllowEncryptedChannels_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->J:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyTunerTypes_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->K:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPossibleTunerTypesAfterPowerCycle_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->L:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPullInRange_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->M:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyActivateCountryCode_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->N:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyTuneParams_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->O:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyTunerIndex_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->P:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyMinFrontendNumber_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->Q:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyMaxFrontendNumber_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->R:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFrontendNumber_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->S:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyStreamingType_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->T:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalLocked_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->U:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalQuality_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->V:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalStrength_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->W:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalBER_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->X:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalSNR_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->Y:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalGain_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->Z:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalFrequencyKHz_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aa:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalProtected_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ab:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalVideoFormatValid_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ac:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalVideoFormatName_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ad:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyStreamingStatus_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ae:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyStreamingActive_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->af:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryLevel_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ag:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyChargingState_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ah:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryUsage_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ai:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryGasGauge_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aj:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryCounter_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ak:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryCurrent_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->al:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryVoltage_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->am:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBatteryTemperature_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->an:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyAutoShutdownTimeout_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ao:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyOperationMode_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ap:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyUSBMode_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aq:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyInfrastructureMode_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ar:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySSID_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->as:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyAccessEncryption_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->at:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyDiscoveredAccessPoints_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->au:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyMemorizedAccessPoints_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->av:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyAddAccessPoint_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aw:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyRemoveAccessPoint_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ax:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyInUseInformation_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ay:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySteal_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->az:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyDeviceName_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aA:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyManufacturer_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aB:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyModel_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aC:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyDiseqC_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aD:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFirmwareFileUpload_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aE:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyRemoteChannelList_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aF:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyRemoteFavoriteList_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aG:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyCurrentFavorite_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aH:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyContentProtection_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aI:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyNoOTAEPG_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aJ:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPIDs_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aK:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyOnlyRequestOnePMTAtATime_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aL:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO0_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aM:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO1_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aN:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO2_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aO:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO3_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aP:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO4_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aQ:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO5_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aR:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO6_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aS:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO7_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aT:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO8_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aU:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO9_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aV:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO10_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aW:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO11_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aX:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO12_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aY:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO13_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->aZ:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO14_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->ba:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO15_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bb:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyGPIO16_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bc:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPIDInfo_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bd:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyDebug_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->be:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyNeedsRestart_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bf:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyMaxEncoding_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bg:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyBrightness_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bh:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySaturation_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bi:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyContrast_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bj:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyHue_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bk:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyAudioGain_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bl:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyStretchStandardDefinition_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bm:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyContentAspectRatio_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bn:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyUseAnalogAudio_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bo:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPixelsInX_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bp:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPixelsInY_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bq:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPixelsOutX_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->br:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyPixelsOutY_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bs:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFramesPerSecIn_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bt:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFramesPerSecOut_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bu:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyProgressiveInput_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bv:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyProgressiveOutput_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bw:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyVideoBitrate_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bx:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyAudioBitrate_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->by:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyFrameStructure_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bz:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyH246Profile_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bA:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyH264Levelx10_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bB:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyStreamSeed_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bC:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertySignalAudioFormatName_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bD:I

    invoke-static {}, Lcom/elgato/eyetv/portablelib/swig/pglueJNI;->kCEGenericDevicePropertyQuickReboot_get()I

    move-result v0

    sput v0, Lcom/elgato/eyetv/portablelib/swig/n;->bE:I

    return-void
.end method
