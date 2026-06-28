.class public Lcom/valups/protocol/siano/CommandPacket;
.super Ljava/lang/Object;
.source "CommandPacket.java"


# static fields
.field public static final ATSC_MH:I = 0x3

.field public static final CMMB:I = 0x5

.field public static final DVBT:I = 0x2

.field public static final FLAG_ALIGN_MASK:I = 0x300

.field public static final FLAG_DYNAMIC_MSG:I = 0x0

.field public static final FLAG_EXT_LEN_HDR:I = 0xf000

.field public static final FLAG_RX_DIR:I = 0x2

.field public static final FLAG_SPLIT_MSG_HDR:I = 0x4

.field public static final FLAG_STATIC_MSG:I = 0x1

.field public static final FLAG_TS_PAYLOAD:I = 0x8

.field public static final HIF_TASK:I = 0xb

.field public static final HIF_TASK_SLAVE:I = 0x16

.field public static final HIF_TASK_SLAVE2:I = 0x21

.field public static final MAJOR_VERSION:I = 0x1

.field public static final MINOR_VERSION:I = 0x0

.field public static final MSG_SMS_ADD_PID_FILTER_REQ:S = 0x259s

.field public static final MSG_SMS_ADD_PID_FILTER_RES:S = 0x25as

.field public static final MSG_SMS_ATSC_IP_FILTER_ADD_REQ:S = 0x251s

.field public static final MSG_SMS_ATSC_IP_FILTER_ADD_RES:S = 0x252s

.field public static final MSG_SMS_ATSC_IP_FILTER_GET_LIST_REQ:S = 0x24as

.field public static final MSG_SMS_ATSC_IP_FILTER_GET_LIST_RES:S = 0x24bs

.field public static final MSG_SMS_ATSC_IP_FILTER_REMOVE_ALL_REQ:S = 0x255s

.field public static final MSG_SMS_ATSC_IP_FILTER_REMOVE_ALL_RES:S = 0x256s

.field public static final MSG_SMS_ATSC_IP_FILTER_REMOVE_REQ:S = 0x253s

.field public static final MSG_SMS_ATSC_IP_FILTER_REMOVE_RES:S = 0x254s

.field public static final MSG_SMS_ATSC_NO_SLT_IND:S = 0x265s

.field public static final MSG_SMS_ATSC_SET_ALL_IP_REQ:S = 0x244s

.field public static final MSG_SMS_ATSC_SET_ALL_IP_RES:S = 0x245s

.field public static final MSG_SMS_ATSC_SLT_EXIST_IND:S = 0x264s

.field public static final MSG_SMS_ATSC_START_ENSEMBLE_REQ:S = 0x246s

.field public static final MSG_SMS_ATSC_START_ENSEMBLE_RES:S = 0x247s

.field public static final MSG_SMS_CMMB_ADD_CHANNEL_FILTER_REQ:S = 0x300s

.field public static final MSG_SMS_CMMB_ADD_CHANNEL_FILTER_RES:S = 0x301s

.field public static final MSG_SMS_CMMB_CA_SERVICE_IND:S = 0x323s

.field public static final MSG_SMS_CMMB_SET_AUTO_OUTPUT_TS0_REQ:S = 0x346s

.field public static final MSG_SMS_CMMB_SET_AUTO_OUTPUT_TS0_RES:S = 0x347s

.field public static final MSG_SMS_CMMB_SET_CA_CW_REQ:S = 0x36cs

.field public static final MSG_SMS_CMMB_SET_CA_CW_RES:S = 0x36ds

.field public static final MSG_SMS_CMMB_SET_CA_SALT_REQ:S = 0x36es

.field public static final MSG_SMS_CMMB_SET_CA_SALT_RES:S = 0x36fs

.field public static final MSG_SMS_CMMB_SMD_SN_REQ:S = 0x36as

.field public static final MSG_SMS_CMMB_SMD_SN_RES:S = 0x36bs

.field public static final MSG_SMS_CMMB_START_CONTROL_INFO_REQ:S = 0x304s

.field public static final MSG_SMS_CMMB_START_CONTROL_INFO_RES:S = 0x305s

.field public static final MSG_SMS_CMMB_START_SERVICE_REQ:S = 0x2fas

.field public static final MSG_SMS_CMMB_START_SERVICE_RES:S = 0x2fbs

.field public static final MSG_SMS_CMMB_STOP_CONTROL_INFO_REQ:S = 0x306s

.field public static final MSG_SMS_CMMB_STOP_CONTROL_INFO_RES:S = 0x307s

.field public static final MSG_SMS_CMMB_STOP_SERVICE_REQ:S = 0x2fcs

.field public static final MSG_SMS_CMMB_STOP_SERVICE_RES:S = 0x2fds

.field public static final MSG_SMS_DAB_CHANNEL:S = 0x25fs

.field public static final MSG_SMS_DATA_DOWNLOAD_REQ:S = 0x294s

.field public static final MSG_SMS_DATA_DOWNLOAD_RES:S = 0x295s

.field public static final MSG_SMS_DATA_MSG:S = 0x2bbs

.field public static final MSG_SMS_DATA_VALIDITY_REQ:S = 0x296s

.field public static final MSG_SMS_DATA_VALIDITY_RES:S = 0x297s

.field public static final MSG_SMS_FAST_INFORMATION_CHANNEL_REQ:S = 0x25ds

.field public static final MSG_SMS_FAST_INFORMATION_CHANNEL_RES:S = 0x25es

.field public static final MSG_SMS_GET_PID_FILTER_LIST_REQ:S = 0x260s

.field public static final MSG_SMS_GET_PID_FILTER_LIST_RES:S = 0x261s

.field public static final MSG_SMS_GET_STATISTICS_EX_REQ:S = 0x28ds

.field public static final MSG_SMS_GET_STATISTICS_EX_RES:S = 0x28es

.field public static final MSG_SMS_GET_STATISTICS_REQ:S = 0x267s

.field public static final MSG_SMS_GET_STATISTICS_RES:S = 0x268s

.field public static final MSG_SMS_GET_VERSION_EX_REQ:S = 0x29cs

.field public static final MSG_SMS_GET_VERSION_EX_RES:S = 0x29ds

.field public static final MSG_SMS_GET_VERSION_REQ:S = 0x1f7s

.field public static final MSG_SMS_GET_VERSION_RES:S = 0x1f8s

.field public static final MSG_SMS_GPIO_CONFIG_EX_REQ:S = 0x2c8s

.field public static final MSG_SMS_GPIO_CONFIG_EX_RES:S = 0x2c9s

.field public static final MSG_SMS_GPIO_GET_LEVEL_REQ:S = 0x1ffs

.field public static final MSG_SMS_GPIO_GET_LEVEL_RES:S = 0x200s

.field public static final MSG_SMS_GPIO_SET_LEVEL_REQ:S = 0x1fds

.field public static final MSG_SMS_GPIO_SET_LEVEL_RES:S = 0x1fes

.field public static final MSG_SMS_HOST_NOTIFICATION_IND:S = 0x2f3s

.field public static final MSG_SMS_HO_INBAND_POWER_IND:S = 0x277s

.field public static final MSG_SMS_HO_PER_SLICES_IND:S = 0x276s

.field public static final MSG_SMS_INIT_DEVICE_REQ:S = 0x242s

.field public static final MSG_SMS_INIT_DEVICE_RES:S = 0x243s

.field public static final MSG_SMS_INTERFACE_LOCK_IND:S = 0x325s

.field public static final MSG_SMS_INTERFACE_UNLOCK_IND:S = 0x326s

.field public static final MSG_SMS_ISDBT_TUNE_REQ:S = 0x308s

.field public static final MSG_SMS_ISDBT_TUNE_RES:S = 0x309s

.field public static final MSG_SMS_NO_SIGNAL_IND:S = 0x33cs

.field public static final MSG_SMS_REMOVE_CHANNEL_FILTER_REQ:S = 0x302s

.field public static final MSG_SMS_REMOVE_CHANNEL_FILTER_RES:S = 0x303s

.field public static final MSG_SMS_REMOVE_PID_FILTER_REQ:S = 0x25bs

.field public static final MSG_SMS_REMOVE_PID_FILTER_RES:S = 0x25cs

.field public static final MSG_SMS_RF_TUNE_REQ:S = 0x231s

.field public static final MSG_SMS_RF_TUNE_RES:S = 0x232s

.field public static final MSG_SMS_SET_OUTPUT_MODE_REQ:S = 0x248s

.field public static final MSG_SMS_SET_OUTPUT_MODE_RES:S = 0x249s

.field public static final MSG_SMS_SET_PERIODIC_STATISTICS_REQ:S = 0x344s

.field public static final MSG_SMS_SET_PERIODIC_STATISTICS_RES:S = 0x345s

.field public static final MSG_SMS_SIGNAL_DETECTED_IND:S = 0x33bs

.field public static final MSG_SMS_SMART_CARD_INIT_REQ:S = 0x35cs

.field public static final MSG_SMS_SMART_CARD_INIT_RES:S = 0x35ds

.field public static final MSG_SMS_SMART_CARD_READ_IND:S = 0x360s

.field public static final MSG_SMS_SMART_CARD_WRITE_REQ:S = 0x35es

.field public static final MSG_SMS_SMART_CARD_WRITE_RES:S = 0x35fs

.field public static final MSG_SMS_SWDOWNLOAD_TRIGGER_REQ:S = 0x298s

.field public static final MSG_SMS_SWDOWNLOAD_TRIGGER_RES:S = 0x299s

.field public static final MSG_SMS_TRANSMISSION_IND:S = 0x30es

.field public static final ONESEG:I = 0x1

.field public static final SMS_HOST_LIB:I = 0x96

.field public static final SMS_HOST_LIB_INTERNAL:I = 0x97

.field public static final SMS_HOST_LIB_INTERNAL2:I = 0x98

.field public static standard:I


# instance fields
.field public destinationId:I

.field public packetFeature:I

.field public packetLength:I

.field public packetType:I

.field public payload:[B

.field public payloadLength:I

.field public payloadOffset:I

.field public sourceId:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 19
    const/4 v0, 0x2

    sput v0, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    .line 174
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    return-void
.end method

.method public constructor <init>([B)V
    .locals 3
    .param p1, "buffer"    # [B

    .prologue
    .line 191
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    const/4 v0, 0x0

    array-length v1, p1

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/valups/protocol/siano/CommandPacket;->parseFromByteArray([BIIZ)V

    .line 194
    return-void
.end method

.method public constructor <init>([BII)V
    .locals 1
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 198
    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/valups/protocol/siano/CommandPacket;->parseFromByteArray([BIIZ)V

    .line 199
    return-void
.end method

.method public constructor <init>([BIIZ)V
    .locals 0
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "bufAlloc"    # Z

    .prologue
    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/valups/protocol/siano/CommandPacket;->parseFromByteArray([BIIZ)V

    .line 204
    return-void
.end method

.method public static createAddIpFilterPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "ip"    # I

    .prologue
    const/4 v6, 0x0

    .line 723
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 724
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x251

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 725
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 726
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 727
    const/16 v4, 0x24

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 728
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 729
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 730
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 732
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    const-wide/16 v4, 0x0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 733
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 734
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 735
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 736
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 737
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 738
    int-to-long v4, p0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 742
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 743
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 744
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 745
    return-object v2

    .line 739
    :catch_0
    move-exception v0

    .line 740
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createAddPidPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "pid"    # I

    .prologue
    const/4 v6, 0x0

    .line 460
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 461
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x259

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 462
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 463
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 464
    const/16 v4, 0xc

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 465
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 466
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 467
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 469
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 473
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 474
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 475
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 476
    return-object v2

    .line 470
    :catch_0
    move-exception v0

    .line 471
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createCmmbSetAutoOutputTs0Packet(Z)Lcom/valups/protocol/siano/CommandPacket;
    .locals 8
    .param p0, "enable"    # Z

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 985
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 986
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v6, 0x346

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 987
    const/16 v6, 0x96

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 988
    const/16 v6, 0xb

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 989
    const/16 v6, 0xc

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 990
    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 992
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 993
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 995
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    if-eqz p0, :cond_0

    :goto_0
    int-to-long v6, v4

    :try_start_0
    invoke-virtual {v3, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 999
    :goto_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1000
    iput v5, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1001
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1002
    return-object v2

    :cond_0
    move v4, v5

    .line 995
    goto :goto_0

    .line 996
    :catch_0
    move-exception v0

    .line 997
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public static createCmmbSetCaControlWordsPacket(II[B)Lcom/valups/protocol/siano/CommandPacket;
    .locals 6
    .param p0, "serviceHandle"    # I
    .param p1, "sfIndex"    # I
    .param p2, "cw"    # [B

    .prologue
    .line 1012
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 1013
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x36c

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 1014
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 1015
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 1016
    const/16 v4, 0x38

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 1017
    const/4 v4, 0x1

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 1019
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1020
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 1022
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 1023
    int-to-long v4, p1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 1024
    invoke-virtual {v3, p2}, Lcom/valups/io/ByteWriter;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1028
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1029
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1030
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1031
    return-object v2

    .line 1025
    :catch_0
    move-exception v0

    .line 1026
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createCmmbSetCaSaltKeysPacket(II[B[B[B)Lcom/valups/protocol/siano/CommandPacket;
    .locals 6
    .param p0, "serviceHandle"    # I
    .param p1, "sfIndex"    # I
    .param p2, "vidSalt"    # [B
    .param p3, "audSalt"    # [B
    .param p4, "dataSalt"    # [B

    .prologue
    .line 1041
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 1042
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x36e

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 1043
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 1044
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 1045
    const/16 v4, 0x28

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 1046
    const/4 v4, 0x1

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 1048
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1049
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 1051
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 1052
    int-to-long v4, p1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 1053
    invoke-virtual {v3, p2}, Lcom/valups/io/ByteWriter;->write([B)V

    .line 1054
    invoke-virtual {v3, p3}, Lcom/valups/io/ByteWriter;->write([B)V

    .line 1055
    invoke-virtual {v3, p4}, Lcom/valups/io/ByteWriter;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1059
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1060
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1061
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1062
    return-object v2

    .line 1056
    :catch_0
    move-exception v0

    .line 1057
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createCmmbSmdSnPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 1120
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 1121
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x36a

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 1122
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 1123
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 1124
    const/16 v4, 0x14

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 1125
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 1126
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1127
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 1129
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    const-wide/16 v4, 0x0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 1130
    const-wide/16 v4, 0x2

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 1131
    const/16 v4, 0x34

    invoke-virtual {v3, v4}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 1132
    const/16 v4, 0x22

    invoke-virtual {v3, v4}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 1133
    const/16 v4, 0x6c

    invoke-virtual {v3, v4}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 1134
    const/16 v4, 0x6e

    invoke-virtual {v3, v4}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1138
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1139
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1140
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1141
    return-object v2

    .line 1135
    :catch_0
    move-exception v0

    .line 1136
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createCmmbStartControlInfoPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 6

    .prologue
    .line 882
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 883
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x304

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 884
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 885
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 886
    const/16 v4, 0x10

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 887
    const/4 v4, 0x1

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 889
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 890
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 892
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    const-wide/16 v4, -0x1

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 893
    const-wide/16 v4, -0x1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 897
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 898
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 899
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 900
    return-object v2

    .line 894
    :catch_0
    move-exception v0

    .line 895
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createCmmbStartServicePacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 6
    .param p0, "serviceId"    # I

    .prologue
    .line 929
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 930
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x2fa

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 931
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 932
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 933
    const/16 v4, 0x14

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 934
    const/4 v4, 0x1

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 936
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 937
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 939
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    const-wide/16 v4, -0x1

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 940
    const-wide/16 v4, -0x1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 941
    int-to-long v4, p0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 945
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 946
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 947
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 948
    return-object v2

    .line 942
    :catch_0
    move-exception v0

    .line 943
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createCmmbStopControlInfoPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 910
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 911
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x306

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 912
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 913
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 914
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 915
    const/4 v1, 0x1

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 916
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 917
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 918
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 919
    return-object v0
.end method

.method public static createCmmbStopServicePacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 6
    .param p0, "serviceHandle"    # I

    .prologue
    .line 958
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 959
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x2fc

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 960
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 961
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 962
    const/16 v4, 0xc

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 963
    const/4 v4, 0x1

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 965
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 966
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 968
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 972
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 973
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 974
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 975
    return-object v2

    .line 969
    :catch_0
    move-exception v0

    .line 970
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createDataDownloadPacket(I[BII)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "address"    # I
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    const/4 v6, 0x0

    .line 305
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 306
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x294

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 307
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 308
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 309
    add-int/lit8 v4, p3, 0x8

    add-int/lit8 v4, v4, 0x4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 310
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 311
    add-int/lit8 v4, p3, 0x4

    new-array v4, v4, [B

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 312
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 313
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 315
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 316
    invoke-virtual {v3, p1, p2, p3}, Lcom/valups/io/ByteWriter;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 320
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 321
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 322
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 323
    return-object v2

    .line 317
    :catch_0
    move-exception v0

    .line 318
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createDataValidityPacket(II)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "address"    # I
    .param p1, "length"    # I

    .prologue
    const/4 v6, 0x0

    .line 333
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 334
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x296

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 335
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 336
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 337
    const/16 v4, 0x14

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 338
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 339
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 340
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 342
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 343
    int-to-long v4, p1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 344
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 348
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 349
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 350
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 351
    return-object v2

    .line 345
    :catch_0
    move-exception v0

    .line 346
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createFastInformationChannelPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 806
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 807
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x25d

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 808
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 809
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 810
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 811
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 812
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 813
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 814
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 815
    return-object v0
.end method

.method public static createGetIpFilterListPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 704
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 705
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x24a

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 706
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 707
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 708
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 709
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 710
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 711
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 712
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 713
    return-object v0
.end method

.method public static createGetStatisticPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 512
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 513
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    sget v1, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    sget v1, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1

    .line 514
    :cond_0
    const/16 v1, 0x28d

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 517
    :goto_0
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 518
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 519
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 520
    iput v3, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 521
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 522
    iput v3, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 523
    iput v3, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 524
    return-object v0

    .line 516
    :cond_1
    const/16 v1, 0x267

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    goto :goto_0
.end method

.method public static createGetVersionPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 535
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 536
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x29c

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 537
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 538
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 539
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 540
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 541
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 542
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 543
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 544
    return-object v0
.end method

.method public static createGpioConfigPacket(II)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "pinNumber"    # I
    .param p1, "output"    # I

    .prologue
    const/4 v6, 0x0

    .line 555
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 556
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x2c8

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 557
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 558
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 559
    const/16 v4, 0x20

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 560
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 562
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 563
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 565
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 566
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 567
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 568
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 569
    int-to-long v4, p1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 570
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 574
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 575
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 576
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 577
    return-object v2

    .line 571
    :catch_0
    move-exception v0

    .line 572
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createGpioGetLevelPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "pinNumber"    # I

    .prologue
    const/4 v6, 0x0

    .line 615
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 616
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x1ff

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 617
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 618
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 619
    const/16 v4, 0x10

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 620
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 621
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 622
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 624
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 625
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 629
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 630
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 631
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 632
    return-object v2

    .line 626
    :catch_0
    move-exception v0

    .line 627
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createGpioSetLevelPacket(II)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "pinNumber"    # I
    .param p1, "level"    # I

    .prologue
    const/4 v6, 0x0

    .line 587
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 588
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x1fd

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 589
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 590
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 591
    const/16 v4, 0x14

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 592
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 593
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 594
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 596
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 597
    int-to-long v4, p1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 598
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 602
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 603
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 604
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 605
    return-object v2

    .line 599
    :catch_0
    move-exception v0

    .line 600
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createInitDevicePacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 1

    .prologue
    .line 272
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/valups/protocol/siano/CommandPacket;->createInitDevicePacket(I)Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createInitDevicePacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "step"    # I

    .prologue
    const/4 v6, 0x0

    .line 277
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 278
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v3, 0x242

    iput v3, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 279
    if-nez p0, :cond_0

    .line 280
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 283
    :goto_0
    const/16 v3, 0xb

    iput v3, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 284
    const/16 v3, 0xc

    iput v3, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 285
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 286
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 288
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 292
    :goto_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    iput-object v3, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 293
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 294
    iget-object v3, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v3, v3

    iput v3, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 295
    return-object v2

    .line 282
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :cond_0
    const/16 v3, 0x97

    iput v3, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    goto :goto_0

    .line 289
    .restart local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :catch_0
    move-exception v0

    .line 290
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public static createRFTunePacket(II)Lcom/valups/protocol/siano/CommandPacket;
    .locals 9
    .param p0, "frequency"    # I
    .param p1, "bandwidth"    # I

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x5

    const/4 v6, 0x1

    .line 401
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 402
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-ne v4, v6, :cond_1

    .line 403
    const/16 v4, 0x308

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 407
    :goto_0
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 408
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 410
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-ne v4, v6, :cond_2

    .line 411
    const/16 v4, 0x18

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 417
    :goto_1
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-ne v4, v7, :cond_4

    .line 418
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 422
    :goto_2
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 423
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 425
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 426
    const v4, 0x6acfc0

    if-ne p1, v4, :cond_5

    .line 427
    const-wide/16 v4, 0x1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 435
    :goto_3
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-eq v4, v7, :cond_0

    .line 437
    const-wide/32 v4, 0xb71b00

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 438
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-ne v4, v6, :cond_0

    .line 439
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 444
    :cond_0
    :goto_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 445
    iput v8, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 446
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 447
    return-object v2

    .line 405
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v3    # "writer":Lcom/valups/io/ByteWriter;
    :cond_1
    const/16 v4, 0x231

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    goto :goto_0

    .line 412
    :cond_2
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-ne v4, v7, :cond_3

    .line 413
    const/16 v4, 0x10

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    goto :goto_1

    .line 415
    :cond_3
    const/16 v4, 0x14

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    goto :goto_1

    .line 420
    :cond_4
    iput v8, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    goto :goto_2

    .line 428
    .restart local v1    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v3    # "writer":Lcom/valups/io/ByteWriter;
    :cond_5
    const v4, 0x5b8d80

    if-ne p1, v4, :cond_6

    .line 429
    const-wide/16 v4, 0x2

    :try_start_1
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 441
    :catch_0
    move-exception v0

    .line 442
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .line 430
    .end local v0    # "e":Ljava/io/IOException;
    :cond_6
    const v4, 0x4c4b40

    if-ne p1, v4, :cond_7

    .line 431
    const-wide/16 v4, 0x3

    :try_start_2
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    goto :goto_3

    .line 433
    :cond_7
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3
.end method

.method public static createRemoveAllIpFilterPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 787
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 788
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x255

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 789
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 790
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 791
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 792
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 793
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 794
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 795
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 796
    return-object v0
.end method

.method public static createRemoveIpFilterPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "ip"    # I

    .prologue
    const/4 v6, 0x0

    .line 755
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 756
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x253

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 757
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 758
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 759
    const/16 v4, 0x24

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 760
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 761
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 762
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 764
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    const-wide/16 v4, 0x0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 765
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 766
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 767
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 768
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 769
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 770
    int-to-long v4, p0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 774
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 775
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 776
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 777
    return-object v2

    .line 771
    :catch_0
    move-exception v0

    .line 772
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createRemovePidPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "pid"    # I

    .prologue
    const/4 v6, 0x0

    .line 486
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 487
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x25b

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 488
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 489
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 490
    const/16 v4, 0xc

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 491
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 492
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 493
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 495
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 499
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 500
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 501
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 502
    return-object v2

    .line 496
    :catch_0
    move-exception v0

    .line 497
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createSWDownloadTriggerPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "address"    # I

    .prologue
    const/4 v6, 0x0

    .line 361
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 362
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x298

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 363
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 364
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 365
    const/16 v4, 0x1c

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 366
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 367
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 368
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 370
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 371
    sget v4, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    .line 373
    const-wide/16 v4, 0x3

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 374
    const-wide/16 v4, 0x200

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 375
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 376
    const-wide/16 v4, 0x1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 388
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 389
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 390
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 391
    return-object v2

    .line 380
    :cond_0
    const-wide/16 v4, 0x5

    :try_start_1
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 381
    const-wide/16 v4, 0x400

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 382
    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 383
    const-wide/16 v4, 0x4

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 385
    :catch_0
    move-exception v0

    .line 386
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createSetAllIpPacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "enabled"    # I

    .prologue
    const/4 v6, 0x0

    .line 830
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 831
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x244

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 832
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 833
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 834
    const/16 v4, 0xc

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 835
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 836
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 837
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 839
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 843
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 844
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 845
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 846
    return-object v2

    .line 840
    :catch_0
    move-exception v0

    .line 841
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createSetOutputModePacket(I)Lcom/valups/protocol/siano/CommandPacket;
    .locals 7
    .param p0, "mode"    # I

    .prologue
    const/4 v6, 0x0

    .line 856
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 857
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x248

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 858
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 859
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 860
    const/16 v4, 0xc

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 861
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 862
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 863
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 865
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 869
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 870
    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 871
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 872
    return-object v2

    .line 866
    :catch_0
    move-exception v0

    .line 867
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createSetPeriodicStatisticsPacket(Z)Lcom/valups/protocol/siano/CommandPacket;
    .locals 8
    .param p0, "enable"    # Z

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 1151
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 1152
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v6, 0x344

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 1153
    const/16 v6, 0x96

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 1154
    const/16 v6, 0xb

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 1155
    const/16 v6, 0xc

    iput v6, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 1156
    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 1158
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1159
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 1161
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    if-eqz p0, :cond_0

    :goto_0
    int-to-long v6, v4

    :try_start_0
    invoke-virtual {v3, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1165
    :goto_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1166
    iput v5, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1167
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1168
    return-object v2

    :cond_0
    move v4, v5

    .line 1161
    goto :goto_0

    .line 1162
    :catch_0
    move-exception v0

    .line 1163
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public static createSmartCardInitPacket()Lcom/valups/protocol/siano/CommandPacket;
    .locals 5

    .prologue
    const/4 v4, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 1072
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 1073
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x35c

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 1074
    const/16 v1, 0x96

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 1075
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 1076
    const/16 v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 1077
    iput v2, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 1078
    new-array v1, v4, [B

    iput-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1079
    iget-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    aput-byte v3, v1, v3

    .line 1080
    iget-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    aput-byte v3, v1, v2

    .line 1081
    iget-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    const/4 v2, 0x2

    aput-byte v3, v1, v2

    .line 1082
    iget-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    const/4 v2, 0x3

    aput-byte v3, v1, v2

    .line 1083
    iput v3, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1084
    iput v4, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1085
    return-object v0
.end method

.method public static createSmartCardWritePacket([B)Lcom/valups/protocol/siano/CommandPacket;
    .locals 2
    .param p0, "data"    # [B

    .prologue
    .line 1095
    new-instance v0, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 1096
    .local v0, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v1, 0x35e

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 1097
    const/16 v1, 0x97

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 1098
    const/16 v1, 0xb

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 1099
    array-length v1, p0

    add-int/lit8 v1, v1, 0x8

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 1100
    const/4 v1, 0x1

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 1102
    iput-object p0, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 1103
    const/4 v1, 0x0

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 1104
    iget-object v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v1, v1

    iput v1, v0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 1105
    return-object v0
.end method

.method public static createStartEnsemblePacket(II)Lcom/valups/protocol/siano/CommandPacket;
    .locals 6
    .param p0, "index"    # I
    .param p1, "id"    # I

    .prologue
    .line 677
    new-instance v2, Lcom/valups/protocol/siano/CommandPacket;

    invoke-direct {v2}, Lcom/valups/protocol/siano/CommandPacket;-><init>()V

    .line 678
    .local v2, "packet":Lcom/valups/protocol/siano/CommandPacket;
    const/16 v4, 0x246

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 679
    const/16 v4, 0x96

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 680
    const/16 v4, 0xb

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 681
    const/16 v4, 0x10

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 682
    const/4 v4, 0x1

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 683
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 684
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 686
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    int-to-long v4, p0

    :try_start_0
    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V

    .line 687
    int-to-long v4, p1

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32LE(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 691
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 692
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 693
    iget-object v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    array-length v4, v4

    iput v4, v2, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 694
    return-object v2

    .line 688
    :catch_0
    move-exception v0

    .line 689
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method


# virtual methods
.method public getLE32Data(I)I
    .locals 3
    .param p1, "index"    # I

    .prologue
    .line 252
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    add-int/lit8 v1, p1, 0x1

    mul-int/lit8 v1, v1, 0x4

    if-lt v0, v1, :cond_0

    .line 254
    iget-object v0, p0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v1, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    mul-int/lit8 v2, p1, 0x4

    add-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/valups/util/ByteUtil;->LE32([BI)I

    move-result v0

    .line 256
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getReturnCode()I
    .locals 2

    .prologue
    .line 262
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 264
    iget-object v0, p0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v1, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    invoke-static {v0, v1}, Lcom/valups/util/ByteUtil;->LE32([BI)I

    move-result v0

    .line 266
    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public isAddIpFilterResponse()Z
    .locals 2

    .prologue
    .line 750
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x252

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isAddPidResponse()Z
    .locals 2

    .prologue
    .line 481
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x25a

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbCAServiceIndicator()Z
    .locals 2

    .prologue
    .line 1183
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x323

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbSetAutoOutputTs0Response()Z
    .locals 2

    .prologue
    .line 1007
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x347

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbSetCaControlWorldsResponse()Z
    .locals 2

    .prologue
    .line 1036
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x36d

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbSetCaSaltKeysResponse()Z
    .locals 2

    .prologue
    .line 1067
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x36f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbSmdSnResponse()Z
    .locals 2

    .prologue
    .line 1146
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x36b

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbStartControlInfoResponse()Z
    .locals 2

    .prologue
    .line 905
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x305

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbStartServiceResponse()Z
    .locals 2

    .prologue
    .line 953
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x2fb

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbStopControlInfoResponse()Z
    .locals 2

    .prologue
    .line 924
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x307

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isCmmbStopServiceResponse()Z
    .locals 2

    .prologue
    .line 980
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x2fd

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDabChannel()Z
    .locals 2

    .prologue
    .line 642
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x25f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDataDownloadResponse()Z
    .locals 2

    .prologue
    .line 328
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x295

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDataMessage()Z
    .locals 2

    .prologue
    .line 825
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x2bb

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDataValidityResponse()Z
    .locals 2

    .prologue
    .line 356
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x297

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFastInformationChannelResponse()Z
    .locals 2

    .prologue
    .line 820
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x25e

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isGetIpFilterListResponse()Z
    .locals 2

    .prologue
    .line 718
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x24b

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isGetStatisticResponse()Z
    .locals 2

    .prologue
    .line 529
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x268

    if-eq v0, v1, :cond_0

    .line 530
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x28e

    if-eq v0, v1, :cond_0

    .line 529
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isGetVersionResponse()Z
    .locals 2

    .prologue
    .line 549
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x1f8

    if-eq v0, v1, :cond_0

    .line 550
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x29d

    if-eq v0, v1, :cond_0

    .line 549
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isGpioConfigResponse()Z
    .locals 2

    .prologue
    .line 582
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x2c9

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isGpioGetLevelPacket()Z
    .locals 2

    .prologue
    .line 637
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x200

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isGpioSetLevelPacket()Z
    .locals 2

    .prologue
    .line 610
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x1fe

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHOInbandPower()Z
    .locals 2

    .prologue
    .line 652
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x277

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHOPerSliceInd()Z
    .locals 2

    .prologue
    .line 647
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x276

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isHostNotificationIndicator()Z
    .locals 2

    .prologue
    .line 1178
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x2f3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInitDeviceResponse()Z
    .locals 2

    .prologue
    .line 300
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x243

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInterfaceLock()Z
    .locals 2

    .prologue
    .line 667
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x325

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInterfaceUnlock()Z
    .locals 2

    .prologue
    .line 672
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x326

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isNoSignalResponse()Z
    .locals 2

    .prologue
    .line 662
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x33c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRFTuneResponse()Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 452
    sget v2, Lcom/valups/protocol/siano/CommandPacket;->standard:I

    if-ne v2, v0, :cond_2

    .line 453
    iget v2, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v3, 0x309

    if-ne v2, v3, :cond_1

    .line 455
    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    .line 453
    goto :goto_0

    .line 455
    :cond_2
    iget v2, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v3, 0x232

    if-eq v2, v3, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public isRemoveAllIpFilterResponse()Z
    .locals 2

    .prologue
    .line 801
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x256

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRemoveIpFilterResponse()Z
    .locals 2

    .prologue
    .line 782
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x254

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isRemovePidResponse()Z
    .locals 2

    .prologue
    .line 507
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x25c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSWDownloadTriggerResponse()Z
    .locals 2

    .prologue
    .line 396
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x299

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSetAllIpResponse()Z
    .locals 2

    .prologue
    .line 851
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x245

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSetOutputModeResponse()Z
    .locals 2

    .prologue
    .line 877
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x249

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSetPeriodicStatisticsResponse()Z
    .locals 2

    .prologue
    .line 1173
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x345

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSignalDetected()Z
    .locals 2

    .prologue
    .line 657
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x33b

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSmartCardInitRespone()Z
    .locals 2

    .prologue
    .line 1090
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x35d

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSmartCardReadIndicator()Z
    .locals 2

    .prologue
    .line 1115
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x360

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSmartCardWriteResonse()Z
    .locals 2

    .prologue
    .line 1110
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x35f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isStartEnsembleResponse()Z
    .locals 2

    .prologue
    .line 699
    iget v0, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v1, 0x247

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public parseFromByteArray([BIIZ)V
    .locals 5
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .param p4, "bufAlloc"    # Z

    .prologue
    const/16 v4, 0x8

    .line 209
    new-instance v1, Lcom/valups/io/ByteReader;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1, p2, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v1, v2}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 212
    .local v1, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16LE()J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    .line 214
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    .line 215
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    .line 216
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16LE()J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    .line 217
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16LE()J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    .line 218
    if-le p3, v4, :cond_0

    .line 220
    if-eqz p4, :cond_1

    .line 221
    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    .line 224
    :goto_0
    const/16 v2, 0x8

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    .line 225
    add-int/lit8 v2, p3, -0x8

    iput v2, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    .line 230
    :cond_0
    :goto_1
    return-void

    .line 223
    :cond_1
    iput-object p1, p0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 227
    :catch_0
    move-exception v0

    .line 228
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public toByteArray()[B
    .locals 6

    .prologue
    .line 234
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 235
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 237
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    :try_start_0
    iget v3, p0, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16LE(J)V

    .line 238
    iget v3, p0, Lcom/valups/protocol/siano/CommandPacket;->sourceId:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 239
    iget v3, p0, Lcom/valups/protocol/siano/CommandPacket;->destinationId:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 240
    iget v3, p0, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16LE(J)V

    .line 241
    iget v3, p0, Lcom/valups/protocol/siano/CommandPacket;->packetFeature:I

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16LE(J)V

    .line 242
    iget-object v3, p0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    if-eqz v3, :cond_0

    .line 243
    iget-object v3, p0, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v4, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v5, p0, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-virtual {v2, v3, v4, v5}, Lcom/valups/io/ByteWriter;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 247
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    return-object v3

    .line 244
    :catch_0
    move-exception v0

    .line 245
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method
