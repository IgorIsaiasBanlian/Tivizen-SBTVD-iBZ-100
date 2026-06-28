.class Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AndroidUsbSianoReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    .line 1933
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    .prologue
    .line 1938
    const/4 v12, 0x0

    .line 1940
    .local v12, "tmpCount":I
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "mainLoop started threadid="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Thread;->getId()J

    move-result-wide v16

    move-wide/from16 v0, v16

    invoke-virtual {v14, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1941
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->loopRun:Z

    if-nez v13, :cond_1

    .line 2224
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->finalizeIO()V

    .line 2225
    const-string v13, "AndroidUsbSianoReceiver"

    const-string v14, "mainLoop exited"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2227
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/4 v14, 0x1

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->loopTerminated:Z

    .line 2228
    return-void

    .line 1944
    :cond_1
    :try_start_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v13, :cond_2

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbConnected:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v13, :cond_2

    .line 1947
    :try_start_1
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->connectReceiver()Z

    move-result v13

    if-eqz v13, :cond_4

    .line 1948
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->initializeIO()V

    .line 1949
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/4 v14, 0x1

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbConnected:Z

    .line 1951
    const-string v13, "AndroidUsbSianoReceiver"

    const-string v14, "adding get version packet to queue"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1952
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-static {}, Lcom/valups/protocol/siano/CommandPacket;->createGetVersionPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->addCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    .line 1964
    :cond_2
    :goto_1
    :try_start_2
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->usbConnected:Z

    if-eqz v13, :cond_30

    .line 1966
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->readCommandPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    .line 1967
    .local v8, "recvPacket":Lcom/valups/protocol/siano/CommandPacket;
    :goto_2
    if-nez v8, :cond_5

    .line 2183
    const/4 v3, 0x0

    .line 2184
    .local v3, "cmdPacket":Lcom/valups/protocol/siano/CommandPacket;
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->interfaceLock:Z

    if-nez v13, :cond_3

    .line 2186
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->getCommandPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v3

    .line 2187
    if-eqz v3, :cond_3

    .line 2189
    invoke-virtual {v3}, Lcom/valups/protocol/siano/CommandPacket;->toByteArray()[B
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v2

    .line 2191
    .local v2, "bytePacket":[B
    :try_start_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v2}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->writeOutput([B)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2

    .line 2204
    .end local v2    # "bytePacket":[B
    :cond_3
    :goto_3
    if-nez v3, :cond_0

    if-nez v8, :cond_0

    .line 2206
    const-wide/16 v14, 0xa

    :try_start_4
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 2207
    add-int/lit8 v12, v12, 0x1

    .line 2208
    const/16 v13, 0x64

    if-ne v12, v13, :cond_0

    .line 2210
    const-string v13, "AndroidUsbSianoReceiver"

    const-string v14, "1sec no data timer"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2

    .line 2211
    const/4 v12, 0x0

    .line 2214
    goto/16 :goto_0

    .line 1955
    .end local v3    # "cmdPacket":Lcom/valups/protocol/siano/CommandPacket;
    .end local v8    # "recvPacket":Lcom/valups/protocol/siano/CommandPacket;
    :cond_4
    const-wide/16 v14, 0x1f4

    :try_start_5
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_1

    .line 1957
    :catch_0
    move-exception v4

    .line 1959
    .local v4, "e":Ljava/lang/Exception;
    :try_start_6
    const-string v13, "AndroidUsbSianoReceiver"

    const-string v14, "usbReciever is null, this means no device connected"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1960
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    .line 1961
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/16 v14, 0x3e8

    const/4 v15, 0x1

    const/16 v16, 0x2

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_1

    .line 2218
    .end local v4    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v4

    .line 2219
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 1970
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v8    # "recvPacket":Lcom/valups/protocol/siano/CommandPacket;
    :cond_5
    :try_start_7
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isDabChannel()Z

    move-result v13

    if-eqz v13, :cond_8

    .line 1972
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveDabChannel(Lcom/valups/protocol/siano/CommandPacket;)Z

    .line 2170
    :cond_6
    :goto_4
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isDataDownloadResponse()Z

    move-result v13

    if-nez v13, :cond_7

    .line 2171
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isDabChannel()Z

    move-result v13

    if-nez v13, :cond_7

    .line 2172
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isHOPerSliceInd()Z

    move-result v13

    if-nez v13, :cond_7

    .line 2174
    const-wide/16 v14, 0xa

    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V

    .line 2177
    :cond_7
    const/4 v12, 0x0

    .line 2179
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->releaseCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)V

    .line 2180
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->readCommandPacket()Lcom/valups/protocol/siano/CommandPacket;

    move-result-object v8

    goto/16 :goto_2

    .line 1974
    :cond_8
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isInitDeviceResponse()Z

    move-result v13

    if-eqz v13, :cond_9

    .line 1976
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveInitDevice(Lcom/valups/protocol/siano/CommandPacket;)Z
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_4

    .line 2220
    .end local v8    # "recvPacket":Lcom/valups/protocol/siano/CommandPacket;
    :catch_2
    move-exception v4

    .line 2221
    .local v4, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0

    .line 1978
    .end local v4    # "e":Ljava/lang/InterruptedException;
    .restart local v8    # "recvPacket":Lcom/valups/protocol/siano/CommandPacket;
    :cond_9
    :try_start_8
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isDataDownloadResponse()Z

    move-result v13

    if-eqz v13, :cond_a

    .line 1980
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveDataDownload(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_4

    .line 1982
    :cond_a
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isDataValidityResponse()Z

    move-result v13

    if-eqz v13, :cond_b

    .line 1984
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveDataValidity(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_4

    .line 1986
    :cond_b
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isSWDownloadTriggerResponse()Z

    move-result v13

    if-eqz v13, :cond_c

    .line 1988
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveSWDownloadTrigger(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_4

    .line 1990
    :cond_c
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isRFTuneResponse()Z

    move-result v13

    if-eqz v13, :cond_d

    .line 1992
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveRFTune(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto :goto_4

    .line 1994
    :cond_d
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isAddPidResponse()Z

    move-result v13

    if-eqz v13, :cond_e

    .line 1996
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveAddPid(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 1998
    :cond_e
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isRemovePidResponse()Z

    move-result v13

    if-eqz v13, :cond_f

    .line 2000
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveRemovePid(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2002
    :cond_f
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isHOPerSliceInd()Z

    move-result v13

    if-nez v13, :cond_6

    .line 2006
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isHOInbandPower()Z

    move-result v13

    if-eqz v13, :cond_10

    .line 2008
    new-instance v6, Ljava/io/ByteArrayInputStream;

    iget-object v13, v8, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v14, v8, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    invoke-direct {v6, v13, v14, v15}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 2009
    .local v6, "in":Ljava/io/ByteArrayInputStream;
    new-instance v7, Lcom/valups/io/ByteReader;

    invoke-direct {v7, v6}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V

    .line 2010
    .local v7, "reader":Lcom/valups/io/ByteReader;
    invoke-virtual {v7}, Lcom/valups/io/ByteReader;->readInt32LE()J

    .line 2011
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v7}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v14

    long-to-int v14, v14

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->inbandPower:I

    goto/16 :goto_4

    .line 2013
    .end local v6    # "in":Ljava/io/ByteArrayInputStream;
    .end local v7    # "reader":Lcom/valups/io/ByteReader;
    :cond_10
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isGetStatisticResponse()Z

    move-result v13

    if-eqz v13, :cond_11

    .line 2015
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveGetStatistic(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2017
    :cond_11
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isSignalDetected()Z

    move-result v13

    if-eqz v13, :cond_12

    .line 2019
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveSignalDetected(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2021
    :cond_12
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isNoSignalResponse()Z

    move-result v13

    if-eqz v13, :cond_13

    .line 2023
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveNoSignal(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2025
    :cond_13
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isGetVersionResponse()Z

    move-result v13

    if-eqz v13, :cond_14

    .line 2027
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveGetVersion(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2029
    :cond_14
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isGpioConfigResponse()Z

    move-result v13

    if-eqz v13, :cond_15

    .line 2031
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveGpioConfig(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2033
    :cond_15
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isGpioGetLevelPacket()Z

    move-result v13

    if-eqz v13, :cond_16

    .line 2035
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveGpioGetLevel(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2037
    :cond_16
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isGpioSetLevelPacket()Z

    move-result v13

    if-eqz v13, :cond_17

    .line 2039
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveGpioSetLevel(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2041
    :cond_17
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isInterfaceLock()Z

    move-result v13

    if-eqz v13, :cond_18

    .line 2043
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/4 v14, 0x1

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->interfaceLock:Z

    goto/16 :goto_4

    .line 2045
    :cond_18
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isInterfaceUnlock()Z

    move-result v13

    if-eqz v13, :cond_19

    .line 2047
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->interfaceLock:Z

    goto/16 :goto_4

    .line 2049
    :cond_19
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isStartEnsembleResponse()Z

    move-result v13

    if-eqz v13, :cond_1a

    .line 2051
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveStartEnsemble(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2053
    :cond_1a
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isAddIpFilterResponse()Z

    move-result v13

    if-eqz v13, :cond_1b

    .line 2055
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveAddIpFilter(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2057
    :cond_1b
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isRemoveIpFilterResponse()Z

    move-result v13

    if-eqz v13, :cond_1c

    .line 2059
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveRemoveIpFilter(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2061
    :cond_1c
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isRemoveAllIpFilterResponse()Z

    move-result v13

    if-eqz v13, :cond_1d

    .line 2063
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveRemoveAllIpFilter(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2065
    :cond_1d
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isGetIpFilterListResponse()Z

    move-result v13

    if-eqz v13, :cond_1e

    .line 2067
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiverGetIpFilterListResponse(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2069
    :cond_1e
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isFastInformationChannelResponse()Z

    move-result v13

    if-eqz v13, :cond_1f

    .line 2071
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveFastInformationChannel(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2073
    :cond_1f
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isDataMessage()Z

    move-result v13

    if-eqz v13, :cond_20

    .line 2075
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveDataMessage(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2077
    :cond_20
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isSetAllIpResponse()Z

    move-result v13

    if-eqz v13, :cond_21

    .line 2079
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveSetAllIpResponse(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2081
    :cond_21
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isSetOutputModeResponse()Z

    move-result v13

    if-eqz v13, :cond_22

    .line 2083
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "OutputMode Response "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2085
    :cond_22
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isCmmbStartServiceResponse()Z

    move-result v13

    if-eqz v13, :cond_23

    .line 2087
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveCmmbStartServiceResponse(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2089
    :cond_23
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isCmmbStopServiceResponse()Z

    move-result v13

    if-eqz v13, :cond_24

    .line 2091
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveCmmbStopServiceResponse(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2093
    :cond_24
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isCmmbSetAutoOutputTs0Response()Z

    move-result v13

    if-eqz v13, :cond_25

    .line 2095
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "CMMB SetAutoOutputTs0Response "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2097
    :cond_25
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isCmmbStartControlInfoResponse()Z

    move-result v13

    if-eqz v13, :cond_26

    .line 2099
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "CMMB StartControlInfoResponse "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2101
    :cond_26
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isSmartCardInitRespone()Z

    move-result v13

    if-eqz v13, :cond_27

    .line 2103
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveSmartCardInitResponse(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2105
    :cond_27
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isCmmbSmdSnResponse()Z

    move-result v13

    if-eqz v13, :cond_28

    .line 2107
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-virtual {v13, v8}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->onReceiveCmmbSmdSnResponse(Lcom/valups/protocol/siano/CommandPacket;)Z

    goto/16 :goto_4

    .line 2109
    :cond_28
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isSmartCardReadIndicator()Z

    move-result v13

    if-eqz v13, :cond_2a

    .line 2111
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "SmartCardRead packetLength="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 2113
    const-string v11, "SMD READ: "

    .line 2114
    .local v11, "s":Ljava/lang/String;
    new-instance v7, Lcom/valups/io/ByteReader;

    new-instance v13, Ljava/io/ByteArrayInputStream;

    iget-object v14, v8, Lcom/valups/protocol/siano/CommandPacket;->payload:[B

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->payloadOffset:I

    iget v0, v8, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    move/from16 v16, v0

    invoke-direct/range {v13 .. v16}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    invoke-direct {v7, v13}, Lcom/valups/io/ByteReader;-><init>(Ljava/io/InputStream;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_2

    .line 2116
    .restart local v7    # "reader":Lcom/valups/io/ByteReader;
    :try_start_9
    invoke-virtual {v7}, Lcom/valups/io/ByteReader;->readInt32LE()J

    move-result-wide v14

    long-to-int v10, v14

    .line 2117
    .local v10, "retCode":I
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v14, " ("

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ") "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2118
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_5
    iget v13, v8, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_2

    add-int/lit8 v13, v13, -0x4

    if-lt v5, v13, :cond_29

    .line 2124
    .end local v5    # "i":I
    .end local v10    # "retCode":I
    :goto_6
    :try_start_a
    const-string v13, "AndroidUsbSianoReceiver"

    invoke-static {v13, v11}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_2

    goto/16 :goto_4

    .line 2119
    .restart local v5    # "i":I
    .restart local v10    # "retCode":I
    :cond_29
    :try_start_b
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/valups/io/ByteReader;->read()I

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_2

    move-result-object v11

    .line 2118
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 2120
    .end local v5    # "i":I
    .end local v10    # "retCode":I
    :catch_3
    move-exception v4

    .line 2121
    .local v4, "e":Ljava/io/IOException;
    :try_start_c
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 2126
    .end local v4    # "e":Ljava/io/IOException;
    .end local v7    # "reader":Lcom/valups/io/ByteReader;
    .end local v11    # "s":Ljava/lang/String;
    :cond_2a
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isHostNotificationIndicator()Z

    move-result v13

    if-eqz v13, :cond_2b

    .line 2128
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Host Notification code "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2130
    :cond_2b
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->isCmmbCAServiceIndicator()Z

    move-result v13

    if-eqz v13, :cond_2e

    .line 2132
    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v9

    .line 2133
    .local v9, "ret":I
    const/16 v13, 0xc8

    if-eq v9, v13, :cond_2c

    .line 2134
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "CMMB CMMB CA Service IND "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ", serviceId="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const/4 v15, 0x1

    invoke-virtual {v8, v15}, Lcom/valups/protocol/siano/CommandPacket;->getLE32Data(I)I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 2136
    :cond_2c
    const/4 v13, 0x1

    if-ne v9, v13, :cond_2d

    .line 2139
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/16 v14, 0x3f3

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    goto/16 :goto_4

    .line 2141
    :cond_2d
    const/4 v13, 0x7

    if-ne v9, v13, :cond_6

    .line 2144
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/16 v14, 0x3f2

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    goto/16 :goto_4

    .line 2164
    .end local v9    # "ret":I
    :cond_2e
    iget v13, v8, Lcom/valups/protocol/siano/CommandPacket;->payloadLength:I

    const/4 v14, 0x4

    if-lt v13, v14, :cond_2f

    .line 2165
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Received unknown packet type="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ", length="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ", ret="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v8}, Lcom/valups/protocol/siano/CommandPacket;->getReturnCode()I

    move-result v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2167
    :cond_2f
    const-string v13, "AndroidUsbSianoReceiver"

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Received unknown packet type="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, ", length="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v15, v8, Lcom/valups/protocol/siano/CommandPacket;->packetLength:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 2192
    .restart local v2    # "bytePacket":[B
    .restart local v3    # "cmdPacket":Lcom/valups/protocol/siano/CommandPacket;
    :catch_4
    move-exception v4

    .line 2193
    .restart local v4    # "e":Ljava/io/IOException;
    iget v13, v3, Lcom/valups/protocol/siano/CommandPacket;->packetType:I

    const/16 v14, 0x29c

    if-ne v13, v14, :cond_3

    .line 2195
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsConnected:Z

    .line 2196
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->status:Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbSianoReceiver$TStatus;->bIsTryToConnect:Z

    .line 2197
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$2;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    const/16 v14, 0x3e8

    const/4 v15, 0x1

    const/16 v16, 0x4

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbSianoReceiver;->pushEvent(III)I

    goto/16 :goto_3

    .line 2215
    .end local v2    # "bytePacket":[B
    .end local v3    # "cmdPacket":Lcom/valups/protocol/siano/CommandPacket;
    .end local v4    # "e":Ljava/io/IOException;
    .end local v8    # "recvPacket":Lcom/valups/protocol/siano/CommandPacket;
    :cond_30
    const-wide/16 v14, 0xa

    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_c} :catch_2

    goto/16 :goto_0
.end method
