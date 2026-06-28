.class public Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;
.super Ljava/lang/Object;
.source "AndroidUsbGlovaneReceiver.java"

# interfaces
.implements Lcom/valups/protocol/glovane/CommandCallback;
.implements Lcom/valups/protocol/glovane/ReportCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;,
        Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;,
        Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;
    }
.end annotation


# static fields
.field public static final GET_CAP_CHANNEL_SCAN:I = 0xdac

.field public static final GET_CHANNEL_LIST:I = 0xdb1

.field public static final GET_FIRMWARE_VERSION:I = 0x1

.field public static final GET_HARDWARE_VERSION:I = 0x2

.field public static final GET_HAS_BATTERY:I = 0x4

.field public static final GET_HW_BER:I = 0xbba

.field public static final GET_HW_INBANDPOWER:I = 0xbb8

.field public static final GET_HW_SNR:I = 0xbb9

.field public static final GET_RECEIVER_MODE:I = 0x238c

.field public static final GET_SIGNAL_STRENGTH:I = 0x3

.field public static final GET_TUNE_STRING:I = 0x0

.field public static final INVALID_CHANNEL_INDEX:I = -0x1

.field public static final MODE_DAB:I = 0x1

.field public static final MODE_FM:I = 0x0

.field public static final MODE_INVALID:I = -0x1

.field public static final SET_BACKGROUND_SCAN_INTERVAL:I = 0xdb2

.field public static final SET_FREQUENCY_TABLE:I = 0xdaf

.field public static final SET_RECEIVER_MODE:I = 0x238d

.field public static final SET_RECEIVE_CHANNEL_LIST:I = 0xdb0

.field public static final SET_START_CHANNEL_SCAN:I = 0xdad

.field public static final SET_STOP_CHANNEL_SCAN:I = 0xdae

.field static final TAG:Ljava/lang/String; = "AndroidUsbGlovaneReceiver"


# instance fields
.field protected applicationContext:Landroid/content/Context;

.field private audioFrame:Z

.field private ber:I

.field private callbackHandler:Landroid/os/Handler;

.field composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;",
            ">;"
        }
    .end annotation
.end field

.field composedDabEnsembleList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;",
            ">;"
        }
    .end annotation
.end field

.field composedDabFrequencyList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;",
            ">;"
        }
    .end annotation
.end field

.field composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;",
            ">;"
        }
    .end annotation
.end field

.field composingDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;",
            ">;"
        }
    .end annotation
.end field

.field composingFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue",
            "<",
            "Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;",
            ">;"
        }
    .end annotation
.end field

.field protected currentDabChannelIndex:I

.field protected currentDabChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

.field protected currentDabEnsembleInfo:Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

.field protected currentDabEpgChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

.field protected currentFmChannelIndex:I

.field protected currentFmChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;

.field private currentReceiverMode:I

.field private dlplusData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

.field private dlsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

.field private epgFrame:Z

.field private inbandPower:I

.field private javaBuffer:Ljava/nio/ByteBuffer;

.field protected loopRun:Z

.field protected loopTerminated:Z

.field loopThread:Ljava/lang/Thread;

.field protected mainLoop:Ljava/lang/Runnable;

.field private nativeHandle:I

.field private nativeMode:Z

.field protected packetParser:Lcom/valups/protocol/glovane/PacketParser;

.field private rdsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

.field private slsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

.field private snr:I

.field public status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

.field protected tuneString:Ljava/lang/String;

.field private usbConnected:Z

.field private usbDetached:Z

.field private usbIn:Lcom/valups/usbhost/UsbInputStream;

.field private usbOut:Lcom/valups/usbhost/UsbOutputStream;

.field protected usbReceiver:Lcom/valups/usbhost/UsbReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Lcom/valups/protocol/glovane/PacketParser;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/PacketParser;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->packetParser:Lcom/valups/protocol/glovane/PacketParser;

    .line 105
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    .line 728
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$1;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->mainLoop:Ljava/lang/Runnable;

    .line 1297
    iput-boolean v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->audioFrame:Z

    .line 1298
    iput-boolean v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->epgFrame:Z

    .line 108
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->nativeMode:Z

    .line 109
    return-void
.end method

.method static synthetic access$0(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Z
    .locals 1

    .prologue
    .line 721
    iget-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbConnected:Z

    return v0
.end method

.method static synthetic access$1(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Lcom/valups/usbhost/UsbInputStream;)V
    .locals 0

    .prologue
    .line 723
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbIn:Lcom/valups/usbhost/UsbInputStream;

    return-void
.end method

.method static synthetic access$2(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Lcom/valups/usbhost/UsbOutputStream;)V
    .locals 0

    .prologue
    .line 724
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    return-void
.end method

.method static synthetic access$3(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Z)V
    .locals 0

    .prologue
    .line 721
    iput-boolean p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbConnected:Z

    return-void
.end method

.method static synthetic access$4(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Lcom/valups/usbhost/UsbOutputStream;
    .locals 1

    .prologue
    .line 724
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    return-object v0
.end method

.method static synthetic access$5(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)Lcom/valups/usbhost/UsbInputStream;
    .locals 1

    .prologue
    .line 723
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbIn:Lcom/valups/usbhost/UsbInputStream;

    return-object v0
.end method

.method static synthetic access$6(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Z)V
    .locals 0

    .prologue
    .line 722
    iput-boolean p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbDetached:Z

    return-void
.end method

.method private handleRadioData(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;I[BZ)V
    .locals 6
    .param p1, "dataProcessor"    # Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;
    .param p2, "msgID"    # I
    .param p3, "data"    # [B
    .param p4, "isLast"    # Z

    .prologue
    .line 1216
    const/4 v3, 0x0

    :try_start_0
    array-length v4, p3

    invoke-virtual {p1, p3, v3, v4}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->addData([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1222
    :goto_0
    if-eqz p4, :cond_0

    .line 1224
    invoke-virtual {p1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->toByteArray()[B

    move-result-object v0

    .line 1225
    .local v0, "dataBytes":[B
    if-eqz v0, :cond_0

    .line 1227
    const-string v3, "AndroidUsbGlovaneReceiver"

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->TAG:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " data composed "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " bytes"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1228
    invoke-static {v0}, Lcom/valups/brengine/BufferIntegerMap;->addBuffer([B)I

    move-result v2

    .line 1229
    .local v2, "intVal":I
    array-length v3, v0

    invoke-virtual {p0, p2, v2, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 1232
    .end local v0    # "dataBytes":[B
    .end local v2    # "intVal":I
    :cond_0
    return-void

    .line 1217
    :catch_0
    move-exception v1

    .line 1218
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 1219
    const-string v3, "AndroidUsbGlovaneReceiver"

    new-instance v4, Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->TAG:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " data cannot be collected"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method private native ndkPushEvent(III)I
.end method

.method private native ndkPushTSData([BII)I
.end method

.method private newBoolean(Z)Ljava/lang/Boolean;
    .locals 1
    .param p1, "b"    # Z

    .prologue
    .line 1408
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private newInteger(I)Ljava/lang/Object;
    .locals 1
    .param p1, "i"    # I

    .prologue
    .line 1412
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    invoke-direct {v0, p0, p1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;I)V

    return-object v0
.end method

.method private onChannelListCompleted()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 997
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v0, :cond_1

    .line 999
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    .line 1000
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    .line 1001
    const/16 v0, 0x3e8

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 1003
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v0, v3, :cond_0

    .line 1005
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "Disable background scan"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1006
    invoke-static {v2}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabSetBgScanPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    .line 1030
    :cond_0
    :goto_0
    return-void

    .line 1009
    :cond_1
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_3

    .line 1011
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    .line 1012
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v0, v3, :cond_2

    .line 1014
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelIndex:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setCurrentDabChannelIndex(I)V

    .line 1015
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelIndex:I

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabSelectPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    goto :goto_0

    .line 1017
    :cond_2
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v0, :cond_0

    .line 1019
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentFmChannelIndex:I

    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setCurrentFmChannelIndex(I)V

    .line 1020
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentFmChannelIndex:I

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createFmSelectByPresetIndex(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    goto :goto_0

    .line 1023
    :cond_3
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    if-eqz v0, :cond_4

    .line 1025
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    .line 1026
    const/16 v0, 0x3fe

    invoke-virtual {p0, v0, v3, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0

    .line 1029
    :cond_4
    const/16 v0, 0x3f8

    invoke-virtual {p0, v0, v3, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0
.end method


# virtual methods
.method public ackClearDb(I)V
    .locals 3
    .param p1, "resultCode"    # I

    .prologue
    .line 840
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CMD_ClearDb "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 841
    return-void
.end method

.method public ackDabGetChannelInfo(Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;Z)V
    .locals 2
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .param p2, "isLast"    # Z

    .prologue
    .line 1059
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_1

    .line 1061
    invoke-direct {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->onChannelListCompleted()V

    .line 1068
    :cond_0
    :goto_0
    return-void

    .line 1065
    :cond_1
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 1066
    if-eqz p2, :cond_0

    .line 1067
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabGetAllChannelLabelPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    goto :goto_0
.end method

.method public ackDabGetChannelLabel(IIILjava/lang/String;IZ)V
    .locals 4
    .param p1, "channelIndex"    # I
    .param p2, "requestType"    # I
    .param p3, "labelType"    # I
    .param p4, "label"    # Ljava/lang/String;
    .param p5, "flag"    # I
    .param p6, "isLast"    # Z

    .prologue
    .line 1074
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v1, :cond_1

    .line 1096
    :cond_0
    :goto_0
    return-void

    .line 1077
    :cond_1
    const/16 v1, 0xfe

    if-eq p1, v1, :cond_0

    .line 1080
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1091
    :goto_1
    if-eqz p6, :cond_0

    .line 1093
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    iput-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 1094
    invoke-direct {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->onChannelListCompleted()V

    goto :goto_0

    .line 1080
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 1082
    .local v0, "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    if-ne p1, v2, :cond_2

    .line 1083
    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    iput-object v1, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->label:[B

    .line 1084
    const-string v1, "AndroidUsbGlovaneReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DAB Channel label added : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1085
    const-string v3, " ensembleIndex="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->ensembleIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " serviceId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1086
    const-string v3, " subChannelId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " serviceType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1087
    const-string v3, " application(program)Type="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->applicationType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " dscType"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->dscType:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1084
    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1
.end method

.method public ackDabGetConfig(Lcom/valups/protocol/glovane/DABConfig;)V
    .locals 0
    .param p1, "config"    # Lcom/valups/protocol/glovane/DABConfig;

    .prologue
    .line 877
    return-void
.end method

.method public ackDabGetEnsembleInfo(Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;Z)V
    .locals 2
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .param p2, "isLast"    # Z

    .prologue
    .line 1100
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabEnsembleList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-eqz v0, :cond_0

    .line 1101
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabEnsembleList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 1103
    :cond_0
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleIndex:I

    const/16 v1, 0xff

    if-eq v0, v1, :cond_1

    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleIndex:I

    const/16 v1, 0xfe

    if-ne v0, v1, :cond_3

    .line 1105
    :cond_1
    invoke-direct {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->onChannelListCompleted()V

    .line 1106
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "No ensemble info"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1112
    :cond_2
    :goto_0
    return-void

    .line 1110
    :cond_3
    if-eqz p2, :cond_2

    .line 1111
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabGetAllEnsembleLabelPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    goto :goto_0
.end method

.method public ackDabGetEnsembleLabel(IIILjava/lang/String;IZ)V
    .locals 5
    .param p1, "ensembleIndex"    # I
    .param p2, "requestType"    # I
    .param p3, "labelType"    # I
    .param p4, "label"    # Ljava/lang/String;
    .param p5, "flag"    # I
    .param p6, "isLast"    # Z

    .prologue
    .line 1117
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabEnsembleList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1124
    if-eqz p6, :cond_1

    .line 1125
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabGetAllChannelInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v1, v2}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    .line 1126
    :cond_1
    return-void

    .line 1117
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    .line 1118
    .local v0, "info":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleIndex:I

    if-ne v2, p1, :cond_0

    .line 1120
    invoke-virtual {p4}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    iput-object v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->label:[B

    .line 1121
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Ensemble : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " freq="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->frequency:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public ackDabGetFrequencyInfo(Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;Z)V
    .locals 3
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;
    .param p2, "isLast"    # Z

    .prologue
    .line 1130
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->frequencyIndex:I

    const/16 v1, 0xff

    if-ne v0, v1, :cond_1

    .line 1132
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "No frequency get error"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1133
    invoke-direct {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->onChannelListCompleted()V

    .line 1143
    :cond_0
    :goto_0
    return-void

    .line 1137
    :cond_1
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabFrequencyList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-eqz v0, :cond_2

    .line 1138
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabFrequencyList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 1140
    :cond_2
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Frequency="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->frequency:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->frequencyIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1141
    if-eqz p2, :cond_0

    .line 1142
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabGetAllEnsembleInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    goto :goto_0
.end method

.method public ackDabGetPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;)V
    .locals 0
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;

    .prologue
    .line 986
    return-void
.end method

.method public ackDabGetSignalStatus(Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;)V
    .locals 1
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;

    .prologue
    .line 990
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->rssi:I

    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->inbandPower:I

    .line 991
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->snr:I

    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->snr:I

    .line 992
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->ber:I

    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->ber:I

    .line 993
    return-void
.end method

.method public ackDabGetSoftMuteCfg(III)V
    .locals 0
    .param p1, "fadeInStep"    # I
    .param p2, "fadeOutStep"    # I
    .param p3, "minVolume"    # I

    .prologue
    .line 904
    return-void
.end method

.method public ackDabGetSvcFollowingCfg(IIIII)V
    .locals 0
    .param p1, "signalLostTimeout"    # I
    .param p2, "weakSignalTimeout"    # I
    .param p3, "softMuteVolumeLevel"    # I
    .param p4, "berHysteresis"    # I
    .param p5, "period"    # I

    .prologue
    .line 891
    return-void
.end method

.method public ackDabScan(I)V
    .locals 2
    .param p1, "resultCode"    # I

    .prologue
    .line 956
    const/16 v0, 0xff

    if-ne p1, v0, :cond_0

    .line 957
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "CMD_DabScan error"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    :cond_0
    return-void
.end method

.method public ackDabSelect(I)V
    .locals 6
    .param p1, "resultCode"    # I

    .prologue
    const/16 v5, 0x3e9

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 908
    const/16 v1, 0xff

    if-ne p1, v1, :cond_1

    .line 910
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "CMD_DabSelect error"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 952
    :cond_0
    :goto_0
    return-void

    .line 912
    :cond_1
    const/16 v1, 0xfe

    if-ne p1, v1, :cond_2

    .line 914
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "CMD_DabSelect no channel Info"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 915
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v1, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v1, :cond_0

    .line 917
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 918
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 919
    invoke-virtual {p0, v5, v3, p1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0

    .line 922
    :cond_2
    if-nez p1, :cond_4

    .line 924
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "CMD_DabSelect OK"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v1, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v1, :cond_0

    .line 927
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 928
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v4, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 929
    invoke-virtual {p0, v5, v4, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 932
    iget v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v1, v4, :cond_0

    .line 934
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getDabCurrentEpgChannelIndex()I

    move-result v0

    .line 935
    .local v0, "epgIndex":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_3

    .line 937
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "Invalid epg index, cannot get EPG, maybe no EPG channel in this ensemble"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 941
    :cond_3
    const-string v1, "AndroidUsbGlovaneReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Select EPG channel at "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 942
    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabSelectDataChannelPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v1, v2}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    goto :goto_0

    .line 949
    .end local v0    # "epgIndex":I
    :cond_4
    const-string v1, "AndroidUsbGlovaneReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CMD_DabSelect return "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public ackDabSetBgScan(I)V
    .locals 3
    .param p1, "resultCode"    # I

    .prologue
    .line 1548
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACK SetBgScan "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1549
    return-void
.end method

.method public ackDabSetConfig(I)V
    .locals 3
    .param p1, "resultCode"    # I

    .prologue
    .line 870
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACK_DAB_SetConfig "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 871
    return-void
.end method

.method public ackDabSetSoftMuteCfg(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 897
    return-void
.end method

.method public ackDabSetSvcFollowingCfg(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 883
    return-void
.end method

.method public ackDabStop(I)V
    .locals 3
    .param p1, "resultCode"    # I

    .prologue
    const/4 v2, 0x0

    .line 968
    const/16 v0, 0xff

    if-ne p1, v0, :cond_1

    .line 969
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "CMD_DabStop error"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 980
    :cond_0
    :goto_0
    return-void

    .line 972
    :cond_1
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "Stopped"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 973
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    if-eqz v0, :cond_0

    .line 975
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    .line 976
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 977
    const/16 v0, 0x3e9

    invoke-virtual {p0, v0, v2, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0
.end method

.method public ackDabTune(I)V
    .locals 2
    .param p1, "resultCode"    # I

    .prologue
    .line 962
    const/16 v0, 0xff

    if-ne p1, v0, :cond_0

    .line 963
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "CMD_DabTune error"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 964
    :cond_0
    return-void
.end method

.method public ackFmGetConfig(Lcom/valups/protocol/glovane/FMConfig;)V
    .locals 0
    .param p1, "config"    # Lcom/valups/protocol/glovane/FMConfig;

    .prologue
    .line 1431
    return-void
.end method

.method public ackFmGetMode(I)V
    .locals 0
    .param p1, "fmMode"    # I

    .prologue
    .line 1444
    return-void
.end method

.method public ackFmGetPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;)V
    .locals 0
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;

    .prologue
    .line 1491
    return-void
.end method

.method public ackFmGetPresetChInfo(Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;Z)V
    .locals 5
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    .param p2, "isLast"    # Z

    .prologue
    const/16 v4, 0x3f8

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 1506
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "ACK FM GetPresetChInfo"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1508
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v0, :cond_1

    .line 1544
    :cond_0
    :goto_0
    return-void

    .line 1511
    :cond_1
    if-eqz p1, :cond_2

    .line 1513
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 1516
    :cond_2
    if-eqz p2, :cond_0

    .line 1518
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v0, :cond_3

    .line 1520
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    .line 1521
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    .line 1522
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "Channel list ok. Connection completed"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1523
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 1524
    const/16 v0, 0x3e8

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0

    .line 1526
    :cond_3
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    if-eqz v0, :cond_4

    .line 1528
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    .line 1529
    const/16 v0, 0x3fe

    invoke-virtual {p0, v0, v3, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0

    .line 1531
    :cond_4
    if-nez p1, :cond_5

    .line 1533
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "Error case / no channel list or invalid args"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 1534
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 1535
    invoke-virtual {p0, v4, v2, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0

    .line 1539
    :cond_5
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "Channel list ok"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1540
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 1541
    invoke-virtual {p0, v4, v3, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0
.end method

.method public ackFmGetSignalStatus(I)V
    .locals 0
    .param p1, "rssi"    # I

    .prologue
    .line 1497
    return-void
.end method

.method public ackFmScan(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 1473
    return-void
.end method

.method public ackFmSeek(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 1479
    return-void
.end method

.method public ackFmSelect(II)V
    .locals 6
    .param p1, "resultCode"    # I
    .param p2, "frequency"    # I

    .prologue
    const/16 v5, 0x3e9

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 1448
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACK_FM_SELECT "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", frquency="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1449
    if-nez p1, :cond_1

    .line 1451
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1453
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 1454
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v4, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 1455
    invoke-virtual {p0, v5, v4, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 1467
    :cond_0
    :goto_0
    return-void

    .line 1460
    :cond_1
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    if-eqz v0, :cond_0

    .line 1462
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 1463
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 1464
    invoke-virtual {p0, v5, v3, p1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    goto :goto_0
.end method

.method public ackFmSetConfig(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 1425
    return-void
.end method

.method public ackFmSetMode(I)V
    .locals 4
    .param p1, "resultCode"    # I

    .prologue
    const/4 v3, 0x0

    .line 1436
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACK FM_SetMode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1437
    const/16 v0, 0xdb0

    invoke-virtual {p0, v0, v3, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setParam(I[BLjava/lang/Boolean;)Z

    .line 1438
    return-void
.end method

.method public ackFmStop(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 1485
    return-void
.end method

.method public ackGetPlayMode(I)V
    .locals 3
    .param p1, "playMode"    # I

    .prologue
    .line 823
    const/16 v0, 0xff

    if-ne p1, v0, :cond_0

    .line 824
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "CMD_GetPlayMode error"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 826
    :cond_0
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-eq p1, v0, :cond_1

    .line 828
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "receiverMode is differ from PlayMode playMode="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", receiverMode="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 831
    :cond_1
    return-void
.end method

.method public ackGetSysInfo(Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;)V
    .locals 0
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;

    .prologue
    .line 853
    return-void
.end method

.method public ackGetTimeInfo(Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;)V
    .locals 0
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;

    .prologue
    .line 836
    return-void
.end method

.method public ackGetVersion(IIIILjava/lang/String;)V
    .locals 3
    .param p1, "majorVersion"    # I
    .param p2, "minorVersion"    # I
    .param p3, "minorReleaseVersion"    # I
    .param p4, "testVersionNumber"    # I
    .param p5, "releaseDate"    # Ljava/lang/String;

    .prologue
    .line 798
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Ack GetVersion "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " test "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 800
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v0, :cond_0

    .line 802
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createSetPlayModePacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    .line 804
    :cond_0
    return-void
.end method

.method public ackSaveDb(I)V
    .locals 2
    .param p1, "resultCode"    # I

    .prologue
    .line 845
    const/16 v0, 0xff

    if-ne p1, v0, :cond_0

    .line 846
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "CMD_SaveDb error"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    :cond_0
    return-void
.end method

.method public ackSetAdc(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 865
    return-void
.end method

.method public ackSetPlayMode(I)V
    .locals 4
    .param p1, "resultCode"    # I

    .prologue
    const/4 v3, 0x0

    .line 808
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CMD_SetPlayMode : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v0, :cond_0

    .line 812
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "FM_SetMode(1) to preset mode"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 813
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createFmSetMode(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    .line 819
    :goto_0
    return-void

    .line 817
    :cond_0
    const/16 v0, 0xdb0

    invoke-virtual {p0, v0, v3, v3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setParam(I[BLjava/lang/Boolean;)Z

    goto :goto_0
.end method

.method public ackUpdateFw(I)V
    .locals 0
    .param p1, "resultCode"    # I

    .prologue
    .line 859
    return-void
.end method

.method public connect(Ljava/lang/String;)Z
    .locals 7
    .param p1, "connectStr"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 176
    const-string v4, "AndroidUsbGlovaneReceiver"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "connect with "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-boolean v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbDetached:Z

    if-eqz v4, :cond_0

    .line 179
    const-string v3, "AndroidUsbGlovaneReceiver"

    const-string v4, "USB Device is detached"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :goto_0
    return v2

    .line 183
    :cond_0
    iget-object v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v4, v4, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    if-eqz v4, :cond_1

    .line 185
    const-string v3, "AndroidUsbGlovaneReceiver"

    const-string v4, "connect method called, but already connected"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 189
    :cond_1
    iget-object v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v4, v4, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v4, :cond_2

    .line 191
    const-string v3, "AndroidUsbGlovaneReceiver"

    const-string v4, "connect method called, but already trying to connect"

    invoke-static {v3, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 195
    :cond_2
    new-instance v1, Lcom/valups/brengine/ParamList;

    invoke-direct {v1}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 196
    .local v1, "paramList":Lcom/valups/brengine/ParamList;
    invoke-virtual {v1, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 198
    const-string v4, "receiver_mode"

    invoke-virtual {v1, v4}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 200
    .local v0, "mode":Ljava/lang/String;
    if-eqz v0, :cond_3

    const-string v4, "fm"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 202
    iput v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    .line 213
    :goto_1
    iput-boolean v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbConnected:Z

    .line 214
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v3, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    move v2, v3

    .line 216
    goto :goto_0

    .line 204
    :cond_3
    if-eqz v0, :cond_4

    const-string v4, "dab"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 206
    iput v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    goto :goto_1

    .line 210
    :cond_4
    iput v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    goto :goto_1
.end method

.method public disconnect()Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 221
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v1, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    if-eqz v1, :cond_1

    .line 223
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 224
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v2, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    .line 225
    iput-boolean v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopRun:Z

    .line 226
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "set loopRun false and wiat the thread termination"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    :cond_0
    const-wide/16 v2, 0xa

    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 233
    :goto_0
    iget-boolean v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopTerminated:Z

    if-eqz v1, :cond_0

    .line 234
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "usbReceiver disconnect"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    invoke-virtual {v1}, Lcom/valups/usbhost/UsbReceiver;->disconnect()V

    .line 237
    :cond_1
    const/4 v1, 0x1

    return v1

    .line 230
    :catch_0
    move-exception v0

    .line 231
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public finalize(I)Z
    .locals 1
    .param p1, "dummy"    # I

    .prologue
    .line 168
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->disconnect()Z

    .line 171
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method protected getDabCurrentChannelInfo()Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .locals 1

    .prologue
    .line 1038
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    return-object v0
.end method

.method protected getDabCurrentEnsembleInfo()Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .locals 1

    .prologue
    .line 1042
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEnsembleInfo:Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    return-object v0
.end method

.method protected getDabCurrentEpgChannelIndex()I
    .locals 2

    .prologue
    .line 1050
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getDabCurrentEpgChannelInfo()Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    move-result-object v0

    .line 1051
    .local v0, "epgChannelInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    if-nez v0, :cond_0

    .line 1052
    const/4 v1, -0x1

    .line 1054
    :goto_0
    return v1

    :cond_0
    iget v1, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    goto :goto_0
.end method

.method protected getDabCurrentEpgChannelInfo()Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .locals 1

    .prologue
    .line 1046
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEpgChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    return-object v0
.end method

.method public getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z
    .locals 3
    .param p1, "val"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .prologue
    const/4 v2, 0x4

    const/4 v0, 0x0

    .line 498
    array-length v1, p2

    if-lt v1, v2, :cond_1

    .line 500
    invoke-static {p2, v0, p1}, Lcom/valups/util/ByteUtil;->LE32([BII)V

    .line 501
    if-eqz p3, :cond_0

    .line 502
    iput v2, p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;->value:I

    .line 503
    :cond_0
    const/4 v0, 0x1

    .line 505
    :cond_1
    return v0
.end method

.method public getNewStatus()Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;
    .locals 1

    .prologue
    .line 102
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    invoke-direct {v0, p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V

    return-object v0
.end method

.method public getParam(I[BLjava/lang/Object;)Z
    .locals 18
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "sizeOfReturnData"    # Ljava/lang/Object;

    .prologue
    .line 510
    if-nez p2, :cond_0

    .line 511
    const/4 v13, 0x0

    .line 656
    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :goto_0
    return v13

    .line 513
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_0
    if-nez p1, :cond_1

    .line 515
    const/4 v13, 0x0

    goto :goto_0

    .line 517
    :cond_1
    const/4 v13, 0x1

    move/from16 v0, p1

    if-ne v0, v13, :cond_2

    .line 519
    const/4 v13, 0x0

    goto :goto_0

    .line 521
    :cond_2
    const/4 v13, 0x2

    move/from16 v0, p1

    if-ne v0, v13, :cond_3

    .line 523
    const/4 v13, 0x0

    goto :goto_0

    .line 525
    :cond_3
    const/4 v13, 0x3

    move/from16 v0, p1

    if-ne v0, v13, :cond_5

    .line 527
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    const/4 v14, 0x1

    if-ne v13, v14, :cond_4

    .line 529
    const/4 v13, 0x0

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto :goto_0

    .line 531
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_4
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v13, :cond_16

    .line 533
    const/4 v13, 0x0

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto :goto_0

    .line 536
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_5
    const/4 v13, 0x4

    move/from16 v0, p1

    if-ne v0, v13, :cond_6

    .line 538
    const/4 v13, 0x0

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto :goto_0

    .line 540
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_6
    const/16 v13, 0xbb8

    move/from16 v0, p1

    if-ne v0, v13, :cond_7

    .line 542
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->inbandPower:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto :goto_0

    .line 544
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_7
    const/16 v13, 0xbb9

    move/from16 v0, p1

    if-ne v0, v13, :cond_8

    .line 546
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->snr:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto/16 :goto_0

    .line 548
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_8
    const/16 v13, 0xbba

    move/from16 v0, p1

    if-ne v0, v13, :cond_9

    .line 550
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->ber:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto/16 :goto_0

    .line 552
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_9
    const/16 v13, 0xdac

    move/from16 v0, p1

    if-ne v0, v13, :cond_a

    .line 554
    const/4 v13, 0x1

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto/16 :goto_0

    .line 556
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_a
    const/16 v13, 0x238c

    move/from16 v0, p1

    if-ne v0, v13, :cond_b

    .line 558
    const-string v13, "AndroidUsbGlovaneReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "getParam(GET_RECEIVER_MODE) :"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget v15, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-virtual {v0, v13, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getIntParam(I[BLcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;)Z

    move-result v13

    goto/16 :goto_0

    .line 561
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_b
    const/16 v13, 0xdb1

    move/from16 v0, p1

    if-ne v0, v13, :cond_16

    .line 563
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    const/4 v14, 0x1

    if-ne v13, v14, :cond_11

    .line 565
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v13, :cond_c

    .line 567
    const-string v13, "AndroidUsbGlovaneReceiver"

    const-string v14, "composedChannelList is null"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 572
    :cond_c
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 573
    .local v4, "applicationChannelList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;>;"
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v13}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_d
    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_f

    .line 579
    const/4 v6, 0x4

    .line 580
    .local v6, "count":I
    new-instance v11, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v11}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 581
    .local v11, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v12, Lcom/valups/io/ByteWriter;

    invoke-direct {v12, v11}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 583
    .local v12, "writer":Lcom/valups/io/ByteWriter;
    :try_start_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v13

    int-to-long v14, v13

    invoke-virtual {v12, v14, v15}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 584
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v14

    if-nez v14, :cond_10

    .line 601
    if-eqz p3, :cond_e

    move-object/from16 v0, p3

    instance-of v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    if-eqz v13, :cond_e

    .line 602
    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p3

    iput v6, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;->value:I

    .line 605
    :cond_e
    :try_start_1
    invoke-virtual {v11}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v0, p2

    invoke-static {v13, v14, v0, v15, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_1

    .line 610
    const/4 v13, 0x1

    goto/16 :goto_0

    .line 573
    .end local v6    # "count":I
    .end local v11    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v12    # "writer":Lcom/valups/io/ByteWriter;
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_f
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 574
    .local v8, "info":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    iget v14, v8, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    const/4 v15, 0x3

    if-eq v14, v15, :cond_d

    .line 575
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 584
    .end local v8    # "info":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .restart local v6    # "count":I
    .restart local v11    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v12    # "writer":Lcom/valups/io/ByteWriter;
    :cond_10
    :try_start_2
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 586
    .local v5, "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    iget v14, v5, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    int-to-long v14, v14

    invoke-virtual {v12, v14, v15}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 587
    add-int/lit8 v6, v6, 0x4

    .line 588
    iget v14, v5, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->caFlag:I

    int-to-long v14, v14

    invoke-virtual {v12, v14, v15}, Lcom/valups/io/ByteWriter;->writeInt8(J)V

    .line 589
    add-int/lit8 v6, v6, 0x1

    .line 590
    iget-object v10, v5, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->label:[B

    .line 591
    .local v10, "nameBytes":[B
    array-length v14, v10

    int-to-long v14, v14

    invoke-virtual {v12, v14, v15}, Lcom/valups/io/ByteWriter;->writeInt8(J)V

    .line 592
    add-int/lit8 v6, v6, 0x1

    .line 593
    invoke-virtual {v12, v10}, Lcom/valups/io/ByteWriter;->write([B)V

    .line 594
    array-length v14, v10

    add-int/2addr v6, v14

    .line 595
    const-string v14, "AndroidUsbGlovaneReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "DAB Channel "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v5, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    move/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, " "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    new-instance v16, Ljava/lang/String;

    move-object/from16 v0, v16

    invoke-direct {v0, v10}, Ljava/lang/String;-><init>([B)V

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 597
    .end local v5    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v10    # "nameBytes":[B
    :catch_0
    move-exception v7

    .line 598
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 599
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 606
    .end local v7    # "e":Ljava/io/IOException;
    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :catch_1
    move-exception v7

    .line 607
    .local v7, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v7}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    .line 608
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 612
    .end local v4    # "applicationChannelList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;>;"
    .end local v6    # "count":I
    .end local v7    # "e":Ljava/lang/IndexOutOfBoundsException;
    .end local v11    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v12    # "writer":Lcom/valups/io/ByteWriter;
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_11
    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v13, :cond_16

    .line 614
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v13, :cond_12

    .line 616
    const-string v13, "AndroidUsbGlovaneReceiver"

    const-string v14, "composedFmChannelList is null"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 620
    :cond_12
    const/4 v6, 0x4

    .line 621
    .restart local v6    # "count":I
    new-instance v11, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v11}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 622
    .restart local v11    # "out":Ljava/io/ByteArrayOutputStream;
    new-instance v12, Lcom/valups/io/ByteWriter;

    invoke-direct {v12, v11}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 625
    .restart local v12    # "writer":Lcom/valups/io/ByteWriter;
    :try_start_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v13}, Ljava/util/concurrent/LinkedBlockingQueue;->size()I

    move-result v13

    int-to-long v14, v13

    invoke-virtual {v12, v14, v15}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 626
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v13}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    move-result v13

    if-nez v13, :cond_14

    .line 645
    if-eqz p3, :cond_13

    move-object/from16 v0, p3

    instance-of v13, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    if-eqz v13, :cond_13

    .line 646
    check-cast p3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;

    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    move-object/from16 v0, p3

    iput v6, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;->value:I

    .line 648
    :cond_13
    :try_start_4
    invoke-virtual {v11}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v0, p2

    invoke-static {v13, v14, v0, v15, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_4
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_3

    .line 653
    const/4 v13, 0x1

    goto/16 :goto_0

    .line 626
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_14
    :try_start_5
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;

    .line 628
    .local v5, "chInfo":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    iget v13, v5, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->channelIndex:I

    int-to-long v0, v13

    move-wide/from16 v16, v0

    move-wide/from16 v0, v16

    invoke-virtual {v12, v0, v1}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 629
    add-int/lit8 v6, v6, 0x4

    .line 630
    const-wide/16 v16, 0x0

    move-wide/from16 v0, v16

    invoke-virtual {v12, v0, v1}, Lcom/valups/io/ByteWriter;->writeInt8(J)V

    .line 631
    add-int/lit8 v6, v6, 0x1

    .line 632
    new-instance v13, Ljava/lang/StringBuilder;

    iget v15, v5, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->frequency:I

    div-int/lit16 v15, v15, 0x3e8

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v15, "."

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    .line 633
    iget v13, v5, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->frequency:I

    div-int/lit8 v13, v13, 0xa

    rem-int/lit8 v13, v13, 0x64

    if-nez v13, :cond_15

    const-string v13, "00"

    :goto_4
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 634
    const-string v15, " MHz"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 632
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 635
    .local v9, "label":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    int-to-long v0, v13

    move-wide/from16 v16, v0

    move-wide/from16 v0, v16

    invoke-virtual {v12, v0, v1}, Lcom/valups/io/ByteWriter;->writeInt8(J)V

    .line 636
    add-int/lit8 v6, v6, 0x1

    .line 637
    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/valups/io/ByteWriter;->write([B)V

    .line 638
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    add-int/2addr v6, v13

    .line 639
    const-string v13, "AndroidUsbGlovaneReceiver"

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v16, "FM Channel "

    invoke-direct/range {v15 .. v16}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v5, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->channelIndex:I

    move/from16 v16, v0

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, " "

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    goto/16 :goto_3

    .line 641
    .end local v5    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    .end local v9    # "label":Ljava/lang/String;
    :catch_2
    move-exception v7

    .line 642
    .local v7, "e":Ljava/io/IOException;
    invoke-virtual {v7}, Ljava/io/IOException;->printStackTrace()V

    .line 643
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 633
    .end local v7    # "e":Ljava/io/IOException;
    .restart local v5    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    :cond_15
    :try_start_6
    iget v13, v5, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->frequency:I

    div-int/lit8 v13, v13, 0xa

    rem-int/lit8 v13, v13, 0x64

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    move-result-object v13

    goto :goto_4

    .line 649
    .end local v5    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    .end local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :catch_3
    move-exception v7

    .line 650
    .local v7, "e":Ljava/lang/IndexOutOfBoundsException;
    invoke-virtual {v7}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    .line 651
    const/4 v13, 0x0

    goto/16 :goto_0

    .line 656
    .end local v6    # "count":I
    .end local v7    # "e":Ljava/lang/IndexOutOfBoundsException;
    .end local v11    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v12    # "writer":Lcom/valups/io/ByteWriter;
    .restart local p3    # "sizeOfReturnData":Ljava/lang/Object;
    :cond_16
    const/4 v13, 0x0

    goto/16 :goto_0
.end method

.method public getStatus(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;)Z
    .locals 1
    .param p1, "status"    # Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    .prologue
    .line 661
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToConnect:Z

    .line 662
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToDisconnect:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToDisconnect:Z

    .line 663
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 664
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToReceive:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToReceive:Z

    .line 665
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    .line 666
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    .line 667
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 668
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsInReceive:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsInReceive:Z

    .line 669
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->signalPowerLevel:B

    iput-byte v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->signalPowerLevel:B

    .line 670
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-byte v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->batteryPowerLevel:B

    iput-byte v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->batteryPowerLevel:B

    .line 671
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v0, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    iput-boolean v0, p1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    .line 672
    const/4 v0, 0x1

    return v0
.end method

.method public initialize(Ljava/lang/Object;)Z
    .locals 6
    .param p1, "arg"    # Ljava/lang/Object;

    .prologue
    const/16 v5, 0x1268

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 113
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "Initialize"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    new-instance v2, Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x1874

    const/16 v4, 0x313b

    invoke-direct {v2, v3, v4}, Lcom/valups/usbhost/UsbReceiver;-><init>(II)V

    iput-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    .line 116
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x30c

    invoke-virtual {v2, v5, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 117
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    const/16 v3, 0x30d

    invoke-virtual {v2, v5, v3}, Lcom/valups/usbhost/UsbReceiver;->addProduct(II)V

    .line 118
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    sget v3, Lcom/valups/usbhost/UsbReceiver;->DEVICE_GLOVANE:I

    iput v3, v2, Lcom/valups/usbhost/UsbReceiver;->deviceType:I

    .line 120
    instance-of v2, p1, Landroid/content/Context;

    if-eqz v2, :cond_0

    .line 122
    check-cast p1, Landroid/content/Context;

    .end local p1    # "arg":Ljava/lang/Object;
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->applicationContext:Landroid/content/Context;

    .line 123
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->applicationContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->initialize(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 163
    :goto_0
    return v0

    .line 128
    .restart local p1    # "arg":Ljava/lang/Object;
    :cond_0
    const-string v1, "AndroidUsbGlovaneReceiver"

    const-string v2, "parameter of initialize is not a context"

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 132
    .end local p1    # "arg":Ljava/lang/Object;
    :cond_1
    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbDetached:Z

    .line 133
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbReceiver:Lcom/valups/usbhost/UsbReceiver;

    new-instance v3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;

    invoke-direct {v3, p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$2;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;)V

    invoke-virtual {v2, v3}, Lcom/valups/usbhost/UsbReceiver;->setDeviceEvent(Lcom/valups/usbhost/DeviceEvent;)V

    .line 155
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->packetParser:Lcom/valups/protocol/glovane/PacketParser;

    iput-object p0, v2, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    .line 156
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->packetParser:Lcom/valups/protocol/glovane/PacketParser;

    iput-object p0, v2, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    .line 158
    iput-boolean v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopRun:Z

    .line 159
    iput-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopTerminated:Z

    .line 160
    new-instance v0, Ljava/lang/Thread;

    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->mainLoop:Ljava/lang/Runnable;

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopThread:Ljava/lang/Thread;

    .line 161
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->loopThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    move v0, v1

    .line 163
    goto :goto_0
.end method

.method public pushEpgData([BII)I
    .locals 6
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 708
    const/4 v1, 0x0

    .line 710
    .local v1, "epgData":Ljava/lang/String;
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, p1, p2, p3, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v1    # "epgData":Ljava/lang/String;
    .local v2, "epgData":Ljava/lang/String;
    move-object v1, v2

    .line 714
    .end local v2    # "epgData":Ljava/lang/String;
    .restart local v1    # "epgData":Ljava/lang/String;
    :goto_0
    const-string v3, "AndroidUsbGlovaneReceiver"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "EPG : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 715
    const/4 v3, 0x0

    return v3

    .line 711
    :catch_0
    move-exception v0

    .line 712
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0
.end method

.method public pushEvent(III)I
    .locals 2
    .param p1, "eventCode"    # I
    .param p2, "param1"    # I
    .param p3, "param2"    # I

    .prologue
    .line 677
    iget-boolean v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->nativeMode:Z

    if-eqz v1, :cond_0

    .line 679
    invoke-direct {p0, p1, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->ndkPushEvent(III)I

    move-result v1

    .line 688
    :goto_0
    return v1

    .line 683
    :cond_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 684
    .local v0, "msg":Landroid/os/Message;
    iput p1, v0, Landroid/os/Message;->what:I

    .line 685
    iput p2, v0, Landroid/os/Message;->arg1:I

    .line 686
    iput p3, v0, Landroid/os/Message;->arg2:I

    .line 687
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->callbackHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 688
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public pushTSData([BII)I
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 694
    iget-boolean v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->nativeMode:Z

    if-eqz v0, :cond_0

    .line 696
    invoke-direct {p0, p1, p2, p3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->ndkPushTSData([BII)I

    move-result v0

    .line 702
    :goto_0
    return v0

    .line 700
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1

    .line 701
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 702
    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public reportAdcInfo(II)V
    .locals 0
    .param p1, "adcChannel"    # I
    .param p2, "adcData"    # I

    .prologue
    .line 1160
    return-void
.end method

.method public reportBootDone()V
    .locals 2

    .prologue
    .line 1147
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "BOOT DONE"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1148
    return-void
.end method

.method public reportDabAnnouncement(IIII)V
    .locals 2
    .param p1, "startEnd"    # I
    .param p2, "currentChannelIndex"    # I
    .param p3, "announcementChannelIndex"    # I
    .param p4, "announcementType"    # I

    .prologue
    .line 1276
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "DAB Announcement"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1277
    return-void
.end method

.method public reportDabChListChanged(II)V
    .locals 2
    .param p1, "infoFlag"    # I
    .param p2, "currentNewChannelIndex"    # I

    .prologue
    .line 1269
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "ChList Changed"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1270
    return-void
.end method

.method public reportDabDataReady(I[BIIZZ)V
    .locals 10
    .param p1, "streamId"    # I
    .param p2, "data"    # [B
    .param p3, "offset"    # I
    .param p4, "length"    # I
    .param p5, "isFirst"    # Z
    .param p6, "isLast"    # Z

    .prologue
    .line 1303
    if-nez p1, :cond_9

    .line 1305
    if-eqz p5, :cond_6

    .line 1308
    :try_start_0
    new-instance v5, Lcom/valups/io/ByteArrayReader;

    const/16 v7, 0x8

    invoke-direct {v5, p2, p3, v7}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 1309
    .local v5, "reader":Lcom/valups/io/ByteArrayReader;
    invoke-virtual {v5}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    .line 1310
    invoke-virtual {v5}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v8

    long-to-int v2, v8

    .line 1311
    .local v2, "ensembleId":I
    invoke-virtual {v5}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    .line 1312
    invoke-virtual {v5}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v6

    .line 1314
    .local v6, "subChannelId":I
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getDabCurrentEnsembleInfo()Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    move-result-object v4

    .line 1315
    .local v4, "esbInfo":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getDabCurrentChannelInfo()Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    move-result-object v0

    .line 1316
    .local v0, "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    invoke-virtual {p0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->getDabCurrentEpgChannelInfo()Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    move-result-object v3

    .line 1318
    .local v3, "epgInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->audioFrame:Z

    .line 1319
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->epgFrame:Z

    .line 1321
    if-eqz v0, :cond_1

    if-eqz v4, :cond_1

    .line 1323
    iget v7, v4, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleId:I

    if-ne v7, v2, :cond_1

    .line 1325
    iget v7, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    if-ne v7, v6, :cond_0

    .line 1326
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->audioFrame:Z

    .line 1327
    :cond_0
    iget v7, v3, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    if-ne v7, v6, :cond_1

    .line 1328
    const/4 v7, 0x1

    iput-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->epgFrame:Z

    .line 1332
    :cond_1
    iget-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->audioFrame:Z

    if-eqz v7, :cond_3

    .line 1333
    add-int/lit8 v7, p3, 0x8

    add-int/lit8 v8, p4, -0x8

    invoke-virtual {p0, p2, v7, v8}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushTSData([BII)I

    .line 1366
    .end local v0    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v2    # "ensembleId":I
    .end local v3    # "epgInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v4    # "esbInfo":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .end local v5    # "reader":Lcom/valups/io/ByteArrayReader;
    .end local v6    # "subChannelId":I
    :cond_2
    :goto_0
    return-void

    .line 1334
    .restart local v0    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .restart local v2    # "ensembleId":I
    .restart local v3    # "epgInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .restart local v4    # "esbInfo":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .restart local v5    # "reader":Lcom/valups/io/ByteArrayReader;
    .restart local v6    # "subChannelId":I
    :cond_3
    iget-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->epgFrame:Z

    if-eqz v7, :cond_4

    .line 1335
    add-int/lit8 v7, p3, 0x8

    add-int/lit8 v8, p4, -0x8

    invoke-virtual {p0, p2, v7, v8}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEpgData([BII)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1344
    .end local v0    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v2    # "ensembleId":I
    .end local v3    # "epgInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v4    # "esbInfo":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .end local v5    # "reader":Lcom/valups/io/ByteArrayReader;
    .end local v6    # "subChannelId":I
    :catch_0
    move-exception v1

    .line 1345
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 1338
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v0    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .restart local v2    # "ensembleId":I
    .restart local v3    # "epgInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .restart local v4    # "esbInfo":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .restart local v5    # "reader":Lcom/valups/io/ByteArrayReader;
    .restart local v6    # "subChannelId":I
    :cond_4
    if-eqz v4, :cond_5

    if-eqz v0, :cond_5

    .line 1339
    :try_start_1
    const-string v7, "AndroidUsbGlovaneReceiver"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Skip frame not my data ensemble="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, v4, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " subChannelId="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 1340
    const-string v9, ", stream ensemble="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " subChannelId="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1339
    invoke-static {v7, v8}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1342
    :cond_5
    const-string v7, "AndroidUsbGlovaneReceiver"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Skip frame before tune, stream ensemble="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " subChannelId="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 1350
    .end local v0    # "chInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v2    # "ensembleId":I
    .end local v3    # "epgInfo":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    .end local v4    # "esbInfo":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    .end local v5    # "reader":Lcom/valups/io/ByteArrayReader;
    .end local v6    # "subChannelId":I
    :cond_6
    iget-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->audioFrame:Z

    if-eqz v7, :cond_7

    .line 1351
    invoke-virtual {p0, p2, p3, p4}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushTSData([BII)I

    .line 1352
    :cond_7
    iget-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->epgFrame:Z

    if-eqz v7, :cond_8

    .line 1353
    invoke-virtual {p0, p2, p3, p4}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEpgData([BII)I

    .line 1355
    :cond_8
    if-eqz p6, :cond_2

    .line 1357
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->audioFrame:Z

    .line 1358
    const/4 v7, 0x0

    iput-boolean v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->epgFrame:Z

    goto/16 :goto_0

    .line 1364
    :cond_9
    const-string v7, "AndroidUsbGlovaneReceiver"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Data in other channel "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", bytes="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0
.end method

.method public reportDabDlplusReady([BZZ)V
    .locals 2
    .param p1, "data"    # [B
    .param p2, "isFirst"    # Z
    .param p3, "isLast"    # Z

    .prologue
    .line 1245
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "DLPlus Ready"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1246
    if-eqz p2, :cond_0

    .line 1247
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const-string v1, "DL+"

    invoke-direct {v0, p0, v1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->dlplusData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    .line 1249
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->dlplusData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const/16 v1, 0x3fa

    invoke-direct {p0, v0, v1, p1, p3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->handleRadioData(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;I[BZ)V

    .line 1250
    return-void
.end method

.method public reportDabDlsReady([BZZ)V
    .locals 2
    .param p1, "data"    # [B
    .param p2, "isFirst"    # Z
    .param p3, "isLast"    # Z

    .prologue
    .line 1236
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "DLS ready"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1237
    if-eqz p2, :cond_0

    .line 1238
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const-string v1, "DLS"

    invoke-direct {v0, p0, v1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->dlsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    .line 1240
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->dlsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const/16 v1, 0x3f9

    invoke-direct {p0, v0, v1, p1, p3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->handleRadioData(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;I[BZ)V

    .line 1241
    return-void
.end method

.method public reportDabIntellitextReady([BZZ)V
    .locals 2
    .param p1, "data"    # [B
    .param p2, "isFirst"    # Z
    .param p3, "isLast"    # Z

    .prologue
    .line 1263
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "Intellitext Ready"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1264
    return-void
.end method

.method public reportDabPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;)V
    .locals 0
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;

    .prologue
    .line 1166
    return-void
.end method

.method public reportDabScanInfo(Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;)V
    .locals 3
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;

    .prologue
    .line 1182
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DAB Scan "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->scanProgress:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->frequency:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "kHz, index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->frequencyIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->status:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1183
    const/16 v0, 0x3f7

    iget v1, p1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->frequency:I

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->scanProgress:I

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 1184
    return-void
.end method

.method public reportDabSignalStatus(Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;)V
    .locals 3
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;

    .prologue
    .line 1174
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DAB Signal Status snr="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->snr:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ber="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->ber:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1175
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->rssi:I

    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->inbandPower:I

    .line 1176
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->snr:I

    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->snr:I

    .line 1177
    iget v0, p1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->ber:I

    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->ber:I

    .line 1178
    return-void
.end method

.method public reportDabSlsReady([BZZ)V
    .locals 2
    .param p1, "data"    # [B
    .param p2, "isFirst"    # Z
    .param p3, "isLast"    # Z

    .prologue
    .line 1254
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "SLS Ready"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1255
    if-eqz p2, :cond_0

    .line 1256
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const-string v1, "SLS"

    invoke-direct {v0, p0, v1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->slsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    .line 1258
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->slsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const/16 v1, 0x3fb

    invoke-direct {p0, v0, v1, p1, p3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->handleRadioData(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;I[BZ)V

    .line 1259
    return-void
.end method

.method public reportDabSvcFollowing(II)V
    .locals 0
    .param p1, "status"    # I
    .param p2, "channelIndex"    # I

    .prologue
    .line 1283
    return-void
.end method

.method public reportDabSvcFollowingFmInfo([B)V
    .locals 0
    .param p1, "data"    # [B

    .prologue
    .line 1295
    return-void
.end method

.method public reportDabSvcFollowingFmLink(I)V
    .locals 0
    .param p1, "numberOfFmLink"    # I

    .prologue
    .line 1289
    return-void
.end method

.method public reportDabXpadDataReady([BZ)V
    .locals 0
    .param p1, "data"    # [B
    .param p2, "isLast"    # Z

    .prologue
    .line 1372
    return-void
.end method

.method public reportFmPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;)V
    .locals 0
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;

    .prologue
    .line 1378
    return-void
.end method

.method public reportFmRdsReady([BZZ)V
    .locals 2
    .param p1, "data"    # [B
    .param p2, "isFirst"    # Z
    .param p3, "isLast"    # Z

    .prologue
    .line 1395
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v1, "RDS ready"

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1397
    if-eqz p2, :cond_0

    .line 1398
    new-instance v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const-string v1, "RDS"

    invoke-direct {v0, p0, v1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;-><init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->rdsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    .line 1400
    :cond_0
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->rdsData:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;

    const/16 v1, 0x3fd

    invoke-direct {p0, v0, v1, p1, p3}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->handleRadioData(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;I[BZ)V

    .line 1401
    return-void
.end method

.method public reportFmScanInfo(Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;)V
    .locals 3
    .param p1, "info"    # Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;

    .prologue
    .line 1389
    const-string v0, "AndroidUsbGlovaneReceiver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FM Scan "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->scanProgress:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->currentFrequency:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "kHz, status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->status:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1390
    const/16 v0, 0x3f7

    iget v1, p1, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->currentFrequency:I

    iget v2, p1, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->scanProgress:I

    invoke-virtual {p0, v0, v1, v2}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->pushEvent(III)I

    .line 1391
    return-void
.end method

.method public reportFmSignalStatus(I)V
    .locals 1
    .param p1, "rssi"    # I

    .prologue
    const/4 v0, 0x0

    .line 1382
    iput p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->inbandPower:I

    .line 1383
    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->ber:I

    .line 1384
    iput v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->snr:I

    .line 1385
    return-void
.end method

.method public reportTimeInfo(ILcom/valups/protocol/glovane/CommandCallback$TimeInfo;)V
    .locals 0
    .param p1, "type"    # I
    .param p2, "info"    # Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;

    .prologue
    .line 1154
    return-void
.end method

.method protected setCurrentDabChannelIndex(I)V
    .locals 5
    .param p1, "index"    # I

    .prologue
    const/4 v1, 0x0

    .line 247
    iput-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 248
    iput-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEnsembleInfo:Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    .line 249
    iput-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEpgChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 251
    iput p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelIndex:I

    .line 253
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v1, :cond_1

    .line 295
    :cond_0
    :goto_0
    return-void

    .line 257
    :cond_1
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_3

    .line 265
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    if-nez v1, :cond_4

    .line 267
    const-string v1, "AndroidUsbGlovaneReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid channel index "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 257
    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 259
    .local v0, "info":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    if-ne v2, p1, :cond_2

    .line 261
    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 262
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SELECT CHANNEL : serviceId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", subChannelId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 272
    .end local v0    # "info":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    :cond_4
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabEnsembleList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_6

    .line 279
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEnsembleInfo:Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    if-nez v1, :cond_7

    .line 281
    const-string v1, "AndroidUsbGlovaneReceiver"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Ensemble info is not found for channel index "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 272
    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    .line 273
    .local v0, "info":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleIndex:I

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    iget v3, v3, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->ensembleIndex:I

    if-ne v2, v3, :cond_5

    .line 275
    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEnsembleInfo:Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    .line 276
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "CURRENT ENSEMBLE : ensembleId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", ensembleName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->label:[B

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 286
    .end local v0    # "info":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    :cond_7
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 287
    .local v0, "info":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->ensembleIndex:I

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEnsembleInfo:Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    iget v3, v3, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleIndex:I

    if-ne v2, v3, :cond_8

    .line 288
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_8

    .line 289
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->applicationType:I

    const/4 v3, 0x5

    if-ne v2, v3, :cond_8

    .line 291
    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentDabEpgChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    .line 292
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "EPG CHANNEL : subChannelId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3
.end method

.method protected setCurrentFmChannelIndex(I)V
    .locals 3
    .param p1, "index"    # I

    .prologue
    .line 302
    iput p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentFmChannelIndex:I

    .line 304
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    if-nez v1, :cond_0

    .line 315
    :goto_0
    return-void

    .line 307
    :cond_0
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 314
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentFmChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;

    goto :goto_0

    .line 307
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;

    .line 308
    .local v0, "chInfo":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    iget v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->channelIndex:I

    if-ne v2, p1, :cond_1

    .line 310
    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentFmChannelInfo:Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;

    goto :goto_0
.end method

.method public setFilterList([I)Z
    .locals 1
    .param p1, "filterList"    # [I

    .prologue
    .line 432
    const/4 v0, 0x0

    return v0
.end method

.method public setIntParam(II)Z
    .locals 2
    .param p1, "id"    # I
    .param p2, "value"    # I

    .prologue
    .line 491
    const/4 v1, 0x4

    new-array v0, v1, [B

    .line 492
    .local v0, "bs":[B
    const/4 v1, 0x0

    invoke-static {v0, v1, p2}, Lcom/valups/util/ByteUtil;->LE32([BII)V

    .line 493
    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setParam(I[BLjava/lang/Boolean;)Z

    move-result v1

    return v1
.end method

.method public setNativeMode(ZLandroid/os/Handler;Ljava/nio/ByteBuffer;)V
    .locals 0
    .param p1, "flag"    # Z
    .param p2, "callback"    # Landroid/os/Handler;
    .param p3, "buffer"    # Ljava/nio/ByteBuffer;

    .prologue
    .line 82
    iput-boolean p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->nativeMode:Z

    .line 83
    iput-object p2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->callbackHandler:Landroid/os/Handler;

    .line 84
    iput-object p3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->javaBuffer:Ljava/nio/ByteBuffer;

    .line 85
    return-void
.end method

.method public setParam(I[BLjava/lang/Boolean;)Z
    .locals 8
    .param p1, "paramId"    # I
    .param p2, "data"    # [B
    .param p3, "result"    # Ljava/lang/Boolean;

    .prologue
    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x1

    .line 437
    const-string v3, "AndroidUsbGlovaneReceiver"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setParam "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    const/16 v3, 0x238d

    if-ne p1, v3, :cond_1

    .line 440
    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v6, v3, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToSetPlayMode:Z

    .line 441
    invoke-static {p2, v2}, Lcom/valups/util/ByteUtil;->LE32([BI)I

    move-result v2

    iput v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    .line 442
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SET_RECEIVER_MODE = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    iget v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    invoke-static {v2}, Lcom/valups/protocol/glovane/PacketBuilder;->createSetPlayModePacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    .line 486
    :cond_0
    :goto_0
    return v2

    .line 445
    :cond_1
    const/16 v3, 0xdad

    if-ne p1, v3, :cond_3

    .line 447
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createClearDbPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    iget-object v4, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v3, v4}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    .line 448
    iget v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v3, v6, :cond_2

    .line 449
    invoke-static {v6, v6}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabScanPacket(ZZ)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    goto :goto_0

    .line 450
    :cond_2
    iget v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v3, :cond_0

    .line 451
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createFmScan()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    goto :goto_0

    .line 453
    :cond_3
    const/16 v3, 0xdaf

    if-ne p1, v3, :cond_4

    .line 455
    invoke-static {}, Lcom/valups/protocol/glovane/DABConfig;->getDefaultConfig()Lcom/valups/protocol/glovane/DABConfig;

    move-result-object v0

    .line 456
    .local v0, "config":Lcom/valups/protocol/glovane/DABConfig;
    invoke-static {p2, v2}, Lcom/valups/util/ByteUtil;->LE32([BI)I

    move-result v2

    iput v2, v0, Lcom/valups/protocol/glovane/DABConfig;->frequencyTable:I

    .line 457
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SET_FREQUENCY_TABLE = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v0, Lcom/valups/protocol/glovane/DABConfig;->frequencyTable:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabSetConfigPacket(Lcom/valups/protocol/glovane/DABConfig;)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    goto :goto_0

    .line 460
    .end local v0    # "config":Lcom/valups/protocol/glovane/DABConfig;
    :cond_4
    const/16 v3, 0xdb2

    if-ne p1, v3, :cond_5

    .line 462
    invoke-static {p2, v2}, Lcom/valups/util/ByteUtil;->LE32([BI)I

    move-result v1

    .line 463
    .local v1, "periodSec":I
    const-string v2, "AndroidUsbGlovaneReceiver"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SET_BACKGROUND_SCAN_INTERVAL = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    invoke-static {v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabSetBgScanPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    goto/16 :goto_0

    .line 466
    .end local v1    # "periodSec":I
    :cond_5
    const/16 v3, 0xdb0

    if-ne p1, v3, :cond_0

    .line 468
    iget v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v3, v6, :cond_6

    .line 470
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabFrequencyList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 471
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabEnsembleList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 473
    iput-object v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 474
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingDabChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 475
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "Start receive DAB channel list"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabGetAllEnsembleInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    goto/16 :goto_0

    .line 478
    :cond_6
    iget v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v3, :cond_0

    .line 480
    iput-object v7, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composedFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 481
    new-instance v2, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->composingFmChannelList:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 482
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "Start receive FM channel list"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createFmGetAllPresetChInfo()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v2

    iget-object v3, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v2, v3}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v2

    goto/16 :goto_0
.end method

.method public start()Z
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 387
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsInReceive:Z

    .line 391
    return v1
.end method

.method public stop()Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 396
    iget-boolean v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbDetached:Z

    if-eqz v2, :cond_0

    .line 398
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsInReceive:Z

    .line 399
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 427
    :goto_0
    return v0

    .line 403
    :cond_0
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v2, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    if-nez v2, :cond_1

    .line 405
    const-string v0, "AndroidUsbGlovaneReceiver"

    const-string v2, "Disconnected receiver get Stop command"

    invoke-static {v0, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    move v0, v1

    .line 406
    goto :goto_0

    .line 409
    :cond_1
    const-string v2, "AndroidUsbGlovaneReceiver"

    const-string v3, "Stop called"

    invoke-static {v2, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 412
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToReceive:Z

    .line 413
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    .line 414
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsInReceive:Z

    .line 415
    iget-object v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v1, v2, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 417
    iget v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v2, v0, :cond_2

    .line 419
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v0, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    .line 420
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabStopAllServicePacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v0

    goto :goto_0

    .line 422
    :cond_2
    iget v2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v2, :cond_3

    .line 424
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v0, v1, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToStop:Z

    .line 425
    invoke-static {}, Lcom/valups/protocol/glovane/PacketBuilder;->createFmStop()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v0

    goto :goto_0

    :cond_3
    move v0, v1

    .line 427
    goto :goto_0
.end method

.method public tune(Ljava/lang/String;)Z
    .locals 12
    .param p1, "tuneStr"    # Ljava/lang/String;

    .prologue
    const/16 v11, 0x238d

    const/4 v10, -0x1

    const/4 v9, 0x1

    const/4 v5, 0x0

    .line 321
    if-nez p1, :cond_0

    .line 323
    const-string v6, "AndroidUsbGlovaneReceiver"

    const-string v7, "TuneString is null"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    :goto_0
    return v5

    .line 327
    :cond_0
    const-string v6, "AndroidUsbGlovaneReceiver"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "tune("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    iget-object v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iget-boolean v6, v6, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsConnected:Z

    if-nez v6, :cond_1

    .line 331
    const-string v6, "AndroidUsbGlovaneReceiver"

    const-string v7, "Receiver is not connected"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 335
    :cond_1
    const/4 v0, 0x0

    .line 336
    .local v0, "channelIndex":I
    new-instance v3, Lcom/valups/brengine/ParamList;

    invoke-direct {v3}, Lcom/valups/brengine/ParamList;-><init>()V

    .line 337
    .local v3, "paramList":Lcom/valups/brengine/ParamList;
    invoke-virtual {v3, p1}, Lcom/valups/brengine/ParamList;->assign(Ljava/lang/String;)Z

    .line 339
    :try_start_0
    const-string v6, "channel"

    invoke-virtual {v3, v6}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 346
    const/4 v4, -0x1

    .line 348
    .local v4, "tuneReceiverMode":I
    const-string v6, "receiver_mode"

    invoke-virtual {v3, v6}, Lcom/valups/brengine/ParamList;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 350
    .local v2, "mode":Ljava/lang/String;
    if-eqz v2, :cond_3

    const-string v6, "fm"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 352
    const/4 v4, 0x0

    .line 363
    :goto_1
    iget-object v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v5, v6, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTuned:Z

    .line 364
    iget-object v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->status:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;

    iput-boolean v9, v6, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$TStatus;->bIsTryToTune:Z

    .line 366
    iget v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-ne v6, v9, :cond_6

    .line 368
    invoke-virtual {p0, v0}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setCurrentDabChannelIndex(I)V

    .line 369
    if-eq v4, v10, :cond_2

    if-ne v4, v9, :cond_5

    .line 370
    :cond_2
    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createDabSelectPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v5

    iget-object v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v5, v6}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v5

    goto :goto_0

    .line 340
    .end local v2    # "mode":Ljava/lang/String;
    .end local v4    # "tuneReceiverMode":I
    :catch_0
    move-exception v1

    .line 341
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 342
    const-string v6, "AndroidUsbGlovaneReceiver"

    const-string v7, "Tune string channel number is not an integer"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 354
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    .restart local v2    # "mode":Ljava/lang/String;
    .restart local v4    # "tuneReceiverMode":I
    :cond_3
    if-eqz v2, :cond_4

    const-string v6, "dab"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 356
    const/4 v4, 0x1

    .line 357
    goto :goto_1

    .line 360
    :cond_4
    const/4 v4, -0x1

    goto :goto_1

    .line 372
    :cond_5
    invoke-virtual {p0, v11, v4}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setIntParam(II)Z

    move-result v5

    goto/16 :goto_0

    .line 374
    :cond_6
    iget v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->currentReceiverMode:I

    if-nez v6, :cond_9

    .line 376
    if-eq v4, v10, :cond_7

    if-nez v4, :cond_8

    .line 377
    :cond_7
    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createFmSelectByPresetIndex(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v5

    iget-object v6, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->usbOut:Lcom/valups/usbhost/UsbOutputStream;

    invoke-virtual {v5, v6}, Lcom/valups/protocol/glovane/CommandPacket;->writeToStream(Ljava/io/OutputStream;)Z

    move-result v5

    goto/16 :goto_0

    .line 379
    :cond_8
    invoke-virtual {p0, v11, v4}, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;->setIntParam(II)Z

    move-result v5

    goto/16 :goto_0

    .line 381
    :cond_9
    const-string v6, "AndroidUsbGlovaneReceiver"

    const-string v7, "Receiver has no proper mode (DAB/FM)"

    invoke-static {v6, v7}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0
.end method
