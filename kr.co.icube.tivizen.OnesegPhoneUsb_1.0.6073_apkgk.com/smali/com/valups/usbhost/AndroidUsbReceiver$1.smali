.class Lcom/valups/usbhost/AndroidUsbReceiver$1;
.super Ljava/lang/Object;
.source "AndroidUsbReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AndroidUsbReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbReceiver;


# direct methods
.method constructor <init>(Lcom/valups/usbhost/AndroidUsbReceiver;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    .line 800
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    .prologue
    .line 805
    const/4 v10, 0x0

    .line 807
    .local v10, "tmpCount":I
    const-string v13, "AndroidUsbReceiver"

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

    .line 808
    :cond_0
    :goto_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->loopRun:Z

    if-nez v13, :cond_1

    .line 1002
    const-string v13, "AndroidUsbReceiver"

    const-string v14, "mainLoop exited"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 1003
    return-void

    .line 811
    :cond_1
    :try_start_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    if-eqz v13, :cond_2

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceConnected:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v13, :cond_2

    .line 814
    :try_start_1
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbReceiver;->connectDevice()Z

    move-result v13

    if-eqz v13, :cond_5

    .line 816
    const-string v13, "AndroidUsbReceiver"

    const-string v14, "device connected!"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 818
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    new-instance v14, Lcom/valups/io/UDPReader;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v15}, Lcom/valups/usbhost/AndroidUsbReceiver;->openInputDevice()Ljava/io/InputStream;

    move-result-object v15

    const/high16 v16, 0x10000

    invoke-direct/range {v14 .. v16}, Lcom/valups/io/UDPReader;-><init>(Ljava/io/InputStream;I)V

    iput-object v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->reader:Lcom/valups/io/UDPReader;

    .line 819
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    new-instance v14, Lcom/valups/io/UDPWriter;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v15}, Lcom/valups/usbhost/AndroidUsbReceiver;->openOutputDevice()Ljava/io/OutputStream;

    move-result-object v15

    const/high16 v16, 0x10000

    invoke-direct/range {v14 .. v16}, Lcom/valups/io/UDPWriter;-><init>(Ljava/io/OutputStream;I)V

    iput-object v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->writer:Lcom/valups/io/UDPWriter;

    .line 821
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/4 v14, 0x1

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceConnected:Z

    .line 823
    const-string v13, "AndroidUsbReceiver"

    const-string v14, "adding open session packet to queue"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 824
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/4 v14, 0x1

    invoke-static {v14}, Lcom/valups/protocol/udp/CommandPacket;->createOpenSessionPacket(I)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    .line 838
    :cond_2
    :goto_1
    :try_start_2
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->deviceConnected:Z

    if-eqz v13, :cond_0

    .line 840
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->reader:Lcom/valups/io/UDPReader;

    invoke-virtual {v13}, Lcom/valups/io/UDPReader;->read()Ljava/net/DatagramPacket;

    move-result-object v11

    .line 841
    .local v11, "udpPacket":Ljava/net/DatagramPacket;
    if-eqz v11, :cond_3

    .line 844
    new-instance v7, Lcom/valups/protocol/udp/CommandPacket;

    invoke-virtual {v11}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v13

    const/16 v14, 0x8

    invoke-virtual {v11}, Ljava/net/DatagramPacket;->getLength()I

    move-result v15

    invoke-direct {v7, v13, v14, v15}, Lcom/valups/protocol/udp/CommandPacket;-><init>([BII)V

    .line 845
    .local v7, "recvPacket":Lcom/valups/protocol/udp/CommandPacket;
    invoke-virtual {v7}, Lcom/valups/protocol/udp/CommandPacket;->isSummonPacket()Z

    move-result v13

    if-eqz v13, :cond_6

    .line 847
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-boolean v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->summonReceived:Z

    if-nez v13, :cond_3

    .line 849
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->heartBeatPort:I

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->heartBeatPort:I

    .line 850
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->avStreamPort:I

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->avPort:I

    .line 851
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->commandPort:I

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->commandPort:I

    .line 853
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-static {v7}, Lcom/valups/protocol/udp/CommandPacket;->createRespawnPacket(Lcom/valups/protocol/udp/CommandPacket;)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    .line 854
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/4 v14, 0x1

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->summonReceived:Z

    .line 857
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/4 v14, 0x1

    invoke-static {v14}, Lcom/valups/protocol/udp/CommandPacket;->createOpenSessionPacket(I)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z

    .line 953
    .end local v7    # "recvPacket":Lcom/valups/protocol/udp/CommandPacket;
    :cond_3
    :goto_2
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13}, Lcom/valups/usbhost/AndroidUsbReceiver;->getCommandPacket()Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v3

    .line 954
    .local v3, "cmdPacket":Lcom/valups/protocol/udp/CommandPacket;
    if-eqz v3, :cond_4

    .line 956
    invoke-virtual {v3}, Lcom/valups/protocol/udp/CommandPacket;->toByteArray()[B

    move-result-object v2

    .line 957
    .local v2, "bytePacket":[B
    new-instance v12, Ljava/net/DatagramPacket;

    array-length v13, v2

    invoke-direct {v12, v2, v13}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 958
    .local v12, "udpSendPacket":Ljava/net/DatagramPacket;
    iget v13, v3, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v14, 0x4f

    if-ne v13, v14, :cond_16

    .line 959
    const/16 v13, 0x244a

    invoke-virtual {v12, v13}, Ljava/net/DatagramPacket;->setPort(I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2

    .line 968
    :goto_3
    :try_start_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->writer:Lcom/valups/io/UDPWriter;

    invoke-virtual {v13, v12}, Lcom/valups/io/UDPWriter;->Write(Ljava/net/DatagramPacket;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2

    .line 983
    .end local v2    # "bytePacket":[B
    .end local v12    # "udpSendPacket":Ljava/net/DatagramPacket;
    :cond_4
    :goto_4
    if-nez v11, :cond_0

    if-nez v3, :cond_0

    .line 985
    const-wide/16 v14, 0xa

    :try_start_4
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_2

    .line 986
    add-int/lit8 v10, v10, 0x1

    .line 987
    const/16 v13, 0x64

    if-ne v10, v13, :cond_0

    .line 990
    const/4 v10, 0x0

    goto/16 :goto_0

    .line 827
    .end local v3    # "cmdPacket":Lcom/valups/protocol/udp/CommandPacket;
    .end local v11    # "udpPacket":Ljava/net/DatagramPacket;
    :cond_5
    const-wide/16 v14, 0x1f4

    :try_start_5
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_2

    goto/16 :goto_1

    .line 829
    :catch_0
    move-exception v4

    .line 831
    .local v4, "e":Ljava/lang/Exception;
    :try_start_6
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    .line 832
    const-string v13, "AndroidUsbReceiver"

    const-string v14, "usbReciever is null, this means no device connected"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 833
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-object v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->status:Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver$TStatus;->bIsTryToConnect:Z

    .line 834
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    const/16 v14, 0x3e8

    const/4 v15, 0x1

    const/16 v16, 0x2

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushEvent(III)I
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2

    goto/16 :goto_1

    .line 996
    .end local v4    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v4

    .line 997
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_0

    .line 860
    .end local v4    # "e":Ljava/io/IOException;
    .restart local v7    # "recvPacket":Lcom/valups/protocol/udp/CommandPacket;
    .restart local v11    # "udpPacket":Ljava/net/DatagramPacket;
    :cond_6
    :try_start_7
    invoke-virtual {v7}, Lcom/valups/protocol/udp/CommandPacket;->isHeartBeatPacket()Z

    move-result v13

    if-eqz v13, :cond_7

    .line 863
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->heartBeatSequence:I

    invoke-static {v14}, Lcom/valups/protocol/udp/CommandPacket;->createHeartBeatPacket(I)Lcom/valups/protocol/udp/CommandPacket;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_7} :catch_2

    goto :goto_2

    .line 998
    .end local v7    # "recvPacket":Lcom/valups/protocol/udp/CommandPacket;
    .end local v11    # "udpPacket":Ljava/net/DatagramPacket;
    :catch_2
    move-exception v4

    .line 999
    .local v4, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_0

    .line 865
    .end local v4    # "e":Ljava/lang/InterruptedException;
    .restart local v7    # "recvPacket":Lcom/valups/protocol/udp/CommandPacket;
    .restart local v11    # "udpPacket":Ljava/net/DatagramPacket;
    :cond_7
    :try_start_8
    invoke-virtual {v7}, Lcom/valups/protocol/udp/CommandPacket;->isResponsePacket()Z

    move-result v13

    if-eqz v13, :cond_12

    .line 868
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x1e

    if-ne v13, v14, :cond_8

    .line 870
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveOpenSession(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 872
    :cond_8
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x28

    if-ne v13, v14, :cond_9

    .line 874
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveGetDevInfo(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 876
    :cond_9
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0xc9

    if-ne v13, v14, :cond_a

    .line 878
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveDownloadMicrocode(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 880
    :cond_a
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x258

    if-eq v13, v14, :cond_b

    .line 881
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x64

    if-ne v13, v14, :cond_c

    .line 883
    :cond_b
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveChannelScan(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 885
    :cond_c
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x25b

    if-eq v13, v14, :cond_d

    .line 886
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x6e

    if-ne v13, v14, :cond_e

    .line 888
    :cond_d
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveSelectChannel(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 890
    :cond_e
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x25c

    if-eq v13, v14, :cond_f

    .line 891
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x6f

    if-ne v13, v14, :cond_10

    .line 893
    :cond_f
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveStopStreaming(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 895
    :cond_10
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0x262

    if-ne v13, v14, :cond_11

    .line 897
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveAddPid(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 899
    :cond_11
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->commandId:I

    const/16 v14, 0xc8

    if-ne v13, v14, :cond_3

    .line 901
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v7}, Lcom/valups/usbhost/AndroidUsbReceiver;->onReceiveFirmwareUpgrade(Lcom/valups/protocol/udp/CommandPacket;)Z

    goto/16 :goto_2

    .line 904
    :cond_12
    invoke-virtual {v7}, Lcom/valups/protocol/udp/CommandPacket;->isMediaType1Packet()Z

    move-result v13

    if-eqz v13, :cond_13

    .line 907
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    if-lez v13, :cond_3

    iget-object v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    if-eqz v13, :cond_3

    .line 909
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->nativeHandle:I

    if-eqz v13, :cond_3

    .line 911
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-object v14, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    iget v15, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    iget v0, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    move/from16 v16, v0

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushTSData([BII)I

    move-result v8

    .line 912
    .local v8, "ret":I
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    goto/16 :goto_2

    .line 921
    .end local v8    # "ret":I
    :cond_13
    invoke-virtual {v7}, Lcom/valups/protocol/udp/CommandPacket;->isMediaType2Packet()Z

    move-result v13

    if-eqz v13, :cond_15

    .line 924
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    if-lez v13, :cond_14

    iget-object v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    if-eqz v13, :cond_14

    .line 926
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->nativeHandle:I

    if-eqz v13, :cond_14

    .line 928
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget-object v14, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    iget v15, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    iget v0, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    move/from16 v16, v0

    invoke-virtual/range {v13 .. v16}, Lcom/valups/usbhost/AndroidUsbReceiver;->pushTSData([BII)I

    move-result v8

    .line 929
    .restart local v8    # "ret":I
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    .line 935
    .end local v8    # "ret":I
    :cond_14
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->inbandPower:I

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->signalInbandPower:I

    .line 936
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->snr:I

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->signalSNR:I

    .line 937
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v14, v7, Lcom/valups/protocol/udp/CommandPacket;->ber:I

    iput v14, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->signalBER:I

    goto/16 :goto_2

    .line 944
    :cond_15
    const-string v9, "DATA "

    .line 945
    .local v9, "s":Ljava/lang/String;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_5
    iget v13, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadSize:I

    if-ge v6, v13, :cond_3

    .line 947
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadBuffer:[B

    iget v15, v7, Lcom/valups/protocol/udp/CommandPacket;->payloadOffset:I

    add-int/2addr v15, v6

    aget-byte v14, v14, v15

    invoke-static {v14}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 945
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 960
    .end local v6    # "i":I
    .end local v7    # "recvPacket":Lcom/valups/protocol/udp/CommandPacket;
    .end local v9    # "s":Ljava/lang/String;
    .restart local v2    # "bytePacket":[B
    .restart local v3    # "cmdPacket":Lcom/valups/protocol/udp/CommandPacket;
    .restart local v12    # "udpSendPacket":Ljava/net/DatagramPacket;
    :cond_16
    invoke-virtual {v3}, Lcom/valups/protocol/udp/CommandPacket;->isHeartBeatPacket()Z

    move-result v13

    if-eqz v13, :cond_17

    .line 961
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->heartBeatPort:I

    invoke-virtual {v12, v13}, Ljava/net/DatagramPacket;->setPort(I)V

    goto/16 :goto_3

    .line 962
    :cond_17
    iget v13, v3, Lcom/valups/protocol/udp/CommandPacket;->packetType:I

    const/16 v14, 0xef

    if-ne v13, v14, :cond_18

    .line 963
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->avPort:I

    invoke-virtual {v12, v13}, Ljava/net/DatagramPacket;->setPort(I)V

    goto/16 :goto_3

    .line 965
    :cond_18
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    iget v13, v13, Lcom/valups/usbhost/AndroidUsbReceiver;->commandPort:I

    invoke-virtual {v12, v13}, Ljava/net/DatagramPacket;->setPort(I)V

    goto/16 :goto_3

    .line 969
    :catch_3
    move-exception v4

    .line 970
    .local v4, "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    .line 971
    const-string v13, "AndroidUsbReceiver"

    const-string v14, "Command cannot be written, maybe not opened yet? retry later"

    invoke-static {v13, v14}, Lcom/valups/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 972
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/usbhost/AndroidUsbReceiver$1;->this$0:Lcom/valups/usbhost/AndroidUsbReceiver;

    invoke-virtual {v13, v3}, Lcom/valups/usbhost/AndroidUsbReceiver;->addCommandPacket(Lcom/valups/protocol/udp/CommandPacket;)Z
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_2

    .line 974
    const-wide/16 v14, 0x3e8

    :try_start_9
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_4
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    goto/16 :goto_4

    .line 975
    :catch_4
    move-exception v5

    .line 976
    .local v5, "e2":Ljava/lang/InterruptedException;
    :try_start_a
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_a .. :try_end_a} :catch_2

    goto/16 :goto_4
.end method
