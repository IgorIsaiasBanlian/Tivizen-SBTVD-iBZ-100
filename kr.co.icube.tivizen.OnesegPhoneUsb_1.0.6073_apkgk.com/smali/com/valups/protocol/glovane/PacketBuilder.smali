.class public Lcom/valups/protocol/glovane/PacketBuilder;
.super Ljava/lang/Object;
.source "PacketBuilder.java"


# static fields
.field public static final FM_SEEK_DOWNWARD:I = 0x0

.field public static final FM_SEEK_UPWARD:I = 0x1

.field public static final TUNE_DIRECTION_CURRENT:I = 0x0

.field public static final TUNE_DIRECTION_NEXT:I = 0x1

.field public static final TUNE_DIRECTION_PREVIOUS:I = 0xff


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createClearDbPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 55
    const/16 v0, 0x10

    const/16 v1, 0xff

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetActiveEnsembleInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 348
    const/16 v0, 0x64

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetAllChannelInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 275
    const/16 v0, 0x62

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetAllChannelLabelPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 301
    const/16 v0, 0x63

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetAllEnsembleInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 327
    const/16 v0, 0x64

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetAllEnsembleLabelPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 358
    const/16 v0, 0x65

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetAllFreqInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 384
    const/16 v0, 0x69

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetChannelEnsembleByEnsemblePacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "ensembleIndex"    # I

    .prologue
    .line 371
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 372
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 373
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 374
    const/16 v1, 0x65

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetChannelEnsembleByIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x2

    .line 363
    new-array v0, v2, [B

    .line 364
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 365
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 366
    const/16 v1, 0x65

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetChannelInfoByEnsemblePacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "ensembleIndex"    # I

    .prologue
    .line 288
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 289
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 290
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 291
    const/16 v1, 0x62

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetChannelInfoByIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x2

    .line 280
    new-array v0, v2, [B

    .line 281
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 282
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 283
    const/16 v1, 0x62

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetChannelLabelByEnsemblePacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "ensembleIndex"    # I

    .prologue
    .line 314
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 315
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 316
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 317
    const/16 v1, 0x63

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetChannelLabelByIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x2

    .line 306
    new-array v0, v2, [B

    .line 307
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 308
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 309
    const/16 v1, 0x63

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetConfigPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 97
    const/16 v0, 0x41

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetCurrentChannelInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 270
    const/16 v0, 0x62

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetCurrentChannelLabelPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 296
    const/16 v0, 0x63

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetCurrentEnsembleInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 322
    const/16 v0, 0x64

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetCurrentEnsembleLabelPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 353
    const/16 v0, 0x65

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetCurrentFreqInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 379
    const/16 v0, 0x69

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetEnsembleInfoByEnsemblePacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "ensembleIndex"    # I

    .prologue
    .line 340
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 341
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 342
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 343
    const/16 v1, 0x64

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetEnsembleInfoByIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x2

    .line 332
    new-array v0, v2, [B

    .line 333
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 334
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 335
    const/16 v1, 0x64

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetFreqInfoByChannelIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x2

    .line 389
    new-array v0, v2, [B

    .line 390
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 391
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 392
    const/16 v1, 0x69

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetFreqInfoByEnsembleIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "ensembleIndex"    # I

    .prologue
    .line 397
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 398
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 399
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 400
    const/16 v1, 0x69

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetFreqInfoByIndexPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "freqIndex"    # I

    .prologue
    .line 405
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 406
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x4

    aput-byte v2, v0, v1

    .line 407
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 408
    const/16 v1, 0x69

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabGetPlayInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 260
    const/16 v0, 0x60

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetSignalStatusPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 265
    const/16 v0, 0x61

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetSoftMuteCfgPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 127
    const/16 v0, 0x45

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabGetSvcFollowingCfgPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 113
    const/16 v0, 0x43

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabScanPacket(ZZ)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 4
    .param p0, "clearChannelList"    # Z
    .param p1, "autoStore"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 192
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 193
    .local v0, "buffer":[B
    if-eqz p0, :cond_1

    move v1, v2

    :goto_0
    int-to-byte v1, v1

    aput-byte v1, v0, v3

    .line 194
    if-eqz p1, :cond_0

    move v3, v2

    :cond_0
    int-to-byte v1, v3

    aput-byte v1, v0, v2

    .line 195
    const/16 v1, 0x51

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1

    :cond_1
    move v1, v3

    .line 193
    goto :goto_0
.end method

.method public static createDabSelectAnnouncementPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x2

    .line 151
    new-array v0, v2, [B

    .line 152
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 153
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 154
    const/16 v1, 0x50

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSelectDataChannelPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    .line 184
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 185
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x5

    aput-byte v2, v0, v1

    .line 186
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 187
    const/16 v1, 0x50

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSelectFavoritePacket(II)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I
    .param p1, "listIndex"    # I

    .prologue
    const/4 v2, 0x1

    .line 142
    const/4 v1, 0x3

    new-array v0, v1, [B

    .line 143
    .local v0, "buffer":[B
    const/4 v1, 0x0

    aput-byte v2, v0, v1

    .line 144
    int-to-byte v1, p0

    aput-byte v1, v0, v2

    .line 145
    const/4 v1, 0x2

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 146
    const/16 v1, 0x50

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSelectFrequencyPacket(IIII)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 6
    .param p0, "frequency"    # I
    .param p1, "ensembleId"    # I
    .param p2, "serviceId"    # I
    .param p3, "subChannelId"    # I

    .prologue
    .line 159
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 160
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 162
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    const/4 v3, 0x3

    :try_start_0
    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 163
    int-to-long v4, p0

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V

    .line 164
    int-to-long v4, p1

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 165
    int-to-long v4, p2

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V

    .line 166
    invoke-virtual {v2, p3}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    const/16 v3, 0x50

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    :goto_0
    return-object v3

    .line 167
    :catch_0
    move-exception v0

    .line 168
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 169
    invoke-static {}, Lcom/valups/protocol/glovane/CommandPacket;->createInvalidPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    goto :goto_0
.end method

.method public static createDabSelectPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    const/4 v2, 0x0

    .line 134
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 135
    .local v0, "buffer":[B
    aput-byte v2, v0, v2

    .line 136
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 137
    const/16 v1, 0x50

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSelectPrbsPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "channelIndex"    # I

    .prologue
    .line 176
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 177
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x4

    aput-byte v2, v0, v1

    .line 178
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 179
    const/16 v1, 0x50

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSetBgScanPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1
    .param p0, "periodSec"    # I

    .prologue
    .line 425
    const/16 v0, 0x71

    invoke-static {v0, p0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabSetConfigPacket(Lcom/valups/protocol/glovane/DABConfig;)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2
    .param p0, "config"    # Lcom/valups/protocol/glovane/DABConfig;

    .prologue
    .line 91
    invoke-virtual {p0}, Lcom/valups/protocol/glovane/DABConfig;->toByteString()[B

    move-result-object v0

    .line 92
    .local v0, "buffer":[B
    const/16 v1, 0x40

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSetDumpDataPacket(II)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 4
    .param p0, "op"    # I
    .param p1, "subChannelId"    # I

    .prologue
    const/16 v3, 0x70

    const/4 v1, 0x2

    .line 413
    if-ge p0, v1, :cond_0

    .line 414
    invoke-static {v3, p0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    .line 419
    :goto_0
    return-object v1

    .line 416
    :cond_0
    new-array v0, v1, [B

    .line 417
    .local v0, "buffer":[B
    const/4 v1, 0x0

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 418
    const/4 v1, 0x1

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 419
    invoke-static {v3, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    goto :goto_0
.end method

.method public static createDabSetSoftMuteCfgPacket(III)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "fadeIn"    # I
    .param p1, "fadeOut"    # I
    .param p2, "min"    # I

    .prologue
    .line 118
    const/4 v1, 0x3

    new-array v0, v1, [B

    .line 119
    .local v0, "buffer":[B
    const/4 v1, 0x0

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 120
    const/4 v1, 0x1

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 121
    const/4 v1, 0x2

    int-to-byte v2, p2

    aput-byte v2, v0, v1

    .line 122
    const/16 v1, 0x44

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabSetSvcFollowingCfgPacket(IIIII)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "signalLostTimeoutSec"    # I
    .param p1, "weakSignalTimeoutSec"    # I
    .param p2, "softMuteVolumeLevel"    # I
    .param p3, "berThresholdPercentage"    # I
    .param p4, "reportIntervalSec"    # I

    .prologue
    .line 102
    const/4 v1, 0x5

    new-array v0, v1, [B

    .line 103
    .local v0, "buffer":[B
    const/4 v1, 0x0

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 104
    const/4 v1, 0x1

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 105
    const/4 v1, 0x2

    int-to-byte v2, p2

    aput-byte v2, v0, v1

    .line 106
    const/4 v1, 0x3

    int-to-byte v2, p3

    aput-byte v2, v0, v1

    .line 107
    const/4 v1, 0x4

    int-to-byte v2, p4

    aput-byte v2, v0, v1

    .line 108
    const/16 v1, 0x42

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabStopAllServicePacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 255
    const/16 v0, 0x53

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabStopScanOrTunePacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 237
    const/16 v0, 0x53

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabStopServiceFollowingPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 242
    const/16 v0, 0x53

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createDabStopServicePacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "serviceIndex"    # I

    .prologue
    .line 247
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 248
    .local v0, "buffer":[B
    const/4 v1, 0x0

    const/4 v2, 0x3

    aput-byte v2, v0, v1

    .line 249
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 250
    const/16 v1, 0x53

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createDabTuneDirectionPacket(IZ)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 4
    .param p0, "tuneDirection"    # I
    .param p1, "clearChannelList"    # Z

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 212
    const/4 v1, 0x3

    new-array v0, v1, [B

    .line 213
    .local v0, "buffer":[B
    if-eqz p1, :cond_0

    move v1, v2

    :goto_0
    int-to-byte v1, v1

    aput-byte v1, v0, v3

    .line 214
    aput-byte v2, v0, v2

    .line 215
    const/4 v1, 0x2

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 216
    const/16 v1, 0x52

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1

    :cond_0
    move v1, v3

    .line 213
    goto :goto_0
.end method

.method public static createDabTuneFrequencyPacket(IZ)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 6
    .param p0, "frequency"    # I
    .param p1, "clearChannelList"    # Z

    .prologue
    .line 221
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 222
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 224
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    if-eqz p1, :cond_0

    const/4 v3, 0x1

    :goto_0
    :try_start_0
    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 225
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 226
    int-to-long v4, p0

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 232
    const/16 v3, 0x52

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    :goto_1
    return-object v3

    .line 224
    :cond_0
    const/4 v3, 0x0

    goto :goto_0

    .line 227
    :catch_0
    move-exception v0

    .line 228
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 229
    invoke-static {}, Lcom/valups/protocol/glovane/CommandPacket;->createInvalidPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    goto :goto_1
.end method

.method public static createDabTuneIndexPacket(IZ)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 4
    .param p0, "frequencyIndex"    # I
    .param p1, "clearChannelList"    # Z

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 200
    const/4 v1, 0x3

    new-array v0, v1, [B

    .line 201
    .local v0, "buffer":[B
    if-eqz p1, :cond_0

    move v1, v2

    :goto_0
    int-to-byte v1, v1

    aput-byte v1, v0, v3

    .line 202
    aput-byte v3, v0, v2

    .line 203
    const/4 v1, 0x2

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 204
    const/16 v1, 0x52

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1

    :cond_0
    move v1, v3

    .line 201
    goto :goto_0
.end method

.method public static createFmGetAllPresetChInfo()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2

    .prologue
    .line 507
    const/16 v0, 0xa2

    const/16 v1, 0xff

    invoke-static {v0, v1}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmGetConfig()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 439
    const/16 v0, 0x81

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmGetMode()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 449
    const/16 v0, 0x83

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmGetPlayInfo()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 493
    const/16 v0, 0xa0

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmGetPresetChInfo(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1
    .param p0, "presetChIndex"    # I

    .prologue
    .line 503
    const/16 v0, 0xa2

    invoke-static {v0, p0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmGetSignalStatus()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 498
    const/16 v0, 0xa1

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmScan()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 476
    const/16 v0, 0x91

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmSeek(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1
    .param p0, "direction"    # I

    .prologue
    .line 483
    const/16 v0, 0x92

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmSelectByFrequency(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 6
    .param p0, "frequency"    # I

    .prologue
    .line 462
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 463
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 465
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    const/4 v3, 0x3

    :try_start_0
    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 466
    int-to-long v4, p0

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 471
    const/16 v3, 0x90

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    :goto_0
    return-object v3

    .line 467
    :catch_0
    move-exception v0

    .line 468
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 469
    invoke-static {}, Lcom/valups/protocol/glovane/CommandPacket;->createInvalidPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    goto :goto_0
.end method

.method public static createFmSelectByPresetIndex(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "presetIndex"    # I

    .prologue
    const/4 v2, 0x0

    .line 454
    const/4 v1, 0x2

    new-array v0, v1, [B

    .line 455
    .local v0, "buffer":[B
    aput-byte v2, v0, v2

    .line 456
    const/4 v1, 0x1

    int-to-byte v2, p0

    aput-byte v2, v0, v1

    .line 457
    const/16 v1, 0x90

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    return-object v1
.end method

.method public static createFmSetConfig(Lcom/valups/protocol/glovane/FMConfig;)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2
    .param p0, "config"    # Lcom/valups/protocol/glovane/FMConfig;

    .prologue
    .line 431
    invoke-virtual {p0}, Lcom/valups/protocol/glovane/FMConfig;->toByteArray()[B

    move-result-object v0

    .line 432
    .local v0, "buffer":[B
    if-nez v0, :cond_0

    .line 433
    invoke-static {}, Lcom/valups/protocol/glovane/CommandPacket;->createInvalidPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    .line 434
    :goto_0
    return-object v1

    :cond_0
    const/16 v1, 0x80

    invoke-static {v1, v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v1

    goto :goto_0
.end method

.method public static createFmSetMode(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1
    .param p0, "fmMode"    # I

    .prologue
    .line 444
    const/16 v0, 0x82

    invoke-static {v0, p0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createFmStop()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 488
    const/16 v0, 0x93

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createGetPlayModePacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 45
    const/4 v0, 0x3

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createGetSysInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 65
    const/16 v0, 0x13

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createGetTimeInfoPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 50
    const/16 v0, 0x9

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createGetVersionPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 35
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method protected static createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 3
    .param p0, "commandId"    # I

    .prologue
    const/4 v2, 0x1

    .line 12
    new-instance v0, Lcom/valups/protocol/glovane/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/CommandPacket;-><init>()V

    .line 13
    .local v0, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v2, v2, v1}, Lcom/valups/protocol/glovane/CommandPacket;->create(III[B)Z

    .line 14
    return-object v0
.end method

.method protected static createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 5
    .param p0, "commandId"    # I
    .param p1, "value"    # I

    .prologue
    const/4 v4, 0x1

    .line 19
    new-instance v0, Lcom/valups/protocol/glovane/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/CommandPacket;-><init>()V

    .line 20
    .local v0, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    new-array v1, v4, [B

    .line 21
    .local v1, "singleBuffer":[B
    const/4 v2, 0x0

    and-int/lit16 v3, p1, 0xff

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    .line 22
    invoke-virtual {v0, p0, v4, v4, v1}, Lcom/valups/protocol/glovane/CommandPacket;->create(III[B)Z

    .line 23
    return-object v0
.end method

.method protected static createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 2
    .param p0, "commandId"    # I
    .param p1, "data"    # [B

    .prologue
    const/4 v1, 0x1

    .line 28
    new-instance v0, Lcom/valups/protocol/glovane/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/CommandPacket;-><init>()V

    .line 29
    .local v0, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    invoke-virtual {v0, p0, v1, v1, p1}, Lcom/valups/protocol/glovane/CommandPacket;->create(III[B)Z

    .line 30
    return-object v0
.end method

.method public static createSaveDbPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 60
    const/16 v0, 0x11

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createSetAdcPacket(IIII)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 6
    .param p0, "channelNumber"    # I
    .param p1, "interval"    # I
    .param p2, "diff"    # I
    .param p3, "threshold"    # I

    .prologue
    .line 75
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 76
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 78
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    :try_start_0
    invoke-virtual {v2, p0}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 79
    div-int/lit8 v3, p1, 0xa

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 80
    int-to-long v4, p2

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 81
    int-to-long v4, p3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt16(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    const/16 v3, 0x15

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static {v3, v4}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I[B)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    :goto_0
    return-object v3

    .line 82
    :catch_0
    move-exception v0

    .line 83
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 84
    invoke-static {}, Lcom/valups/protocol/glovane/CommandPacket;->createInvalidPacket()Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v3

    goto :goto_0
.end method

.method public static createSetPlayModePacket(I)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1
    .param p0, "playmode"    # I

    .prologue
    .line 40
    const/4 v0, 0x2

    invoke-static {v0, p0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(II)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method

.method public static createUpdateFwPacket()Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1

    .prologue
    .line 70
    const/16 v0, 0x14

    invoke-static {v0}, Lcom/valups/protocol/glovane/PacketBuilder;->createPacket(I)Lcom/valups/protocol/glovane/CommandPacket;

    move-result-object v0

    return-object v0
.end method
