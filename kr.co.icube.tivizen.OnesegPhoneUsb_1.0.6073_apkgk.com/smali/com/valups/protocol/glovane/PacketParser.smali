.class public Lcom/valups/protocol/glovane/PacketParser;
.super Ljava/lang/Object;
.source "PacketParser.java"


# static fields
.field private static TAG:Ljava/lang/String;


# instance fields
.field public commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

.field public dataSequence:[I

.field public reportCallback:Lcom/valups/protocol/glovane/ReportCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 12
    const-string v0, "PacketParser"

    sput-object v0, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    .line 10
    return-void

    .line 47
    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method private parseDabGetChannelInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 561
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 562
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;-><init>()V

    .line 564
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->channelIndex:I

    .line 565
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->requestType:I

    .line 566
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->ensembleIndex:I

    .line 567
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceId:I

    .line 568
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->subChannelId:I

    .line 569
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->ps:I

    .line 570
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    .line 571
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->caFlag:I

    .line 572
    iget v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    if-eqz v3, :cond_0

    iget v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    const/4 v4, 0x1

    if-eq v3, v4, :cond_0

    iget v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2

    .line 574
    :cond_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->programType:I

    .line 575
    iget v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->programType:I

    shr-int/lit8 v3, v3, 0x6

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->programTypeType:I

    .line 576
    iget v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->programType:I

    and-int/lit8 v3, v3, 0x3f

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->programType:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 589
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v4

    invoke-interface {v3, v1, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetChannelInfo(Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;Z)V

    .line 590
    return-void

    .line 578
    :cond_2
    :try_start_1
    iget v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->serviceType:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    .line 580
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->applicationType:I

    .line 581
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->scid:I

    .line 582
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->dgFlag:I

    .line 583
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->dscType:I

    .line 584
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;->packetAddress:I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 586
    :catch_0
    move-exception v0

    .line 587
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseDabGetChannelLabelPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 14
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 532
    new-instance v10, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 534
    .local v10, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v1

    .line 535
    .local v1, "channelIndex":I
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    .line 536
    .local v2, "requestType":I
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    .line 537
    .local v3, "labelType":I
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v8

    .line 539
    .local v8, "charSet":I
    const/4 v5, 0x0

    .line 540
    .local v5, "flag":I
    if-nez v3, :cond_0

    .line 543
    const/16 v0, 0x8

    new-array v7, v0, [B

    .line 544
    .local v7, "buffer":[B
    const/4 v0, 0x0

    const/16 v6, 0x8

    invoke-virtual {v10, v7, v0, v6}, Lcom/valups/io/ByteArrayReader;->read([BII)I

    .line 553
    :goto_0
    invoke-static {v8, v7}, Lcom/valups/util/StringConvert;->DabByteToString(I[B)Ljava/lang/String;

    move-result-object v4

    .line 554
    .local v4, "label":Ljava/lang/String;
    iget-object v0, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v6

    invoke-interface/range {v0 .. v6}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetChannelLabel(IIILjava/lang/String;IZ)V

    .line 558
    .end local v1    # "channelIndex":I
    .end local v2    # "requestType":I
    .end local v3    # "labelType":I
    .end local v4    # "label":Ljava/lang/String;
    .end local v5    # "flag":I
    .end local v7    # "buffer":[B
    .end local v8    # "charSet":I
    :goto_1
    return-void

    .line 549
    .restart local v1    # "channelIndex":I
    .restart local v2    # "requestType":I
    .restart local v3    # "labelType":I
    .restart local v5    # "flag":I
    .restart local v8    # "charSet":I
    :cond_0
    const/16 v0, 0x10

    new-array v7, v0, [B

    .line 550
    .restart local v7    # "buffer":[B
    const/4 v0, 0x0

    const/16 v6, 0x10

    invoke-virtual {v10, v7, v0, v6}, Lcom/valups/io/ByteArrayReader;->read([BII)I

    .line 551
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->readInt16()J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v12

    long-to-int v5, v12

    goto :goto_0

    .line 555
    .end local v1    # "channelIndex":I
    .end local v2    # "requestType":I
    .end local v3    # "labelType":I
    .end local v5    # "flag":I
    .end local v7    # "buffer":[B
    .end local v8    # "charSet":I
    :catch_0
    move-exception v9

    .line 556
    .local v9, "e":Ljava/io/IOException;
    invoke-virtual {v9}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method private parseDabGetConfigPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 4
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 655
    new-instance v0, Lcom/valups/protocol/glovane/DABConfig;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/DABConfig;-><init>()V

    .line 656
    .local v0, "config":Lcom/valups/protocol/glovane/DABConfig;
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v1

    .line 657
    .local v1, "data":[B
    const/4 v2, 0x0

    array-length v3, v1

    invoke-virtual {v0, v1, v2, v3}, Lcom/valups/protocol/glovane/DABConfig;->parseFrom([BII)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 658
    iget-object v2, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface {v2, v0}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetConfig(Lcom/valups/protocol/glovane/DABConfig;)V

    .line 659
    :cond_0
    return-void
.end method

.method private parseDabGetEnsembleInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 514
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;-><init>()V

    .line 515
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 517
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleIndex:I

    .line 518
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->requestType:I

    .line 519
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->numberOfChannels:I

    .line 520
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->firstChannelIndex:I

    .line 521
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->ensembleId:I

    .line 522
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->frequency:I

    .line 523
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->idOfFrequency:I

    .line 524
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;->frequencyIndex:I

    .line 525
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v4

    invoke-interface {v3, v1, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetEnsembleInfo(Lcom/valups/protocol/glovane/CommandCallback$DabEnsembleInfo;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 529
    :goto_0
    return-void

    .line 526
    :catch_0
    move-exception v0

    .line 527
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseDabGetEnsembleLabelPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 14
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 486
    new-instance v10, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v0

    invoke-direct {v10, v0}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 488
    .local v10, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v1

    .line 489
    .local v1, "ensembleIndex":I
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    .line 490
    .local v2, "requestType":I
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    .line 491
    .local v3, "labelType":I
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v8

    .line 494
    .local v8, "charSet":I
    const/4 v5, 0x0

    .line 495
    .local v5, "flag":I
    if-nez v3, :cond_0

    .line 497
    const/16 v0, 0x8

    new-array v7, v0, [B

    .line 498
    .local v7, "buffer":[B
    const/4 v0, 0x0

    const/16 v6, 0x8

    invoke-virtual {v10, v7, v0, v6}, Lcom/valups/io/ByteArrayReader;->read([BII)I

    .line 506
    :goto_0
    invoke-static {v8, v7}, Lcom/valups/util/StringConvert;->DabByteToString(I[B)Ljava/lang/String;

    move-result-object v4

    .line 507
    .local v4, "label":Ljava/lang/String;
    iget-object v0, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v6

    invoke-interface/range {v0 .. v6}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetEnsembleLabel(IIILjava/lang/String;IZ)V

    .line 511
    .end local v1    # "ensembleIndex":I
    .end local v2    # "requestType":I
    .end local v3    # "labelType":I
    .end local v4    # "label":Ljava/lang/String;
    .end local v5    # "flag":I
    .end local v7    # "buffer":[B
    .end local v8    # "charSet":I
    :goto_1
    return-void

    .line 502
    .restart local v1    # "ensembleIndex":I
    .restart local v2    # "requestType":I
    .restart local v3    # "labelType":I
    .restart local v5    # "flag":I
    .restart local v8    # "charSet":I
    :cond_0
    const/16 v0, 0x10

    new-array v7, v0, [B

    .line 503
    .restart local v7    # "buffer":[B
    const/4 v0, 0x0

    const/16 v6, 0x10

    invoke-virtual {v10, v7, v0, v6}, Lcom/valups/io/ByteArrayReader;->read([BII)I

    .line 504
    invoke-virtual {v10}, Lcom/valups/io/ByteArrayReader;->readInt16()J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-wide v12

    long-to-int v5, v12

    goto :goto_0

    .line 508
    .end local v1    # "ensembleIndex":I
    .end local v2    # "requestType":I
    .end local v3    # "labelType":I
    .end local v5    # "flag":I
    .end local v7    # "buffer":[B
    .end local v8    # "charSet":I
    :catch_0
    move-exception v9

    .line 509
    .local v9, "e":Ljava/io/IOException;
    invoke-virtual {v9}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1
.end method

.method private parseDabGetFrequencyInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 470
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;-><init>()V

    .line 471
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 473
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->frequencyIndex:I

    .line 474
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->requestType:I

    .line 475
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->frequencyTable:I

    .line 476
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->numberOfFrequencies:I

    .line 477
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->frequency:I

    .line 478
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;->idOfFrequency:I

    .line 479
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v4

    invoke-interface {v3, v1, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetFrequencyInfo(Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;Z)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 483
    :goto_0
    return-void

    .line 480
    :catch_0
    move-exception v0

    .line 481
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseDabGetSoftMuteCfgPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 5
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 643
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v0

    .line 644
    .local v0, "data":[B
    array-length v1, v0

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    .line 645
    iget-object v1, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v2, 0x0

    aget-byte v2, v0, v2

    const/4 v3, 0x1

    aget-byte v3, v0, v3

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    invoke-interface {v1, v2, v3, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetSoftMuteCfg(III)V

    .line 646
    :cond_0
    return-void
.end method

.method private parseDabGetSvcFollowingCfgPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 7
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 649
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v6

    .line 650
    .local v6, "data":[B
    array-length v0, v6

    const/4 v1, 0x5

    if-lt v0, v1, :cond_0

    .line 651
    iget-object v0, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v1, 0x0

    aget-byte v1, v6, v1

    const/4 v2, 0x1

    aget-byte v2, v6, v2

    const/4 v3, 0x2

    aget-byte v3, v6, v3

    const/4 v4, 0x3

    aget-byte v4, v6, v4

    const/4 v5, 0x4

    aget-byte v5, v6, v5

    invoke-interface/range {v0 .. v5}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetSvcFollowingCfg(IIIII)V

    .line 652
    :cond_0
    return-void
.end method

.method private parseDabPlayInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 8
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 612
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 613
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;-><init>()V

    .line 615
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->numberOfChannels:I

    .line 616
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->currentChannel:I

    .line 617
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    if-ne v5, v3, :cond_1

    move v5, v3

    :goto_0
    iput-boolean v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->isLocked:Z

    .line 618
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    if-ne v5, v3, :cond_2

    move v5, v3

    :goto_1
    iput-boolean v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->audioReady:Z

    .line 619
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->softMuteVolume:I

    .line 620
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->serviceType:I

    .line 621
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->ps:I

    .line 622
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->staticPTYcode:I

    .line 623
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->dynamicPTYcode:I

    .line 624
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->currentAudioMode:I

    .line 625
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v6

    long-to-int v5, v6

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->audioBitrate:I

    .line 626
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->drcStatus:I

    .line 627
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->protectionLevel:I

    .line 628
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    iput v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->caFlag:I

    .line 629
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    if-ne v5, v3, :cond_3

    move v5, v3

    :goto_2
    iput-boolean v5, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->enableDab2DabServiceFollowing:Z

    .line 630
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v5

    if-ne v5, v3, :cond_4

    :goto_3
    iput-boolean v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->enableDab2FmServiceFollowing:Z

    .line 631
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;->announcementInfo:I

    .line 632
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v3

    const/16 v4, 0x60

    if-ne v3, v4, :cond_5

    .line 633
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface {v3, v1}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;)V

    .line 640
    :cond_0
    :goto_4
    return-void

    :cond_1
    move v5, v4

    .line 617
    goto :goto_0

    :cond_2
    move v5, v4

    .line 618
    goto :goto_1

    :cond_3
    move v5, v4

    .line 629
    goto :goto_2

    :cond_4
    move v3, v4

    .line 630
    goto :goto_3

    .line 634
    :cond_5
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v3

    const/16 v4, 0xc0

    if-ne v3, v4, :cond_0

    .line 635
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v3, v1}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    .line 636
    :catch_0
    move-exception v0

    .line 637
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4
.end method

.method private parseDabSignalStatusPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 593
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;-><init>()V

    .line 594
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 596
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    div-int/lit8 v3, v3, 0xa

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->rssi:I

    .line 597
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    div-int/lit8 v3, v3, 0xa

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->snr:I

    .line 598
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    const v4, 0xf4240

    div-int/2addr v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->fic_cer:I

    .line 599
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    const v4, 0xf4240

    div-int/2addr v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->msc_ber:I

    .line 600
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    const v4, 0xf4240

    div-int/2addr v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->ber:I

    .line 601
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;->errorCount:I

    .line 602
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v3

    const/16 v4, 0x61

    if-ne v3, v4, :cond_1

    .line 603
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface {v3, v1}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabGetSignalStatus(Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;)V

    .line 609
    :cond_0
    :goto_0
    return-void

    .line 604
    :cond_1
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v3

    const/16 v4, 0xc1

    if-ne v3, v4, :cond_0

    .line 605
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v3, v1}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabSignalStatus(Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 606
    :catch_0
    move-exception v0

    .line 607
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseGetSysInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 662
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 664
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v3

    .line 665
    .local v3, "resultCode":I
    if-nez v3, :cond_0

    .line 666
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;-><init>()V

    .line 667
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;
    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->playMode:I

    .line 668
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->audioVolume:I

    .line 669
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->eqMode:I

    .line 670
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->muteStatus:I

    .line 671
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->numberOfChannels:I

    .line 672
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->currentChannel:I

    .line 673
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->numberOfEnsembles:I

    .line 674
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->numberOfFavoriteChannels:I

    .line 675
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->frequencyTable:I

    .line 676
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->sortTypeChannelList:I

    .line 677
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->currentFmSeekMode:I

    .line 678
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->numberOfFmChannel:I

    .line 679
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->currentFmPresetChannelIndex:I

    .line 680
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v4, v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->currentFmFrequency:I

    .line 681
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->numberOfFmFavoriteChannel:I

    .line 682
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v1, Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;->chipInformation:I

    .line 683
    iget-object v4, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface {v4, v1}, Lcom/valups/protocol/glovane/CommandCallback;->ackGetSysInfo(Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 688
    .end local v1    # "info":Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;
    .end local v3    # "resultCode":I
    :cond_0
    :goto_0
    return-void

    .line 685
    :catch_0
    move-exception v0

    .line 686
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseGetVersionPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 10
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 716
    new-instance v7, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 718
    .local v7, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v7}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v1

    .line 719
    .local v1, "majorVersion":I
    invoke-virtual {v7}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    .line 720
    .local v2, "minorVersion":I
    invoke-virtual {v7}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    .line 721
    .local v3, "minorReleaseVersion":I
    invoke-virtual {v7}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    .line 722
    .local v4, "testVersionNumber":I
    const/16 v0, 0x8

    new-array v8, v0, [B

    .line 723
    .local v8, "strBuffer":[B
    const/4 v0, 0x0

    const/16 v9, 0x8

    invoke-virtual {v7, v8, v0, v9}, Lcom/valups/io/ByteArrayReader;->read([BII)I

    .line 724
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v8}, Ljava/lang/String;-><init>([B)V

    .line 725
    .local v5, "releaseData":Ljava/lang/String;
    iget-object v0, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    if-eqz v0, :cond_0

    .line 726
    iget-object v0, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface/range {v0 .. v5}, Lcom/valups/protocol/glovane/CommandCallback;->ackGetVersion(IIIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 730
    .end local v1    # "majorVersion":I
    .end local v2    # "minorVersion":I
    .end local v3    # "minorReleaseVersion":I
    .end local v4    # "testVersionNumber":I
    .end local v5    # "releaseData":Ljava/lang/String;
    .end local v8    # "strBuffer":[B
    :cond_0
    :goto_0
    return-void

    .line 727
    :catch_0
    move-exception v6

    .line 728
    .local v6, "e":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseReportAdcInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 459
    new-instance v3, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 461
    .local v3, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v0

    .line 462
    .local v0, "adcChannel":I
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v1, v4

    .line 463
    .local v1, "adcData":I
    iget-object v4, p0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v4, v0, v1}, Lcom/valups/protocol/glovane/ReportCallback;->reportAdcInfo(II)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 467
    .end local v0    # "adcChannel":I
    .end local v1    # "adcData":I
    :goto_0
    return-void

    .line 464
    :catch_0
    move-exception v2

    .line 465
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseReportDabScanInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 6
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 440
    new-instance v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;-><init>()V

    .line 441
    .local v1, "info":Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;
    new-instance v2, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 443
    .local v2, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->status:I

    .line 444
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->numberOfFrequency:I

    .line 445
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->frequencyIndex:I

    .line 446
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->frequency:I

    .line 447
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v3, v4

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->idOfFrequency:I

    .line 448
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->numberOfComponents:I

    .line 449
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->numberOfAudioService:I

    .line 450
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->numberOfDataService:I

    .line 451
    invoke-virtual {v2}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v3

    iput v3, v1, Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;->scanProgress:I

    .line 452
    iget-object v3, p0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v3, v1}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabScanInfo(Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 456
    :goto_0
    return-void

    .line 453
    :catch_0
    move-exception v0

    .line 454
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method private parseTimeInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 7
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    const/16 v6, 0x9

    .line 691
    new-instance v3, Lcom/valups/io/ByteArrayReader;

    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/valups/io/ByteArrayReader;-><init>([B)V

    .line 693
    .local v3, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v0

    .line 694
    .local v0, "code":I
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v4

    if-ne v4, v6, :cond_1

    .line 696
    if-eqz v0, :cond_1

    .line 713
    .end local v0    # "code":I
    :cond_0
    :goto_0
    return-void

    .line 699
    .restart local v0    # "code":I
    :cond_1
    new-instance v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;

    invoke-direct {v2}, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;-><init>()V

    .line 700
    .local v2, "info":Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v4, v4

    iput v4, v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;->year:I

    .line 701
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;->month:I

    .line 702
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;->day:I

    .line 703
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;->hours:I

    .line 704
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;->minutes:I

    .line 705
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v4

    iput v4, v2, Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;->seconds:I

    .line 706
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v4

    if-ne v4, v6, :cond_2

    .line 707
    iget-object v4, p0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface {v4, v2}, Lcom/valups/protocol/glovane/CommandCallback;->ackGetTimeInfo(Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 710
    .end local v0    # "code":I
    .end local v2    # "info":Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;
    :catch_0
    move-exception v1

    .line 711
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    .line 708
    .end local v1    # "e":Ljava/io/IOException;
    .restart local v0    # "code":I
    .restart local v2    # "info":Lcom/valups/protocol/glovane/CommandCallback$TimeInfo;
    :cond_2
    :try_start_1
    invoke-virtual {p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v4

    const/16 v5, 0xf1

    if-ne v4, v5, :cond_0

    .line 709
    iget-object v4, p0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v4, v0, v2}, Lcom/valups/protocol/glovane/ReportCallback;->reportTimeInfo(ILcom/valups/protocol/glovane/CommandCallback$TimeInfo;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method private unsignedByte(I)I
    .locals 0
    .param p1, "val"    # I

    .prologue
    .line 19
    if-gez p1, :cond_0

    .line 20
    add-int/lit16 p1, p1, 0x100

    .line 21
    .end local p1    # "val":I
    :cond_0
    return p1
.end method


# virtual methods
.method public parsePacket(Lcom/valups/protocol/glovane/CommandPacket;)V
    .locals 27
    .param p1, "packet"    # Lcom/valups/protocol/glovane/CommandPacket;

    .prologue
    .line 51
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    if-nez v2, :cond_1

    .line 53
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    const-string v4, "CommandCallback is not specified"

    invoke-static {v2, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    :cond_0
    :goto_0
    return-void

    .line 57
    :cond_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    if-nez v2, :cond_2

    .line 59
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    const-string v4, "ReportCallback is not specified"

    invoke-static {v2, v4}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 63
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getCommandId()I

    move-result v11

    .line 64
    .local v11, "cmdId":I
    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getData()[B

    move-result-object v14

    .line 66
    .local v14, "data":[B
    if-nez v14, :cond_3

    .line 68
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    const-string v4, "packet data is null, nothing to parse"

    invoke-static {v2, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 72
    :cond_3
    const/16 v2, 0xd0

    if-eq v11, v2, :cond_4

    const/16 v2, 0xd1

    if-eq v11, v2, :cond_4

    .line 73
    const/16 v2, 0xd2

    if-eq v11, v2, :cond_4

    const/16 v2, 0xd3

    if-ne v11, v2, :cond_d

    .line 75
    :cond_4
    const/4 v3, 0x0

    .line 76
    .local v3, "streamId":I
    const/16 v2, 0xd0

    if-ne v11, v2, :cond_8

    .line 77
    const/4 v3, 0x0

    .line 86
    :cond_5
    :goto_1
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    aget v2, v2, v3

    const/4 v4, -0x1

    if-eq v2, v4, :cond_b

    .line 88
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    aget v2, v2, v3

    add-int/lit8 v2, v2, -0x1

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getSegmentNumber()I

    move-result v4

    if-eq v2, v4, :cond_7

    .line 89
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    aget v2, v2, v3

    if-nez v2, :cond_6

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getSegmentNumber()I

    move-result v2

    const/16 v4, 0x3f

    if-eq v2, v4, :cond_7

    .line 95
    :cond_6
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Segment Number mismatch prev="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    aget v5, v5, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", cur="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getSegmentNumber()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Packet number="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getPacketNumber()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Segment number="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getSegmentNumber()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " first="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " last="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    :cond_7
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 114
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    const/4 v4, -0x1

    aput v4, v2, v3

    .line 118
    :goto_3
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getInternalDataBuffer()[B

    move-result-object v4

    .line 119
    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getDataOffset()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getDataLength()I

    move-result v6

    .line 120
    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v7

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v8

    .line 118
    invoke-interface/range {v2 .. v8}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabDataReady(I[BIIZZ)V

    goto/16 :goto_0

    .line 78
    :cond_8
    const/16 v2, 0xd1

    if-ne v11, v2, :cond_9

    .line 79
    const/4 v3, 0x1

    goto/16 :goto_1

    .line 80
    :cond_9
    const/16 v2, 0xd2

    if-ne v11, v2, :cond_a

    .line 81
    const/4 v3, 0x2

    goto/16 :goto_1

    .line 82
    :cond_a
    const/16 v2, 0xd3

    if-ne v11, v2, :cond_5

    .line 83
    const/4 v3, 0x3

    goto/16 :goto_1

    .line 101
    :cond_b
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getInternalDataBuffer()[B

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getDataOffset()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getDataLength()I

    move-result v5

    move-object/from16 v0, v22

    invoke-direct {v0, v2, v4, v5}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 103
    .local v22, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v15, v4

    .line 104
    .local v15, "data_size":I
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v0, v4

    move/from16 v17, v0

    .line 105
    .local v17, "ensembleId":I
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v0, v4

    move/from16 v18, v0

    .line 106
    .local v18, "frame_size":I
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v26

    .line 107
    .local v26, "subChannelId":I
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] First Segment "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getSegmentNumber()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " data="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 108
    const-string v5, " ensembleId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v0, v17

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " frame_size="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v0, v18

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " subChannelId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v0, v26

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 107
    invoke-static {v2, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_2

    .line 109
    .end local v15    # "data_size":I
    .end local v17    # "ensembleId":I
    .end local v18    # "frame_size":I
    .end local v26    # "subChannelId":I
    :catch_0
    move-exception v16

    .line 110
    .local v16, "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2

    .line 116
    .end local v16    # "e":Ljava/io/IOException;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_c
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->dataSequence:[I

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->getSegmentNumber()I

    move-result v4

    aput v4, v2, v3

    goto/16 :goto_3

    .line 122
    .end local v3    # "streamId":I
    :cond_d
    const/4 v2, 0x1

    if-ne v11, v2, :cond_e

    .line 124
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseGetVersionPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 126
    :cond_e
    const/4 v2, 0x2

    if-ne v11, v2, :cond_f

    .line 128
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackSetPlayMode(I)V

    goto/16 :goto_0

    .line 130
    :cond_f
    const/4 v2, 0x3

    if-ne v11, v2, :cond_10

    .line 132
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackGetPlayMode(I)V

    goto/16 :goto_0

    .line 134
    :cond_10
    const/16 v2, 0x9

    if-eq v11, v2, :cond_11

    .line 135
    const/16 v2, 0xf1

    if-ne v11, v2, :cond_12

    .line 137
    :cond_11
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseTimeInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 139
    :cond_12
    const/16 v2, 0x10

    if-ne v11, v2, :cond_13

    .line 141
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackClearDb(I)V

    goto/16 :goto_0

    .line 143
    :cond_13
    const/16 v2, 0x11

    if-ne v11, v2, :cond_14

    .line 145
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackSaveDb(I)V

    goto/16 :goto_0

    .line 147
    :cond_14
    const/16 v2, 0x13

    if-ne v11, v2, :cond_15

    .line 149
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseGetSysInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 151
    :cond_15
    const/16 v2, 0x14

    if-ne v11, v2, :cond_16

    .line 153
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackUpdateFw(I)V

    goto/16 :goto_0

    .line 155
    :cond_16
    const/16 v2, 0x15

    if-ne v11, v2, :cond_17

    .line 157
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackSetAdc(I)V

    goto/16 :goto_0

    .line 159
    :cond_17
    const/16 v2, 0x40

    if-ne v11, v2, :cond_18

    .line 161
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabSetConfig(I)V

    goto/16 :goto_0

    .line 163
    :cond_18
    const/16 v2, 0x41

    if-ne v11, v2, :cond_19

    .line 165
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetConfigPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 167
    :cond_19
    const/16 v2, 0x42

    if-ne v11, v2, :cond_1a

    .line 169
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabSetSvcFollowingCfg(I)V

    goto/16 :goto_0

    .line 171
    :cond_1a
    const/16 v2, 0x43

    if-ne v11, v2, :cond_1b

    .line 173
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetSvcFollowingCfgPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 175
    :cond_1b
    const/16 v2, 0x44

    if-ne v11, v2, :cond_1c

    .line 177
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabSetSoftMuteCfg(I)V

    goto/16 :goto_0

    .line 179
    :cond_1c
    const/16 v2, 0x45

    if-ne v11, v2, :cond_1d

    .line 181
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetSoftMuteCfgPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 183
    :cond_1d
    const/16 v2, 0x50

    if-ne v11, v2, :cond_1e

    .line 185
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabSelect(I)V

    goto/16 :goto_0

    .line 187
    :cond_1e
    const/16 v2, 0x51

    if-ne v11, v2, :cond_1f

    .line 189
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabScan(I)V

    goto/16 :goto_0

    .line 191
    :cond_1f
    const/16 v2, 0x52

    if-ne v11, v2, :cond_20

    .line 193
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabTune(I)V

    goto/16 :goto_0

    .line 195
    :cond_20
    const/16 v2, 0x53

    if-ne v11, v2, :cond_21

    .line 197
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabStop(I)V

    goto/16 :goto_0

    .line 199
    :cond_21
    const/16 v2, 0x60

    if-eq v11, v2, :cond_22

    .line 200
    const/16 v2, 0xc0

    if-ne v11, v2, :cond_23

    .line 202
    :cond_22
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabPlayInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 204
    :cond_23
    const/16 v2, 0x61

    if-eq v11, v2, :cond_24

    .line 205
    const/16 v2, 0xc1

    if-ne v11, v2, :cond_25

    .line 207
    :cond_24
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabSignalStatusPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 209
    :cond_25
    const/16 v2, 0x62

    if-ne v11, v2, :cond_26

    .line 211
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetChannelInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 213
    :cond_26
    const/16 v2, 0x63

    if-ne v11, v2, :cond_27

    .line 215
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetChannelLabelPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 217
    :cond_27
    const/16 v2, 0x64

    if-ne v11, v2, :cond_28

    .line 219
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetEnsembleInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 221
    :cond_28
    const/16 v2, 0x65

    if-ne v11, v2, :cond_29

    .line 223
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetEnsembleLabelPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 225
    :cond_29
    const/16 v2, 0x69

    if-ne v11, v2, :cond_2a

    .line 227
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseDabGetFrequencyInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 229
    :cond_2a
    const/16 v2, 0x71

    if-ne v11, v2, :cond_2b

    .line 231
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackDabSetBgScan(I)V

    goto/16 :goto_0

    .line 233
    :cond_2b
    const/16 v2, 0x80

    if-ne v11, v2, :cond_2c

    .line 235
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmSetConfig(I)V

    goto/16 :goto_0

    .line 237
    :cond_2c
    const/16 v2, 0x81

    if-ne v11, v2, :cond_2d

    .line 239
    new-instance v12, Lcom/valups/protocol/glovane/FMConfig;

    invoke-direct {v12}, Lcom/valups/protocol/glovane/FMConfig;-><init>()V

    .line 240
    .local v12, "config":Lcom/valups/protocol/glovane/FMConfig;
    const/4 v2, 0x0

    array-length v4, v14

    invoke-virtual {v12, v14, v2, v4}, Lcom/valups/protocol/glovane/FMConfig;->parseFrom([BII)Z

    .line 241
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-interface {v2, v12}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetConfig(Lcom/valups/protocol/glovane/FMConfig;)V

    goto/16 :goto_0

    .line 243
    .end local v12    # "config":Lcom/valups/protocol/glovane/FMConfig;
    :cond_2d
    const/16 v2, 0x82

    if-ne v11, v2, :cond_2e

    .line 245
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmSetMode(I)V

    goto/16 :goto_0

    .line 247
    :cond_2e
    const/16 v2, 0x83

    if-ne v11, v2, :cond_2f

    .line 249
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetMode(I)V

    goto/16 :goto_0

    .line 251
    :cond_2f
    const/16 v2, 0x90

    if-ne v11, v2, :cond_32

    .line 253
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 255
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_1
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v23

    .line 256
    .local v23, "resultCode":I
    if-nez v23, :cond_31

    .line 258
    array-length v2, v14

    const/4 v4, 0x5

    if-lt v2, v4, :cond_30

    .line 260
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v0, v4

    move/from16 v19, v0

    .line 261
    .local v19, "frequency":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    move/from16 v0, v23

    move/from16 v1, v19

    invoke-interface {v2, v0, v1}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmSelect(II)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    .line 268
    .end local v19    # "frequency":I
    .end local v23    # "resultCode":I
    :catch_1
    move-exception v16

    .line 269
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 264
    .end local v16    # "e":Ljava/io/IOException;
    .restart local v23    # "resultCode":I
    :cond_30
    :try_start_2
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    move/from16 v0, v23

    invoke-interface {v2, v0, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmSelect(II)V

    goto/16 :goto_0

    .line 267
    :cond_31
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    move/from16 v0, v23

    invoke-interface {v2, v0, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmSelect(II)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto/16 :goto_0

    .line 272
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    .end local v23    # "resultCode":I
    :cond_32
    const/16 v2, 0x91

    if-ne v11, v2, :cond_33

    .line 274
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmScan(I)V

    goto/16 :goto_0

    .line 276
    :cond_33
    const/16 v2, 0x92

    if-ne v11, v2, :cond_34

    .line 278
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmSeek(I)V

    goto/16 :goto_0

    .line 280
    :cond_34
    const/16 v2, 0x93

    if-ne v11, v2, :cond_35

    .line 282
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    invoke-interface {v2, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmStop(I)V

    goto/16 :goto_0

    .line 284
    :cond_35
    const/16 v2, 0xa0

    if-ne v11, v2, :cond_36

    .line 286
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 288
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_3
    new-instance v21, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;

    invoke-direct/range {v21 .. v21}, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;-><init>()V

    .line 289
    .local v21, "info":Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->status:I

    .line 290
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->audioMode:I

    .line 291
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v2, v4

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->frequency:I

    .line 292
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->fmMode:I

    .line 293
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->currentPresetIndex:I

    .line 294
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->numberOfPresetChannels:I

    .line 295
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    move-object/from16 v0, v21

    invoke-interface {v2, v0}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    goto/16 :goto_0

    .line 296
    .end local v21    # "info":Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;
    :catch_2
    move-exception v16

    .line 297
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 300
    .end local v16    # "e":Ljava/io/IOException;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_36
    const/16 v2, 0xa2

    if-ne v11, v2, :cond_39

    .line 302
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 304
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_4
    new-instance v21, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;

    invoke-direct/range {v21 .. v21}, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;-><init>()V

    .line 305
    .local v21, "info":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v20

    .line 306
    .local v20, "indexOrStatus":I
    sget-object v2, Lcom/valups/protocol/glovane/PacketParser;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "FM_PresetInfo = "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v0, v20

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const/16 v2, 0xff

    move/from16 v0, v20

    if-ne v0, v2, :cond_37

    .line 310
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-interface {v2, v4, v5}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetPresetChInfo(Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;Z)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto/16 :goto_0

    .line 323
    .end local v20    # "indexOrStatus":I
    .end local v21    # "info":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    :catch_3
    move-exception v16

    .line 324
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 312
    .end local v16    # "e":Ljava/io/IOException;
    .restart local v20    # "indexOrStatus":I
    .restart local v21    # "info":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    :cond_37
    const/16 v2, 0xfe

    move/from16 v0, v20

    if-ne v0, v2, :cond_38

    .line 314
    :try_start_5
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-interface {v2, v4, v5}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetPresetChInfo(Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;Z)V

    goto/16 :goto_0

    .line 318
    :cond_38
    move/from16 v0, v20

    move-object/from16 v1, v21

    iput v0, v1, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->channelIndex:I

    .line 319
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v2, v4

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;->frequency:I

    .line 321
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v4

    move-object/from16 v0, v21

    invoke-interface {v2, v0, v4}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetPresetChInfo(Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;Z)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto/16 :goto_0

    .line 327
    .end local v20    # "indexOrStatus":I
    .end local v21    # "info":Lcom/valups/protocol/glovane/CommandCallback$FmChannelInfo;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_39
    const/16 v2, 0xa1

    if-ne v11, v2, :cond_3a

    .line 329
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 331
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_6
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v0, v4

    move/from16 v24, v0

    .line 332
    .local v24, "rssi":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->commandCallback:Lcom/valups/protocol/glovane/CommandCallback;

    move/from16 v0, v24

    invoke-interface {v2, v0}, Lcom/valups/protocol/glovane/CommandCallback;->ackFmGetSignalStatus(I)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto/16 :goto_0

    .line 333
    .end local v24    # "rssi":I
    :catch_4
    move-exception v16

    .line 334
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 337
    .end local v16    # "e":Ljava/io/IOException;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_3a
    const/16 v2, 0xf0

    if-ne v11, v2, :cond_3b

    .line 339
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v2}, Lcom/valups/protocol/glovane/ReportCallback;->reportBootDone()V

    goto/16 :goto_0

    .line 341
    :cond_3b
    const/16 v2, 0xf2

    if-ne v11, v2, :cond_3c

    .line 343
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseReportAdcInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 345
    :cond_3c
    const/16 v2, 0xc2

    if-ne v11, v2, :cond_3d

    .line 347
    invoke-direct/range {p0 .. p1}, Lcom/valups/protocol/glovane/PacketParser;->parseReportDabScanInfoPacket(Lcom/valups/protocol/glovane/CommandPacket;)V

    goto/16 :goto_0

    .line 349
    :cond_3d
    const/16 v2, 0xc4

    if-ne v11, v2, :cond_3e

    .line 351
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v5

    invoke-interface {v2, v14, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabDlsReady([BZZ)V

    goto/16 :goto_0

    .line 353
    :cond_3e
    const/16 v2, 0xc5

    if-ne v11, v2, :cond_3f

    .line 355
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v5

    invoke-interface {v2, v14, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabDlplusReady([BZZ)V

    goto/16 :goto_0

    .line 357
    :cond_3f
    const/16 v2, 0xc6

    if-ne v11, v2, :cond_40

    .line 359
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v5

    invoke-interface {v2, v14, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabSlsReady([BZZ)V

    goto/16 :goto_0

    .line 361
    :cond_40
    const/16 v2, 0xc7

    if-ne v11, v2, :cond_41

    .line 363
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v5

    invoke-interface {v2, v14, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabIntellitextReady([BZZ)V

    goto/16 :goto_0

    .line 365
    :cond_41
    const/16 v2, 0xc8

    if-ne v11, v2, :cond_42

    .line 367
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    const/4 v5, 0x1

    aget-byte v5, v14, v5

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v5

    invoke-interface {v2, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabChListChanged(II)V

    goto/16 :goto_0

    .line 369
    :cond_42
    const/16 v2, 0xc9

    if-ne v11, v2, :cond_43

    .line 371
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 373
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_7
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v25

    .line 374
    .local v25, "startEnd":I
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v13

    .line 375
    .local v13, "currentChannelIndex":I
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v9

    .line 376
    .local v9, "announcementChannelIndex":I
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v10, v4

    .line 377
    .local v10, "announcementType":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    move/from16 v0, v25

    invoke-interface {v2, v0, v13, v9, v10}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabAnnouncement(IIII)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    goto/16 :goto_0

    .line 378
    .end local v9    # "announcementChannelIndex":I
    .end local v10    # "announcementType":I
    .end local v13    # "currentChannelIndex":I
    .end local v25    # "startEnd":I
    :catch_5
    move-exception v16

    .line 379
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 382
    .end local v16    # "e":Ljava/io/IOException;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_43
    const/16 v2, 0xca

    if-ne v11, v2, :cond_44

    .line 384
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    const/4 v4, 0x0

    aget-byte v4, v14, v4

    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v4

    const/4 v5, 0x1

    aget-byte v5, v14, v5

    move-object/from16 v0, p0

    invoke-direct {v0, v5}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v5

    invoke-interface {v2, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabSvcFollowing(II)V

    goto/16 :goto_0

    .line 386
    :cond_44
    const/16 v2, 0xcb

    if-ne v11, v2, :cond_45

    .line 388
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-interface {v2, v14}, Lcom/valups/protocol/glovane/ReportCallback;->reportDabSvcFollowingFmInfo([B)V

    goto/16 :goto_0

    .line 393
    :cond_45
    const/16 v2, 0xe0

    if-ne v11, v2, :cond_46

    .line 395
    new-instance v21, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;

    invoke-direct/range {v21 .. v21}, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;-><init>()V

    .line 396
    .local v21, "info":Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 398
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_8
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->status:I

    .line 399
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->audioMode:I

    .line 400
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->frequency:I

    .line 401
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->fmMode:I

    .line 402
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->currentPresetIndex:I

    .line 403
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;->numberOfPresetChannels:I

    .line 404
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    move-object/from16 v0, v21

    invoke-interface {v2, v0}, Lcom/valups/protocol/glovane/ReportCallback;->reportFmPlayInfo(Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto/16 :goto_0

    .line 405
    :catch_6
    move-exception v16

    .line 406
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 409
    .end local v16    # "e":Ljava/io/IOException;
    .end local v21    # "info":Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_46
    const/16 v2, 0xe1

    if-ne v11, v2, :cond_47

    .line 411
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 413
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_9
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v4

    long-to-int v0, v4

    move/from16 v24, v0

    .line 414
    .restart local v24    # "rssi":I
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    move/from16 v0, v24

    invoke-interface {v2, v0}, Lcom/valups/protocol/glovane/ReportCallback;->reportFmSignalStatus(I)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7

    goto/16 :goto_0

    .line 415
    .end local v24    # "rssi":I
    :catch_7
    move-exception v16

    .line 416
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 419
    .end local v16    # "e":Ljava/io/IOException;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_47
    const/16 v2, 0xe2

    if-ne v11, v2, :cond_48

    .line 421
    new-instance v21, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;

    invoke-direct/range {v21 .. v21}, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;-><init>()V

    .line 422
    .local v21, "info":Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;
    new-instance v22, Lcom/valups/io/ByteArrayReader;

    const/4 v2, 0x0

    array-length v4, v14

    move-object/from16 v0, v22

    invoke-direct {v0, v14, v2, v4}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 424
    .restart local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_a
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, p0

    invoke-direct {v0, v2}, Lcom/valups/protocol/glovane/PacketParser;->unsignedByte(I)I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->status:I

    .line 425
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v4

    long-to-int v2, v4

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->currentFrequency:I

    .line 426
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->numberOfScannedFrequency:I

    .line 427
    invoke-virtual/range {v22 .. v22}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    move-object/from16 v0, v21

    iput v2, v0, Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;->scanProgress:I

    .line 428
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    move-object/from16 v0, v21

    invoke-interface {v2, v0}, Lcom/valups/protocol/glovane/ReportCallback;->reportFmScanInfo(Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_8

    goto/16 :goto_0

    .line 429
    :catch_8
    move-exception v16

    .line 430
    .restart local v16    # "e":Ljava/io/IOException;
    invoke-virtual/range {v16 .. v16}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 433
    .end local v16    # "e":Ljava/io/IOException;
    .end local v21    # "info":Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;
    .end local v22    # "reader":Lcom/valups/io/ByteArrayReader;
    :cond_48
    const/16 v2, 0xe3

    if-ne v11, v2, :cond_0

    .line 435
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/valups/protocol/glovane/PacketParser;->reportCallback:Lcom/valups/protocol/glovane/ReportCallback;

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isFirstSegment()Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/valups/protocol/glovane/CommandPacket;->isLastSegment()Z

    move-result v5

    invoke-interface {v2, v14, v4, v5}, Lcom/valups/protocol/glovane/ReportCallback;->reportFmRdsReady([BZZ)V

    goto/16 :goto_0
.end method

.method public readFromByteArray([BII)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 1
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 40
    new-instance v0, Lcom/valups/protocol/glovane/CommandPacket;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/CommandPacket;-><init>()V

    .line 41
    .local v0, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0, p1, p2, p3}, Lcom/valups/protocol/glovane/CommandPacket;->fromByteArray([BII)Z

    .line 44
    :cond_0
    return-object v0
.end method

.method public readFromStream(Ljava/io/InputStream;)Lcom/valups/protocol/glovane/CommandPacket;
    .locals 4
    .param p1, "in"    # Ljava/io/InputStream;

    .prologue
    const/4 v2, 0x0

    .line 25
    new-instance v1, Lcom/valups/protocol/glovane/CommandPacket;

    invoke-direct {v1}, Lcom/valups/protocol/glovane/CommandPacket;-><init>()V

    .line 26
    .local v1, "packet":Lcom/valups/protocol/glovane/CommandPacket;
    if-eqz v1, :cond_0

    .line 29
    :try_start_0
    invoke-virtual {v1, p1}, Lcom/valups/protocol/glovane/CommandPacket;->readFromStream(Ljava/io/InputStream;)Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    if-eqz v3, :cond_0

    .line 36
    .end local v1    # "packet":Lcom/valups/protocol/glovane/CommandPacket;
    :goto_0
    return-object v1

    .line 31
    .restart local v1    # "packet":Lcom/valups/protocol/glovane/CommandPacket;
    :catch_0
    move-exception v0

    .line 32
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    move-object v1, v2

    .line 33
    goto :goto_0

    .end local v0    # "e":Ljava/io/IOException;
    :cond_0
    move-object v1, v2

    .line 36
    goto :goto_0
.end method
