.class public Lcom/valups/protocol/udp/CommandPacket;
.super Ljava/lang/Object;
.source "CommandPacket.java"


# static fields
.field public static final ADD_PID_DVBT:I = 0x262

.field public static final AV_ACK_PACKET:I = 0xef

.field public static final AV_EMERGENCY_PACKET:I = 0xcf

.field public static final AV_TYPE1_PACKET:I = 0xaf

.field public static final AV_TYPE2_PACKET:I = 0xbf

.field public static final BATTERY_STATUS:I = 0x83

.field public static final CHANGE_BATTERY_MODE:I = 0x84

.field public static final CHANNEL_SCAN_1SEG:I = 0x64

.field public static final CHANNEL_SCAN_DVBT:I = 0x258

.field public static final CHANNEL_SCAN_TDMB:I = 0x78

.field public static final CLOSE_SESSION:I = 0x1f

.field public static final DOWNLOAD_MICROCODE:I = 0xc9

.field public static final DVBT:I = 0x2

.field public static final FIC_DATA_TDMB:I = 0x79

.field public static final FIRMWARE_UPGRADE:I = 0xc8

.field public static final GET_DEV_INFO:I = 0x28

.field public static final HEARTBEAT_PACKET:I = 0x5f

.field public static final HEARTBEAT_TO_ANDROID:I = 0x17

.field public static final HEARTBEAT_TO_DEVICE:I = 0x16

.field public static final MAJOR_VERSION:I = 0x1

.field public static final MINOR_VERSION:I = 0x1

.field public static final ONESEG:I = 0x1

.field public static final OPEN_SESSION:I = 0x1e

.field public static final REQUEST_PACKET:I = 0x1f

.field public static final RESPAWN:I = 0x15

.field public static final RESPONSE_PACKET:I = 0x3f

.field public static final SELECT_CHANNEL_1SEG:I = 0x6e

.field public static final SELECT_CHANNEL_DVBT:I = 0x25b

.field public static final SELECT_CHANNEL_TDMB:I = 0x7a

.field public static final STOP_STREAMING_DVBT:I = 0x25c

.field public static final STOP_STREAM_1SEG:I = 0x6f

.field public static final STOP_STREAM_TDMB:I = 0x7b

.field public static final SUMMON:I = 0x14

.field public static final SUMMON_RESPAWN_PACKET:I = 0x4f

.field public static standard:I


# instance fields
.field public avStreamPort:I

.field public batteryMode:I

.field public batteryStatus:I

.field public ber:I

.field public checksum:I

.field public commandId:I

.field public commandPort:I

.field public delayTime:I

.field public heartBeatPort:I

.field public heartBeatSequence:I

.field public inbandPower:I

.field public ipAddress:I

.field public majorVersion:I

.field public minorVersion:I

.field public packetType:I

.field public parameter:I

.field public payloadBuffer:[B

.field public payloadOffset:I

.field public payloadSize:I

.field public resultCode:I

.field public sequence:I

.field public snr:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 15
    const/4 v0, 0x2

    sput v0, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    .line 53
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    return-void
.end method

.method public constructor <init>([B)V
    .locals 2
    .param p1, "buffer"    # [B

    .prologue
    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/valups/protocol/udp/CommandPacket;->parseFromByteArray([BII)V

    .line 96
    return-void
.end method

.method public constructor <init>([BII)V
    .locals 0
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .prologue
    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    invoke-virtual {p0, p1, p2, p3}, Lcom/valups/protocol/udp/CommandPacket;->parseFromByteArray([BII)V

    .line 101
    return-void
.end method

.method public static createAddPidPacket(I)Lcom/valups/protocol/udp/CommandPacket;
    .locals 7
    .param p0, "pid"    # I

    .prologue
    const/4 v6, 0x0

    .line 425
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v2

    .line 426
    .local v2, "packet":Lcom/valups/protocol/udp/CommandPacket;
    sget v3, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 427
    const/16 v3, 0x262

    iput v3, v2, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 430
    iput v6, v2, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 431
    const/4 v3, 0x4

    iput v3, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 433
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 435
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    int-to-long v4, p0

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 439
    :goto_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    iput-object v3, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 440
    iput v6, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    .line 441
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "packet":Lcom/valups/protocol/udp/CommandPacket;
    :goto_1
    return-object v2

    .line 429
    .restart local v2    # "packet":Lcom/valups/protocol/udp/CommandPacket;
    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    .line 436
    .restart local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :catch_0
    move-exception v0

    .line 437
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public static createAvAckPacket(I)Lcom/valups/protocol/udp/CommandPacket;
    .locals 3
    .param p0, "sequence"    # I

    .prologue
    const/4 v2, 0x1

    .line 469
    new-instance v0, Lcom/valups/protocol/udp/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/udp/CommandPacket;-><init>()V

    .line 470
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0xef

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    .line 471
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->majorVersion:I

    .line 472
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->minorVersion:I

    .line 473
    iput p0, v0, Lcom/valups/protocol/udp/CommandPacket;->sequence:I

    .line 474
    return-object v0
.end method

.method public static createChannelScanPacket(J)Lcom/valups/protocol/udp/CommandPacket;
    .locals 6
    .param p0, "frequency"    # J

    .prologue
    const/4 v5, 0x1

    .line 356
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v2

    .line 357
    .local v2, "packet":Lcom/valups/protocol/udp/CommandPacket;
    sget v3, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    if-ne v3, v5, :cond_1

    .line 358
    const/16 v3, 0x64

    iput v3, v2, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 361
    :cond_0
    :goto_0
    iput v5, v2, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 362
    const/4 v3, 0x4

    iput v3, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 364
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 366
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v3, p0, p1}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 370
    :goto_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    iput-object v3, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 371
    const/4 v3, 0x0

    iput v3, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    .line 372
    return-object v2

    .line 359
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :cond_1
    sget v3, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 360
    const/16 v3, 0x258

    iput v3, v2, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    goto :goto_0

    .line 367
    .restart local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :catch_0
    move-exception v0

    .line 368
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method public static createCloseSessionPacket(I)Lcom/valups/protocol/udp/CommandPacket;
    .locals 2
    .param p0, "sessionId"    # I

    .prologue
    .line 313
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    .line 314
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0x1f

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 315
    iput p0, v0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 316
    const/4 v1, 0x0

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 317
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 318
    return-object v0
.end method

.method public static createFirmwareUpgradePacket(I[BII)Lcom/valups/protocol/udp/CommandPacket;
    .locals 3
    .param p0, "sequenceNumber"    # I
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    const/4 v2, 0x0

    .line 446
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    .line 447
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0xc8

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 448
    iput p0, v0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 449
    if-eqz p1, :cond_1

    array-length v1, p1

    if-le v1, p2, :cond_1

    if-lez p3, :cond_1

    .line 451
    array-length v1, p1

    sub-int/2addr v1, p2

    if-ge v1, p3, :cond_0

    .line 452
    array-length v1, p1

    sub-int p3, v1, p2

    .line 454
    :cond_0
    iput p3, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 455
    new-array v1, p3, [B

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 456
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    .line 457
    iget-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    invoke-static {p1, p2, v1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 464
    :goto_0
    return-object v0

    .line 461
    :cond_1
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 462
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    goto :goto_0
.end method

.method public static createGetDevInfoPacket()Lcom/valups/protocol/udp/CommandPacket;
    .locals 2

    .prologue
    .line 323
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    .line 324
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0x28

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 325
    const/4 v1, 0x1

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 326
    const/4 v1, 0x0

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 327
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 328
    return-object v0
.end method

.method public static createHeartBeatPacket(I)Lcom/valups/protocol/udp/CommandPacket;
    .locals 3
    .param p0, "sequenceNumber"    # I

    .prologue
    const/4 v2, 0x1

    .line 283
    new-instance v0, Lcom/valups/protocol/udp/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/udp/CommandPacket;-><init>()V

    .line 284
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0x5f

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    .line 285
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->majorVersion:I

    .line 286
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->minorVersion:I

    .line 287
    const/16 v1, 0x16

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 288
    iput p0, v0, Lcom/valups/protocol/udp/CommandPacket;->sequence:I

    .line 289
    return-object v0
.end method

.method public static createMicrocodeDownloadPacket(I[BII)Lcom/valups/protocol/udp/CommandPacket;
    .locals 3
    .param p0, "sequenceNumber"    # I
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    const/4 v2, 0x0

    .line 333
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    .line 334
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0xc9

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 335
    iput p0, v0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 336
    if-eqz p1, :cond_1

    array-length v1, p1

    if-le v1, p2, :cond_1

    if-lez p3, :cond_1

    .line 338
    array-length v1, p1

    sub-int/2addr v1, p2

    if-ge v1, p3, :cond_0

    .line 339
    array-length v1, p1

    sub-int p3, v1, p2

    .line 341
    :cond_0
    iput p3, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 342
    new-array v1, p3, [B

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 343
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    .line 344
    iget-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    invoke-static {p1, p2, v1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 351
    :goto_0
    return-object v0

    .line 348
    :cond_1
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 349
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    goto :goto_0
.end method

.method public static createOpenSessionPacket(I)Lcom/valups/protocol/udp/CommandPacket;
    .locals 2
    .param p0, "sessionId"    # I

    .prologue
    .line 303
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    .line 304
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0x1e

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 305
    iput p0, v0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 306
    const/4 v1, 0x0

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 307
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 308
    return-object v0
.end method

.method public static createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 294
    new-instance v0, Lcom/valups/protocol/udp/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/udp/CommandPacket;-><init>()V

    .line 295
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0x1f

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    .line 296
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->majorVersion:I

    .line 297
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->minorVersion:I

    .line 298
    return-object v0
.end method

.method public static createRespawnPacket(Lcom/valups/protocol/udp/CommandPacket;)Lcom/valups/protocol/udp/CommandPacket;
    .locals 3
    .param p0, "summonPacket"    # Lcom/valups/protocol/udp/CommandPacket;

    .prologue
    const/4 v2, 0x1

    .line 269
    new-instance v0, Lcom/valups/protocol/udp/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/udp/CommandPacket;-><init>()V

    .line 270
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    const/16 v1, 0x4f

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    .line 271
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->majorVersion:I

    .line 272
    iput v2, v0, Lcom/valups/protocol/udp/CommandPacket;->minorVersion:I

    .line 273
    const/16 v1, 0x15

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 274
    iget v1, p0, Lcom/valups/protocol/udp/CommandPacket;->ipAddress:I

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->ipAddress:I

    .line 275
    iget v1, p0, Lcom/valups/protocol/udp/CommandPacket;->commandPort:I

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandPort:I

    .line 276
    iget v1, p0, Lcom/valups/protocol/udp/CommandPacket;->heartBeatPort:I

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->heartBeatPort:I

    .line 277
    iget v1, p0, Lcom/valups/protocol/udp/CommandPacket;->avStreamPort:I

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->avStreamPort:I

    .line 278
    return-object v0
.end method

.method public static createSelectChannelPacket(JI)Lcom/valups/protocol/udp/CommandPacket;
    .locals 8
    .param p0, "frequency"    # J
    .param p2, "bandwidth"    # I

    .prologue
    const/4 v6, 0x1

    .line 377
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v2

    .line 378
    .local v2, "packet":Lcom/valups/protocol/udp/CommandPacket;
    sget v4, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    if-ne v4, v6, :cond_2

    .line 380
    const/16 v4, 0x6e

    iput v4, v2, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 381
    const/16 v4, 0x3c0

    iput v4, v2, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 382
    const/4 p2, 0x0

    .line 390
    :cond_0
    :goto_0
    if-lez p2, :cond_3

    .line 391
    const/16 v4, 0x8

    iput v4, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 395
    :goto_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 397
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    new-instance v3, Lcom/valups/io/ByteWriter;

    invoke-direct {v3, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 398
    .local v3, "writer":Lcom/valups/io/ByteWriter;
    invoke-virtual {v3, p0, p1}, Lcom/valups/io/ByteWriter;->writeInt32(J)V

    .line 399
    if-lez p2, :cond_1

    .line 400
    int-to-long v4, p2

    invoke-virtual {v3, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 404
    .end local v3    # "writer":Lcom/valups/io/ByteWriter;
    :cond_1
    :goto_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    iput-object v4, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 405
    const/4 v4, 0x0

    iput v4, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    .line 406
    return-object v2

    .line 384
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :cond_2
    sget v4, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 386
    const/16 v4, 0x25b

    iput v4, v2, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 387
    iput v6, v2, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    goto :goto_0

    .line 393
    :cond_3
    const/4 v4, 0x4

    iput v4, v2, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    goto :goto_1

    .line 401
    .restart local v1    # "out":Ljava/io/ByteArrayOutputStream;
    :catch_0
    move-exception v0

    .line 402
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2
.end method

.method public static createStopStreamingPacket()Lcom/valups/protocol/udp/CommandPacket;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 411
    invoke-static {}, Lcom/valups/protocol/udp/CommandPacket;->createRequestPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v0

    .line 412
    .local v0, "packet":Lcom/valups/protocol/udp/CommandPacket;
    sget v1, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 413
    const/16 v1, 0x6f

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 416
    :cond_0
    :goto_0
    iput v3, v0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 417
    iput v3, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 418
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 420
    return-object v0

    .line 414
    :cond_1
    sget v1, Lcom/valups/protocol/udp/CommandPacket;->standard:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    .line 415
    const/16 v1, 0x25c

    iput v1, v0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    goto :goto_0
.end method


# virtual methods
.method public isHeartBeatPacket()Z
    .locals 2

    .prologue
    .line 249
    iget v0, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v1, 0x5f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isMediaType1Packet()Z
    .locals 2

    .prologue
    .line 259
    iget v0, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v1, 0xaf

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isMediaType2Packet()Z
    .locals 2

    .prologue
    .line 264
    iget v0, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v1, 0xbf

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isResponsePacket()Z
    .locals 2

    .prologue
    .line 254
    iget v0, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v1, 0x3f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isSummonPacket()Z
    .locals 2

    .prologue
    .line 244
    iget v0, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v1, 0x4f

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v1, 0x14

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public parseFromByteArray([BII)V
    .locals 6
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .prologue
    .line 105
    new-instance v1, Lcom/valups/io/ByteReader;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, p1, p2, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v1, v3}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 108
    .local v1, "reader":Lcom/valups/io/ByteReader;
    :try_start_0
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->read()I

    move-result v3

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    .line 109
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->read()I

    move-result v2

    .line 110
    .local v2, "version":I
    and-int/lit16 v3, v2, 0xf0

    shr-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->majorVersion:I

    .line 111
    and-int/lit8 v3, v2, 0xf

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->minorVersion:I

    .line 113
    iget v3, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    sparse-switch v3, :sswitch_data_0

    .line 170
    iput-object p1, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 171
    add-int/lit8 v3, p2, 0x2

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    .line 172
    iput p3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 176
    :cond_0
    :goto_0
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->read()I

    move-result v3

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->checksum:I

    .line 180
    .end local v2    # "version":I
    :goto_1
    return-void

    .line 116
    .restart local v2    # "version":I
    :sswitch_0
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 117
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->ipAddress:I

    .line 118
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->heartBeatPort:I

    .line 119
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->commandPort:I

    .line 120
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->avStreamPort:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 177
    .end local v2    # "version":I
    :catch_0
    move-exception v0

    .line 178
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 124
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v2    # "version":I
    :sswitch_1
    :try_start_1
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 125
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->heartBeatSequence:I

    goto :goto_0

    .line 129
    :sswitch_2
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 130
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    .line 131
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 132
    iget v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    if-lez v3, :cond_0

    .line 134
    iput-object p1, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 135
    add-int/lit8 v3, p2, 0x8

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    goto :goto_0

    .line 140
    :sswitch_3
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    .line 141
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    .line 142
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 143
    iget v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    if-lez v3, :cond_0

    .line 145
    iput-object p1, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 146
    add-int/lit8 v3, p2, 0x8

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    goto :goto_0

    .line 151
    :sswitch_4
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->sequence:I

    .line 152
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 153
    iput-object p1, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 154
    add-int/lit8 v3, p2, 0x6

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    goto/16 :goto_0

    .line 158
    :sswitch_5
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->sequence:I

    .line 159
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 160
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readSignedInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->inbandPower:I

    .line 161
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->snr:I

    .line 162
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->ber:I

    .line 163
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->batteryStatus:I

    .line 164
    invoke-virtual {v1}, Lcom/valups/io/ByteReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->batteryMode:I

    .line 165
    iput-object p1, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    .line 166
    add-int/lit8 v3, p2, 0x10

    iput v3, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    .line 113
    nop

    :sswitch_data_0
    .sparse-switch
        0x1f -> :sswitch_2
        0x3f -> :sswitch_3
        0x4f -> :sswitch_0
        0x5f -> :sswitch_1
        0xaf -> :sswitch_4
        0xbf -> :sswitch_5
    .end sparse-switch
.end method

.method public toByteArray()[B
    .locals 9

    .prologue
    .line 184
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 185
    .local v2, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v5, Lcom/valups/io/ByteWriter;

    invoke-direct {v5, v2}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 187
    .local v5, "writer":Lcom/valups/io/ByteWriter;
    :try_start_0
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    invoke-virtual {v5, v6}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 188
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->majorVersion:I

    and-int/lit8 v6, v6, 0xf

    shl-int/lit8 v6, v6, 0x4

    iget v7, p0, Lcom/valups/protocol/udp/CommandPacket;->minorVersion:I

    and-int/lit8 v7, v7, 0xf

    or-int/2addr v6, v7

    invoke-virtual {v5, v6}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 189
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    sparse-switch v6, :sswitch_data_0

    .line 224
    :cond_0
    :goto_0
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->checksum:I

    invoke-virtual {v5, v6}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 229
    :goto_1
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    .line 232
    .local v3, "result":[B
    const/4 v4, 0x0

    .line 233
    .local v4, "sum":B
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    array-length v6, v3

    add-int/lit8 v6, v6, -0x1

    if-lt v1, v6, :cond_1

    .line 238
    array-length v6, v3

    add-int/lit8 v6, v6, -0x1

    rsub-int v7, v4, 0x100

    int-to-byte v7, v7

    aput-byte v7, v3, v6

    .line 239
    return-object v3

    .line 192
    .end local v1    # "i":I
    .end local v3    # "result":[B
    .end local v4    # "sum":B
    :sswitch_0
    :try_start_1
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 193
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->ipAddress:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt32(J)V

    .line 194
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->heartBeatPort:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 195
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->commandPort:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 196
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->avStreamPort:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 226
    :catch_0
    move-exception v0

    .line 227
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 200
    .end local v0    # "e":Ljava/io/IOException;
    :sswitch_1
    :try_start_2
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 201
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->heartBeatSequence:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    goto :goto_0

    .line 205
    :sswitch_2
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 206
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->parameter:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 207
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 208
    iget-object v6, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    if-eqz v6, :cond_0

    .line 209
    iget-object v6, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    iget v7, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    iget v8, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    invoke-virtual {v5, v6, v7, v8}, Lcom/valups/io/ByteWriter;->write([BII)V

    goto :goto_0

    .line 213
    :sswitch_3
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 214
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->resultCode:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 215
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 216
    iget-object v6, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    if-eqz v6, :cond_0

    .line 217
    iget-object v6, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    iget v7, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    iget v8, p0, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    invoke-virtual {v5, v6, v7, v8}, Lcom/valups/io/ByteWriter;->write([BII)V

    goto/16 :goto_0

    .line 221
    :sswitch_4
    iget v6, p0, Lcom/valups/protocol/udp/CommandPacket;->sequence:I

    int-to-long v6, v6

    invoke-virtual {v5, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto/16 :goto_0

    .line 235
    .restart local v1    # "i":I
    .restart local v3    # "result":[B
    .restart local v4    # "sum":B
    :cond_1
    aget-byte v6, v3, v1

    add-int/2addr v6, v4

    int-to-byte v4, v6

    .line 233
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    .line 189
    nop

    :sswitch_data_0
    .sparse-switch
        0x1f -> :sswitch_2
        0x3f -> :sswitch_3
        0x4f -> :sswitch_0
        0x5f -> :sswitch_1
        0xef -> :sswitch_4
    .end sparse-switch
.end method
