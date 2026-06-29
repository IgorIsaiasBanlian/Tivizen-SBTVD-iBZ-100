.class public Lcom/elgato/eyetv/portablelib/swig/pglueJNI;
.super Ljava/lang/Object;


# direct methods
.method public static final native BoolVector_get(JLcom/elgato/eyetv/portablelib/swig/a;I)Z
.end method

.method public static final native EPGEntry_mEndTimeUTC_get(JLcom/elgato/eyetv/portablelib/swig/d;)D
.end method

.method public static final native EPGEntry_mStartTimeUTC_get(JLcom/elgato/eyetv/portablelib/swig/d;)D
.end method

.method public static final native EPGEntry_mTitle_get(JLcom/elgato/eyetv/portablelib/swig/d;)Ljava/lang/String;
.end method

.method public static final native EPGEntry_mValid_get(JLcom/elgato/eyetv/portablelib/swig/d;)Z
.end method

.method public static final native GenDevice_cancelAllCommands(JLcom/elgato/eyetv/portablelib/swig/e;)V
.end method

.method public static final native GenDevice_createPlayerInt(JLcom/elgato/eyetv/portablelib/swig/e;)I
.end method

.method public static final native GenDevice_disconnect(JLcom/elgato/eyetv/portablelib/swig/e;)Z
.end method

.method public static final native GenDevice_dumpChannelsLists(JLcom/elgato/eyetv/portablelib/swig/e;)V
.end method

.method public static final native GenDevice_getInUseInformations(JLcom/elgato/eyetv/portablelib/swig/e;)J
.end method

.method public static final native GenDevice_getPropertyValue(JLcom/elgato/eyetv/portablelib/swig/e;IZ)J
.end method

.method public static final native GenDevice_hasProperty(JLcom/elgato/eyetv/portablelib/swig/e;I)Z
.end method

.method public static final native GenDevice_initializeDevice(JLcom/elgato/eyetv/portablelib/swig/e;)I
.end method

.method public static final native GenDevice_isDeviceInitialized(JLcom/elgato/eyetv/portablelib/swig/e;)Z
.end method

.method public static final native GenDevice_removeJavaDelegate(JLcom/elgato/eyetv/portablelib/swig/e;)V
.end method

.method public static final native GenDevice_startAutoscanAsync(JLcom/elgato/eyetv/portablelib/swig/e;Ljava/lang/String;IJLcom/elgato/eyetv/portablelib/swig/h;)Z
.end method

.method public static final native GenDevice_stealDevice(JLcom/elgato/eyetv/portablelib/swig/e;Ljava/lang/String;)Z
.end method

.method public static final native GenDevice_terminate(JLcom/elgato/eyetv/portablelib/swig/e;)Z
.end method

.method public static final native GeneralSWI_createInstance()J
.end method

.method public static final native GeneralSWI_getBroadcasterIDIcon(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
.end method

.method public static final native GeneralSWI_getCPUCount(JLcom/elgato/eyetv/portablelib/swig/f;)I
.end method

.method public static final native GeneralSWI_getCPUSpeedMHz(JLcom/elgato/eyetv/portablelib/swig/f;)I
.end method

.method public static final native GeneralSWI_initPlatform(JLcom/elgato/eyetv/portablelib/swig/f;)V
.end method

.method public static final native GeneralSWI_isNEONAvailable(JLcom/elgato/eyetv/portablelib/swig/f;)Z
.end method

.method public static final native GeneralSWI_setConfigurationFolderPath(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V
.end method

.method public static final native GeneralSWI_setDeviceName(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V
.end method

.method public static final native GeneralSWI_setDeviceUUID(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V
.end method

.method public static final native GeneralSWI_setDumpOutputFolderPath(JLcom/elgato/eyetv/portablelib/swig/f;Ljava/lang/String;)V
.end method

.method public static final native InUseInformation_canBeStolen_get(JLcom/elgato/eyetv/portablelib/swig/g;)J
.end method

.method public static final native InUseInformation_clientName_get(JLcom/elgato/eyetv/portablelib/swig/g;)J
.end method

.method public static final native InUseInformation_deviceInUseByUs_get(JLcom/elgato/eyetv/portablelib/swig/g;)Z
.end method

.method public static final native InUseInformation_deviceInUse_get(JLcom/elgato/eyetv/portablelib/swig/g;)Z
.end method

.method public static final native InUseInformation_inUseByUs_get(JLcom/elgato/eyetv/portablelib/swig/g;)J
.end method

.method public static final native InUseInformation_inUse_get(JLcom/elgato/eyetv/portablelib/swig/g;)J
.end method

.method public static final native IntVector_add(JLcom/elgato/eyetv/portablelib/swig/h;I)V
.end method

.method public static final native PlayerSWI_advanceToNextZoomAnimated(JLcom/elgato/eyetv/portablelib/swig/i;Z)Z
.end method

.method public static final native PlayerSWI_cancelTimeoutOperation(JLcom/elgato/eyetv/portablelib/swig/i;)Z
.end method

.method public static final native PlayerSWI_drawViewFromCallback(JLcom/elgato/eyetv/portablelib/swig/i;)Z
.end method

.method public static final native PlayerSWI_getAudioIndex(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_getAudioPIDInfoList(JLcom/elgato/eyetv/portablelib/swig/i;)[I
.end method

.method public static final native PlayerSWI_getCountOfAvailableZoomTypes(JLcom/elgato/eyetv/portablelib/swig/i;)[I
.end method

.method public static final native PlayerSWI_getCurrentPlaybackTime(JLcom/elgato/eyetv/portablelib/swig/i;)J
.end method

.method public static final native PlayerSWI_getIDOfFrameThatWouldBeDrawn(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_getMaximumPlaybackTime(JLcom/elgato/eyetv/portablelib/swig/i;)J
.end method

.method public static final native PlayerSWI_getMinimumPlaybackTime(JLcom/elgato/eyetv/portablelib/swig/i;)J
.end method

.method public static final native PlayerSWI_getNextEPGEntry(JLcom/elgato/eyetv/portablelib/swig/i;)J
.end method

.method public static final native PlayerSWI_getStreamCurrentTime(JLcom/elgato/eyetv/portablelib/swig/i;)J
.end method

.method public static final native PlayerSWI_getSubtitleIndex(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_getSubtitlePIDInfoList(JLcom/elgato/eyetv/portablelib/swig/i;)[I
.end method

.method public static final native PlayerSWI_getZoomType(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_initProcessor(JLcom/elgato/eyetv/portablelib/swig/i;Z)I
.end method

.method public static final native PlayerSWI_initTsPlayer(JLcom/elgato/eyetv/portablelib/swig/i;IIZII)I
.end method

.method public static final native PlayerSWI_isPaused(JLcom/elgato/eyetv/portablelib/swig/i;)Z
.end method

.method public static final native PlayerSWI_jumpToLive(JLcom/elgato/eyetv/portablelib/swig/i;)V
.end method

.method public static final native PlayerSWI_queryEPGForChannel(JLcom/elgato/eyetv/portablelib/swig/i;JLcom/elgato/eyetv/portablelib/swig/k;)I
.end method

.method public static final native PlayerSWI_releaseProcessor(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_releaseTsPlayer(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_setAudioIndex(JLcom/elgato/eyetv/portablelib/swig/i;I)V
.end method

.method public static final native PlayerSWI_setBasePath(JLcom/elgato/eyetv/portablelib/swig/i;Ljava/lang/String;)V
.end method

.method public static final native PlayerSWI_setCoverZoomAllowed(JLcom/elgato/eyetv/portablelib/swig/i;Z)V
.end method

.method public static final native PlayerSWI_setCurrentCountryCode(JLcom/elgato/eyetv/portablelib/swig/i;I)V
.end method

.method public static final native PlayerSWI_setPaused(JLcom/elgato/eyetv/portablelib/swig/i;Z)V
.end method

.method public static final native PlayerSWI_setPidsAndSid(JLcom/elgato/eyetv/portablelib/swig/i;JLcom/elgato/eyetv/portablelib/swig/k;Z)I
.end method

.method public static final native PlayerSWI_setPreferredSubtitleLanguage(JLcom/elgato/eyetv/portablelib/swig/i;I)V
.end method

.method public static final native PlayerSWI_setSubtitleIndex(JLcom/elgato/eyetv/portablelib/swig/i;I)V
.end method

.method public static final native PlayerSWI_setSurfaceSize(JLcom/elgato/eyetv/portablelib/swig/i;III)V
.end method

.method public static final native PlayerSWI_setTimeShiftMaxSize(JLcom/elgato/eyetv/portablelib/swig/i;J)V
.end method

.method public static final native PlayerSWI_setTrickPlayMode(JLcom/elgato/eyetv/portablelib/swig/i;IJ)V
.end method

.method public static final native PlayerSWI_setZoomType(JLcom/elgato/eyetv/portablelib/swig/i;IZ)V
.end method

.method public static final native PlayerSWI_startPlayback(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_startStreaming(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_stopPlayback(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_stopStreaming(JLcom/elgato/eyetv/portablelib/swig/i;)I
.end method

.method public static final native PlayerSWI_tuneChannel(JLcom/elgato/eyetv/portablelib/swig/i;JLcom/elgato/eyetv/portablelib/swig/k;)I
.end method

.method public static final native PlayerSWI_tuneSync(JLcom/elgato/eyetv/portablelib/swig/i;I)I
.end method

.method public static final native PropertySWI_getInt(JLcom/elgato/eyetv/portablelib/swig/j;)I
.end method

.method public static final native PropertySWI_getString(JLcom/elgato/eyetv/portablelib/swig/j;)Ljava/lang/String;
.end method

.method public static final native StoredChannelSWI_DeserializeFromJSON(Ljava/lang/String;)J
.end method

.method public static final native StoredChannelSWI_GetBroadcasterID(JLcom/elgato/eyetv/portablelib/swig/k;)I
.end method

.method public static final native StoredChannelSWI_GetChannelIndex(JLcom/elgato/eyetv/portablelib/swig/k;)I
.end method

.method public static final native StoredChannelSWI_GetChannelName(JLcom/elgato/eyetv/portablelib/swig/k;)Ljava/lang/String;
.end method

.method public static final native StoredChannelSWI_GetChannelNumber(JLcom/elgato/eyetv/portablelib/swig/k;)I
.end method

.method public static final native StoredChannelSWI_GetProviderName(JLcom/elgato/eyetv/portablelib/swig/k;)Ljava/lang/String;
.end method

.method public static final native StoredChannelSWI_SerializeToJSON(JLcom/elgato/eyetv/portablelib/swig/k;)Ljava/lang/String;
.end method

.method public static final native StoredChannelSWI_SetChannelIndex(JLcom/elgato/eyetv/portablelib/swig/k;I)V
.end method

.method public static final native StoredChannelSWI_cleanScreenShot(JLcom/elgato/eyetv/portablelib/swig/k;)Z
.end method

.method public static final native StoredChannelSWI_getScreenshotSize(JLcom/elgato/eyetv/portablelib/swig/k;)I
.end method

.method public static final native StoredChannelSWI_isRadioChannel(JLcom/elgato/eyetv/portablelib/swig/k;)Z
.end method

.method public static final native StoredChannelSWI_makeScreenShot(JLcom/elgato/eyetv/portablelib/swig/k;II)Z
.end method

.method public static final native StoredChannelSWI_updateScreenshotBitmap(JLcom/elgato/eyetv/portablelib/swig/k;Ljava/lang/Object;)Z
.end method

.method public static final native StringVector_get(JLcom/elgato/eyetv/portablelib/swig/l;I)Ljava/lang/String;
.end method

.method public static final native StringVector_size(JLcom/elgato/eyetv/portablelib/swig/l;)J
.end method

.method public static final native delete_BoolVector(J)V
.end method

.method public static final native delete_EPGEntry(J)V
.end method

.method public static final native delete_GenDevice(J)V
.end method

.method public static final native delete_GeneralSWI(J)V
.end method

.method public static final native delete_InUseInformation(J)V
.end method

.method public static final native delete_IntVector(J)V
.end method

.method public static final native delete_PlayerSWI(J)V
.end method

.method public static final native delete_PropertySWI(J)V
.end method

.method public static final native delete_StoredChannelSWI(J)V
.end method

.method public static final native delete_StringVector(J)V
.end method

.method public static final native kCEGEnericDeviceContentProtectionNone_get()I
.end method

.method public static final native kCEGEnericDeviceContentProtectionPlaybackNotAllowed_get()I
.end method

.method public static final native kCEGEnericDeviceContentProtectionSubscribed_get()I
.end method

.method public static final native kCEGEnericDeviceContentProtectionSubscriptionNeeded_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeATSC_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeCMMB_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeClearQAM_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeDVBC_B_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeDVBC_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeDVBS_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeDVBT_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeISDBT_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeJSON_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeNone_get()I
.end method

.method public static final native kCEGEnericDeviceTunerTypeVCN_get()I
.end method

.method public static final native kCEGenericDevicePropertyAccessEncryption_get()I
.end method

.method public static final native kCEGenericDevicePropertyActivateCountryCode_get()I
.end method

.method public static final native kCEGenericDevicePropertyAddAccessPoint_get()I
.end method

.method public static final native kCEGenericDevicePropertyAllowEncryptedChannels_get()I
.end method

.method public static final native kCEGenericDevicePropertyAudioBitrate_get()I
.end method

.method public static final native kCEGenericDevicePropertyAudioGain_get()I
.end method

.method public static final native kCEGenericDevicePropertyAutoShutdownTimeout_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryCounter_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryCurrent_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryGasGauge_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryLevel_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryTemperature_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryUsage_get()I
.end method

.method public static final native kCEGenericDevicePropertyBatteryVoltage_get()I
.end method

.method public static final native kCEGenericDevicePropertyBrightness_get()I
.end method

.method public static final native kCEGenericDevicePropertyChargingState_get()I
.end method

.method public static final native kCEGenericDevicePropertyContentAspectRatio_get()I
.end method

.method public static final native kCEGenericDevicePropertyContentProtection_get()I
.end method

.method public static final native kCEGenericDevicePropertyContrast_get()I
.end method

.method public static final native kCEGenericDevicePropertyCurrentFavorite_get()I
.end method

.method public static final native kCEGenericDevicePropertyDebug_get()I
.end method

.method public static final native kCEGenericDevicePropertyDeviceID_get()I
.end method

.method public static final native kCEGenericDevicePropertyDeviceName_get()I
.end method

.method public static final native kCEGenericDevicePropertyDiscoveredAccessPoints_get()I
.end method

.method public static final native kCEGenericDevicePropertyDiseqC_get()I
.end method

.method public static final native kCEGenericDevicePropertyFactoryReset_get()I
.end method

.method public static final native kCEGenericDevicePropertyFirmwareFileUpload_get()I
.end method

.method public static final native kCEGenericDevicePropertyFirmwareName_get()I
.end method

.method public static final native kCEGenericDevicePropertyFirmwareVersion_get()I
.end method

.method public static final native kCEGenericDevicePropertyFrameStructure_get()I
.end method

.method public static final native kCEGenericDevicePropertyFramesPerSecIn_get()I
.end method

.method public static final native kCEGenericDevicePropertyFramesPerSecOut_get()I
.end method

.method public static final native kCEGenericDevicePropertyFrontendNumber_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO0_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO10_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO11_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO12_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO13_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO14_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO15_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO16_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO1_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO2_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO3_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO4_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO5_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO6_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO7_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO8_get()I
.end method

.method public static final native kCEGenericDevicePropertyGPIO9_get()I
.end method

.method public static final native kCEGenericDevicePropertyH246Profile_get()I
.end method

.method public static final native kCEGenericDevicePropertyH264Levelx10_get()I
.end method

.method public static final native kCEGenericDevicePropertyHostSystemStatus_get()I
.end method

.method public static final native kCEGenericDevicePropertyHue_get()I
.end method

.method public static final native kCEGenericDevicePropertyInUseInformation_get()I
.end method

.method public static final native kCEGenericDevicePropertyInfo_get()I
.end method

.method public static final native kCEGenericDevicePropertyInfrastructureMode_get()I
.end method

.method public static final native kCEGenericDevicePropertyInitializationState_get()I
.end method

.method public static final native kCEGenericDevicePropertyManufacturer_get()I
.end method

.method public static final native kCEGenericDevicePropertyMaxEncoding_get()I
.end method

.method public static final native kCEGenericDevicePropertyMaxFrontendNumber_get()I
.end method

.method public static final native kCEGenericDevicePropertyMemorizedAccessPoints_get()I
.end method

.method public static final native kCEGenericDevicePropertyMinFrontendNumber_get()I
.end method

.method public static final native kCEGenericDevicePropertyModel_get()I
.end method

.method public static final native kCEGenericDevicePropertyNeedsRestart_get()I
.end method

.method public static final native kCEGenericDevicePropertyNoOTAEPG_get()I
.end method

.method public static final native kCEGenericDevicePropertyOnlyRequestOnePMTAtATime_get()I
.end method

.method public static final native kCEGenericDevicePropertyOperationMode_get()I
.end method

.method public static final native kCEGenericDevicePropertyPIDInfo_get()I
.end method

.method public static final native kCEGenericDevicePropertyPIDs_get()I
.end method

.method public static final native kCEGenericDevicePropertyPixelsInX_get()I
.end method

.method public static final native kCEGenericDevicePropertyPixelsInY_get()I
.end method

.method public static final native kCEGenericDevicePropertyPixelsOutX_get()I
.end method

.method public static final native kCEGenericDevicePropertyPixelsOutY_get()I
.end method

.method public static final native kCEGenericDevicePropertyPossibleTunerTypesAfterPowerCycle_get()I
.end method

.method public static final native kCEGenericDevicePropertyProgressiveInput_get()I
.end method

.method public static final native kCEGenericDevicePropertyProgressiveOutput_get()I
.end method

.method public static final native kCEGenericDevicePropertyPullInRange_get()I
.end method

.method public static final native kCEGenericDevicePropertyQuickReboot_get()I
.end method

.method public static final native kCEGenericDevicePropertyRemoteChannelList_get()I
.end method

.method public static final native kCEGenericDevicePropertyRemoteFavoriteList_get()I
.end method

.method public static final native kCEGenericDevicePropertyRemoveAccessPoint_get()I
.end method

.method public static final native kCEGenericDevicePropertySSID_get()I
.end method

.method public static final native kCEGenericDevicePropertySaturation_get()I
.end method

.method public static final native kCEGenericDevicePropertySerial_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalAudioFormatName_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalBER_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalFrequencyKHz_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalGain_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalLocked_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalProtected_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalQuality_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalSNR_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalStrength_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalVideoFormatName_get()I
.end method

.method public static final native kCEGenericDevicePropertySignalVideoFormatValid_get()I
.end method

.method public static final native kCEGenericDevicePropertySteal_get()I
.end method

.method public static final native kCEGenericDevicePropertyStreamSeed_get()I
.end method

.method public static final native kCEGenericDevicePropertyStreamingActive_get()I
.end method

.method public static final native kCEGenericDevicePropertyStreamingStatus_get()I
.end method

.method public static final native kCEGenericDevicePropertyStreamingType_get()I
.end method

.method public static final native kCEGenericDevicePropertyStretchStandardDefinition_get()I
.end method

.method public static final native kCEGenericDevicePropertyTuneParams_get()I
.end method

.method public static final native kCEGenericDevicePropertyTunerIndex_get()I
.end method

.method public static final native kCEGenericDevicePropertyTunerTypes_get()I
.end method

.method public static final native kCEGenericDevicePropertyUSBMode_get()I
.end method

.method public static final native kCEGenericDevicePropertyUnknown_get()I
.end method

.method public static final native kCEGenericDevicePropertyUseAnalogAudio_get()I
.end method

.method public static final native kCEGenericDevicePropertyVideoBitrate_get()I
.end method

.method public static final native kCEGenericDeviceResultBadParameter_get()I
.end method

.method public static final native kCEGenericDeviceResultBadWeakPtr_get()I
.end method

.method public static final native kCEGenericDeviceResultCommunicationError_get()I
.end method

.method public static final native kCEGenericDeviceResultDeviceGone_get()I
.end method

.method public static final native kCEGenericDeviceResultNoSignal_get()I
.end method

.method public static final native kCEGenericDeviceResultNotOwning_get()I
.end method

.method public static final native kCEGenericDeviceResultNotYet_get()I
.end method

.method public static final native kCEGenericDeviceResultOK_get()I
.end method

.method public static final native kCEGenericDeviceResultOSError_get()I
.end method

.method public static final native kCEGenericDeviceResultTimeoutError_get()I
.end method

.method public static final native kCEGenericDeviceResultUnknownCommand_get()I
.end method

.method public static final native kCTSPlayerTrickPlayMode_None_get()I
.end method

.method public static final native kZoomType15x_get()I
.end method

.method public static final native kZoomType1x_get()I
.end method

.method public static final native kZoomType2x_get()I
.end method

.method public static final native kZoomTypeBlackBars_get()I
.end method

.method public static final native kZoomTypeNoBlackBars_get()I
.end method

.method public static final native new_BoolVector__SWIG_0()J
.end method

.method public static final native new_EPGEntry()J
.end method

.method public static final native new_InUseInformation()J
.end method

.method public static final native new_IntVector__SWIG_0()J
.end method

.method public static final native new_StringVector__SWIG_0()J
.end method
