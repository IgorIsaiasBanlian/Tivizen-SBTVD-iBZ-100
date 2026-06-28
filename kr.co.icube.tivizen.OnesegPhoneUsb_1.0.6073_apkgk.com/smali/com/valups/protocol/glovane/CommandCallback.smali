.class public interface abstract Lcom/valups/protocol/glovane/CommandCallback;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/protocol/glovane/CommandCallback$ApplicationType;,
        Lcom/valups/protocol/glovane/CommandCallback$DSCType;,
        Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$ProgramTypeEU;,
        Lcom/valups/protocol/glovane/CommandCallback$ProgramTypeType;,
        Lcom/valups/protocol/glovane/CommandCallback$ServiceType;,
        Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;,
        Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;
    }
.end annotation


# static fields
.field public static final RC_ACCEPTED:I = 0x0

.field public static final RC_ERROR:I = 0xff

.field public static final RC_INVALID_TIME_INFO:I = 0xfe

.field public static final RC_NO_CHANNEL_INFO:I = 0xfe

.field public static final RC_OK:I


# virtual methods
.method public abstract ackClearDb(I)V
.end method

.method public abstract ackDabGetChannelInfo(Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;Z)V
.end method

.method public abstract ackDabGetChannelLabel(IIILjava/lang/String;IZ)V
.end method

.method public abstract ackDabGetConfig(Lcom/valups/protocol/glovane/DABConfig;)V
.end method

.method public abstract ackDabGetEnsembleInfo(Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;Z)V
.end method

.method public abstract ackDabGetEnsembleLabel(IIILjava/lang/String;IZ)V
.end method

.method public abstract ackDabGetFrequencyInfo(Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;Z)V
.end method

.method public abstract ackDabGetPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;)V
.end method

.method public abstract ackDabGetSignalStatus(Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;)V
.end method

.method public abstract ackDabGetSoftMuteCfg(III)V
.end method

.method public abstract ackDabGetSvcFollowingCfg(IIIII)V
.end method

.method public abstract ackDabScan(I)V
.end method

.method public abstract ackDabSelect(I)V
.end method

.method public abstract ackDabSetBgScan(I)V
.end method

.method public abstract ackDabSetConfig(I)V
.end method

.method public abstract ackDabSetSoftMuteCfg(I)V
.end method

.method public abstract ackDabSetSvcFollowingCfg(I)V
.end method

.method public abstract ackDabStop(I)V
.end method

.method public abstract ackDabTune(I)V
.end method

.method public abstract ackFmGetConfig(Lcom/valups/protocol/glovane/FMConfig;)V
.end method

.method public abstract ackFmGetMode(I)V
.end method

.method public abstract ackFmGetPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;)V
.end method

.method public abstract ackFmGetPresetChInfo(Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;Z)V
.end method

.method public abstract ackFmGetSignalStatus(I)V
.end method

.method public abstract ackFmScan(I)V
.end method

.method public abstract ackFmSeek(I)V
.end method

.method public abstract ackFmSelect(II)V
.end method

.method public abstract ackFmSetConfig(I)V
.end method

.method public abstract ackFmSetMode(I)V
.end method

.method public abstract ackFmStop(I)V
.end method

.method public abstract ackGetPlayMode(I)V
.end method

.method public abstract ackGetSysInfo(Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;)V
.end method

.method public abstract ackGetTimeInfo(Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;)V
.end method

.method public abstract ackGetVersion(IIIILjava/lang/String;)V
.end method

.method public abstract ackSaveDb(I)V
.end method

.method public abstract ackSetAdc(I)V
.end method

.method public abstract ackSetPlayMode(I)V
.end method

.method public abstract ackUpdateFw(I)V
.end method
