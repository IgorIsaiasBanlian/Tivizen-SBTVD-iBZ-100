.class public Lcom/valups/protocol/glovane/CommandPacket;
.super Ljava/lang/Object;
.source "CommandPacket.java"


# static fields
.field public static final CMD_CLEAR_DB:I = 0x10

.field public static final CMD_DAB_GET_CH_INFO:I = 0x62

.field public static final CMD_DAB_GET_CH_LABEL:I = 0x63

.field public static final CMD_DAB_GET_CONFIG:I = 0x41

.field public static final CMD_DAB_GET_ESB_INFO:I = 0x64

.field public static final CMD_DAB_GET_ESB_LABEL:I = 0x65

.field public static final CMD_DAB_GET_FAVOR_CH_INFO:I = 0x67

.field public static final CMD_DAB_GET_FAVOR_CH_LABEL:I = 0x68

.field public static final CMD_DAB_GET_FREQ_INFO:I = 0x69

.field public static final CMD_DAB_GET_PLAY_INFO:I = 0x60

.field public static final CMD_DAB_GET_SIGNAL_STATUS:I = 0x61

.field public static final CMD_DAB_GET_SOFT_MUTE_BER_THRESHOLD:I = 0x47

.field public static final CMD_DAB_GET_SOFT_MUTE_CFG:I = 0x45

.field public static final CMD_DAB_GET_SVC_FOLLOWING_CFG:I = 0x43

.field public static final CMD_DAB_SCAN:I = 0x51

.field public static final CMD_DAB_SELECT:I = 0x50

.field public static final CMD_DAB_SET_BG_SCAN:I = 0x71

.field public static final CMD_DAB_SET_CONFIG:I = 0x40

.field public static final CMD_DAB_SET_DUMP_DATA:I = 0x70

.field public static final CMD_DAB_SET_FAVOR_CH:I = 0x66

.field public static final CMD_DAB_SET_SOFT_MUTE_BER_THRESHOLD:I = 0x46

.field public static final CMD_DAB_SET_SOFT_MUTE_CFG:I = 0x44

.field public static final CMD_DAB_SET_SVC_FOLLOWING_CFG:I = 0x42

.field public static final CMD_DAB_STOP:I = 0x53

.field public static final CMD_DAB_TUNE:I = 0x52

.field public static final CMD_FM_GET_CONFIG:I = 0x81

.field public static final CMD_FM_GET_FAVOR_CH:I = 0xa4

.field public static final CMD_FM_GET_MODE:I = 0x83

.field public static final CMD_FM_GET_PLAY_INFO:I = 0xa0

.field public static final CMD_FM_GET_PRESET_CH_INFO:I = 0xa2

.field public static final CMD_FM_GET_SIGNAL_STATUS:I = 0xa1

.field public static final CMD_FM_SCAN:I = 0x91

.field public static final CMD_FM_SEEK:I = 0x92

.field public static final CMD_FM_SELECT:I = 0x90

.field public static final CMD_FM_SET_CONFIG:I = 0x80

.field public static final CMD_FM_SET_FAVOR_CH:I = 0xa3

.field public static final CMD_FM_SET_MODE:I = 0x82

.field public static final CMD_FM_STOP:I = 0x93

.field public static final CMD_GET_PLAY_MODE:I = 0x3

.field public static final CMD_GET_SDK_VERSION:I = 0x1

.field public static final CMD_GET_SYS_INFO:I = 0x13

.field public static final CMD_GET_TIME_INFO:I = 0x9

.field public static final CMD_INVALID:I = -0x1

.field public static final CMD_SAVE_DB:I = 0x11

.field public static final CMD_SET_ADC:I = 0x15

.field public static final CMD_SET_PLAY_MODE:I = 0x2

.field public static final CMD_UPDATE_FW:I = 0x14

.field public static final DAB:I = 0x1

.field public static final RPT_ADC_INFO:I = 0xf2

.field public static final RPT_BOOT_DONE:I = 0xf0

.field public static final RPT_DAB_ANNOUNCEMENT:I = 0xc9

.field public static final RPT_DAB_CH_LIST_CHANGED:I = 0xc8

.field public static final RPT_DAB_DATA_READY_0:I = 0xd0

.field public static final RPT_DAB_DATA_READY_1:I = 0xd1

.field public static final RPT_DAB_DATA_READY_2:I = 0xd2

.field public static final RPT_DAB_DATA_READY_3:I = 0xd3

.field public static final RPT_DAB_DLS_READY:I = 0xc4

.field public static final RPT_DAB_DL_PLUS_READY:I = 0xc5

.field public static final RPT_DAB_INTELLITEXT_READY:I = 0xc7

.field public static final RPT_DAB_PLAY_INFO:I = 0xc0

.field public static final RPT_DAB_SCAN_INFO:I = 0xc2

.field public static final RPT_DAB_SIGNAL_STATUS:I = 0xc1

.field public static final RPT_DAB_SLS_READY:I = 0xc6

.field public static final RPT_DAB_SVC_FOLLOWING:I = 0xca

.field public static final RPT_DAB_SVC_FOLLOWING_FM_INFO:I = 0xcb

.field public static final RPT_FM_PLAY_INFO:I = 0xe0

.field public static final RPT_FM_RDS_READY:I = 0xe3

.field public static final RPT_FM_SCAN_INFO:I = 0xe2

.field public static final RPT_FM_SIGNAL_STATUS:I = 0xe1

.field public static final RPT_TIME_INFO:I = 0xf1

.field public static final TAG:Ljava/lang/String; = "CommandPacket Glovane"

.field static packetBuffer:[B

.field private static packetNumber:I

.field public static standard:I


# instance fields
.field private check_sum:I

.field private command_id:I

.field private command_seg:I

.field private data:[B

.field private dataOffset:I

.field private data_length:I

.field private packet_num:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 18
    const/4 v0, 0x1

    sput v0, Lcom/valups/protocol/glovane/CommandPacket;->standard:I

    .line 190
    const/4 v0, -0x1

    sput v0, Lcom/valups/protocol/glovane/CommandPacket;->packetNumber:I

    .line 343
    const/16 v0, 0x40

    new-array v0, v0, [B

    sput-object v0, Lcom/valups/protocol/glovane/CommandPacket;->packetBuffer:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    return-void
.end method

.method public static createInvalidPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 275
    new-instance v0, Lcom/valups/protocol/glovane/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/CommandPacket;-><init>()V

    .line 276
    .local v0, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    const/4 v1, -0x1

    iput v1, v0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    .line 277
    return-object v0
.end method

.method public static getNextPacketNum()I
    .locals 2

    .prologue
    .line 193
    sget v0, Lcom/valups/protocol/glovane/CommandPacket;->packetNumber:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/valups/protocol/glovane/CommandPacket;->packetNumber:I

    .line 194
    sget v0, Lcom/valups/protocol/glovane/CommandPacket;->packetNumber:I

    const/16 v1, 0x100

    if-ne v0, v1, :cond_0

    .line 195
    const/4 v0, 0x0

    sput v0, Lcom/valups/protocol/glovane/CommandPacket;->packetNumber:I

    .line 196
    :cond_0
    sget v0, Lcom/valups/protocol/glovane/CommandPacket;->packetNumber:I

    return v0
.end method


# virtual methods
.method public calcCheckSum()I
    .locals 5

    .prologue
    .line 177
    const/4 v1, 0x0

    .line 178
    .local v1, "calced_check_sum":I
    iget v3, p0, Lcom/valups/protocol/glovane/CommandPacket;->packet_num:I

    iget v4, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    add-int v1, v3, v4

    .line 180
    iget-object v3, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    if-eqz v3, :cond_0

    .line 182
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    iget v3, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    if-lt v2, v3, :cond_1

    .line 187
    .end local v2    # "i":I
    :cond_0
    return v1

    .line 183
    .restart local v2    # "i":I
    :cond_1
    iget-object v3, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    iget v4, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    add-int/2addr v4, v2

    aget-byte v0, v3, v4

    .line 184
    .local v0, "b":I
    and-int/lit16 v3, v0, 0xff

    add-int/2addr v1, v3

    .line 182
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public copyData([BII)V
    .locals 3
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 172
    iget-object v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    iget v1, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    iget v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    if-le v2, p3, :cond_0

    .end local p3    # "length":I
    :goto_0
    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 173
    return-void

    .line 172
    .restart local p3    # "length":I
    :cond_0
    iget p3, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    goto :goto_0
.end method

.method public create(III[B)Z
    .locals 7
    .param p1, "commandId"    # I
    .param p2, "currentSegment"    # I
    .param p3, "totalSegment"    # I
    .param p4, "buffer"    # [B

    .prologue
    const/4 v5, 0x0

    .line 201
    if-nez p4, :cond_0

    move v6, v5

    :goto_0
    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lcom/valups/protocol/glovane/CommandPacket;->create(III[BII)Z

    move-result v0

    return v0

    :cond_0
    array-length v6, p4

    goto :goto_0
.end method

.method public create(III[BII)Z
    .locals 3
    .param p1, "commandId"    # I
    .param p2, "currentSegment"    # I
    .param p3, "totalSegment"    # I
    .param p4, "buffer"    # [B
    .param p5, "offset"    # I
    .param p6, "length"    # I

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 206
    const/16 v2, 0x18

    if-le p6, v2, :cond_1

    .line 237
    :cond_0
    :goto_0
    return v0

    .line 209
    :cond_1
    const/16 v2, 0x40

    if-ge p3, v2, :cond_0

    .line 212
    invoke-static {}, Lcom/valups/protocol/glovane/CommandPacket;->getNextPacketNum()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->packet_num:I

    .line 213
    iput p1, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    .line 215
    add-int/lit8 v2, p2, -0x1

    sub-int v2, p3, v2

    iput v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    .line 216
    if-ne p2, v1, :cond_2

    .line 218
    iget v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    or-int/lit16 v2, v2, 0x80

    iput v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    .line 221
    :cond_2
    if-ne p3, p2, :cond_3

    .line 223
    iget v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    or-int/lit8 v2, v2, 0x40

    iput v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    .line 226
    :cond_3
    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    .line 228
    if-eqz p4, :cond_4

    .line 230
    iput-object p4, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    .line 231
    iput p5, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    .line 232
    iput p6, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    .line 235
    :cond_4
    invoke-virtual {p0}, Lcom/valups/protocol/glovane/CommandPacket;->calcCheckSum()I

    move-result v0

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->check_sum:I

    move v0, v1

    .line 237
    goto :goto_0
.end method

.method public create([B)Z
    .locals 2
    .param p1, "buffer"    # [B

    .prologue
    .line 242
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->create([BII)Z

    move-result v0

    return v0
.end method

.method public create([BII)Z
    .locals 2
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 247
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->packet_num:I

    .line 248
    add-int/lit8 v0, p2, 0x1

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    .line 249
    add-int/lit8 v0, p2, 0x2

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    .line 250
    add-int/lit8 v0, p2, 0x3

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    .line 251
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    if-lez v0, :cond_0

    .line 253
    iput-object p1, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    .line 254
    add-int/lit8 v0, p2, 0x4

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    .line 259
    :goto_0
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    iget v1, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/valups/util/ByteUtil;->LE16([BI)I

    move-result v0

    iput v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->check_sum:I

    .line 270
    const/4 v0, 0x1

    return v0

    .line 257
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    goto :goto_0
.end method

.method public fromByteArray([BII)Z
    .locals 4
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    const/4 v0, 0x0

    .line 324
    const/4 v1, 0x4

    if-le p3, v1, :cond_2

    .line 326
    aget-byte v1, p1, p2

    const/16 v2, 0x35

    if-ne v1, v2, :cond_0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_1

    .line 328
    :cond_0
    const-string v1, "CommandPacket Glovane"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Magic bytes unexpected [0]="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-byte v3, p1, p2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", [1]="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p2, 0x1

    aget-byte v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :cond_1
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    const/16 v2, 0x55

    if-ne v1, v2, :cond_3

    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    const/16 v2, -0x56

    if-ne v1, v2, :cond_3

    .line 332
    add-int/lit8 v0, p2, 0x4

    add-int/lit8 v1, p3, -0x4

    invoke-virtual {p0, p1, v0, v1}, Lcom/valups/protocol/glovane/CommandPacket;->create([BII)Z

    move-result v0

    .line 340
    :cond_2
    :goto_0
    return v0

    .line 335
    :cond_3
    const-string v1, "CommandPacket Glovane"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Sync bytes mismatch [2]="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v3, p2, 0x2

    aget-byte v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", [3]="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    add-int/lit8 v3, p2, 0x3

    aget-byte v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public getCommandId()I
    .locals 1

    .prologue
    .line 120
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    return v0
.end method

.method public getData()[B
    .locals 5

    .prologue
    .line 150
    iget v1, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    if-nez v1, :cond_0

    .line 151
    iget-object v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    .line 156
    :goto_0
    return-object v0

    .line 154
    :cond_0
    iget v1, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    new-array v0, v1, [B

    .line 155
    .local v0, "tmp":[B
    iget-object v1, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    iget v2, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    const/4 v3, 0x0

    iget v4, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    invoke-static {v1, v2, v0, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0
.end method

.method public getDataLength()I
    .locals 1

    .prologue
    .line 145
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    return v0
.end method

.method public getDataOffset()I
    .locals 1

    .prologue
    .line 167
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    return v0
.end method

.method public getInternalDataBuffer()[B
    .locals 1

    .prologue
    .line 162
    iget-object v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    return-object v0
.end method

.method public getPacketNumber()I
    .locals 1

    .prologue
    .line 125
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->packet_num:I

    return v0
.end method

.method public getSegmentNumber()I
    .locals 1

    .prologue
    .line 130
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    and-int/lit8 v0, v0, 0x3f

    return v0
.end method

.method public isFirstSegment()Z
    .locals 1

    .prologue
    .line 135
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isLastSegment()Z
    .locals 1

    .prologue
    .line 140
    iget v0, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public readFromStream(Ljava/io/InputStream;)Z
    .locals 3
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 347
    sget-object v2, Lcom/valups/protocol/glovane/CommandPacket;->packetBuffer:[B

    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    .line 349
    .local v0, "n":I
    const/4 v2, 0x4

    if-gt v0, v2, :cond_0

    .line 361
    :goto_0
    return v1

    :cond_0
    sget-object v2, Lcom/valups/protocol/glovane/CommandPacket;->packetBuffer:[B

    invoke-virtual {p0, v2, v1, v0}, Lcom/valups/protocol/glovane/CommandPacket;->fromByteArray([BII)Z

    move-result v1

    goto :goto_0
.end method

.method public writeToStream(Ljava/io/OutputStream;)Z
    .locals 8
    .param p1, "out"    # Ljava/io/OutputStream;

    .prologue
    const/4 v4, 0x0

    .line 282
    iget v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    const/4 v6, -0x1

    if-ne v5, v6, :cond_0

    .line 284
    const-string v5, "CommandPacket Glovane"

    const-string v6, "Invalid packet cannot be written"

    invoke-static {v5, v6}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    :goto_0
    return v4

    .line 288
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 289
    .local v0, "baout":Ljava/io/ByteArrayOutputStream;
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v0}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 291
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    const-wide/16 v6, 0x1510

    :try_start_0
    invoke-virtual {v3, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 292
    const-wide/16 v6, 0x55aa

    invoke-virtual {v3, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 293
    iget v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->packet_num:I

    invoke-virtual {v3, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 294
    iget v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_id:I

    invoke-virtual {v3, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 295
    iget v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->command_seg:I

    invoke-virtual {v3, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 296
    iget v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    invoke-virtual {v3, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 297
    iget-object v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    if-eqz v5, :cond_1

    .line 298
    iget-object v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->data:[B

    iget v6, p0, Lcom/valups/protocol/glovane/CommandPacket;->dataOffset:I

    iget v7, p0, Lcom/valups/protocol/glovane/CommandPacket;->data_length:I

    invoke-virtual {v3, v5, v6, v7}, Lcom/valups/io/ByteWriter;->write([BII)V

    .line 299
    :cond_1
    iget v5, p0, Lcom/valups/protocol/glovane/CommandPacket;->check_sum:I

    int-to-long v6, v5

    invoke-virtual {v3, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 305
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 314
    .local v1, "byteData":[B
    :try_start_1
    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 319
    const/4 v4, 0x1

    goto :goto_0

    .line 300
    .end local v1    # "byteData":[B
    :catch_0
    move-exception v2

    .line 301
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 315
    .end local v2    # "e":Ljava/io/IOException;
    .restart local v1    # "byteData":[B
    :catch_1
    move-exception v2

    .line 316
    .restart local v2    # "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method
