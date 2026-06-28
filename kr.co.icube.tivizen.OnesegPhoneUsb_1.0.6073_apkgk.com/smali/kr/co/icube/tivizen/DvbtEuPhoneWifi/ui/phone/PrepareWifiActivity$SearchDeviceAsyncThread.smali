.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;
.super Ljava/lang/Thread;
.source "PrepareWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SearchDeviceAsyncThread"
.end annotation


# instance fields
.field public done:Z

.field public engine:Lcom/valups/brengine/BREngine;

.field public searchedDeviceList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;Lcom/valups/brengine/BREngine;)V
    .locals 1
    .param p2, "engine"    # Lcom/valups/brengine/BREngine;

    .prologue
    .line 1261
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1259
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->searchedDeviceList:Ljava/util/List;

    .line 1262
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    .line 1264
    return-void
.end method


# virtual methods
.method public isValidDevice(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;)Z
    .locals 4
    .param p1, "device"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 1374
    if-nez p1, :cond_1

    .line 1387
    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v2, p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->type:I

    if-ne v2, v1, :cond_0

    .line 1388
    iget v2, p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->portNumber:I

    const/16 v3, 0x1f91

    if-ne v2, v3, :cond_0

    move v0, v1

    .line 1387
    goto :goto_0
.end method

.method public needFinish()Z
    .locals 1

    .prologue
    .line 1272
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->done:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public quit()V
    .locals 1

    .prologue
    .line 1267
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->interrupt()V

    .line 1268
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->done:Z

    .line 1269
    return-void
.end method

.method public run()V
    .locals 18

    .prologue
    .line 1277
    invoke-super/range {p0 .. p0}, Ljava/lang/Thread;->run()V

    .line 1281
    :try_start_0
    const-string v13, "DEBUG"

    const-string v14, "start search devices!"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1283
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    .line 1284
    .local v10, "t":J
    const/4 v12, 0x0

    .line 1286
    .local v12, "timeout":Z
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    const-string v14, "connectivity"

    invoke-virtual {v13, v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 1287
    .local v3, "cm":Landroid/net/ConnectivityManager;
    const/4 v13, 0x1

    invoke-virtual {v3, v13}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v7

    .line 1289
    .local v7, "ni":Landroid/net/NetworkInfo;
    const-string v13, "DEBUG"

    const-string v14, "Network status : %s"

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v7, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1291
    :goto_0
    if-eqz v7, :cond_0

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v13

    if-nez v13, :cond_1

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v10

    const-wide/16 v16, 0x1388

    cmp-long v13, v14, v16

    if-gtz v13, :cond_3

    const/4 v12, 0x1

    :goto_1
    if-nez v12, :cond_2

    .line 1295
    :cond_1
    const-string v13, "DEBUG"

    const-string v14, "timeout? : %s"

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1297
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->searchedDeviceList:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->clear()V

    .line 1301
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    const/16 v14, 0x7d0

    invoke-virtual {v13, v14}, Lcom/valups/brengine/BREngine;->setDeviceFinderTimeout(I)V

    .line 1303
    const/4 v8, 0x5

    .line 1308
    .local v8, "option":I
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13, v8}, Lcom/valups/brengine/BREngine;->setDeviceFinderOption(I)V

    .line 1309
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13}, Lcom/valups/brengine/BREngine;->setDeviceFinderStart()V

    .line 1311
    const/4 v9, 0x0

    .line 1313
    .local v9, "retry":I
    const-string v13, "DEBUG"

    const-string v14, "DeviceFinderStart!!!"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1315
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->needFinish()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v13

    if-eqz v13, :cond_4

    .line 1368
    :goto_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Landroid/os/Handler;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1370
    .end local v3    # "cm":Landroid/net/ConnectivityManager;
    .end local v7    # "ni":Landroid/net/NetworkInfo;
    .end local v8    # "option":I
    .end local v9    # "retry":I
    .end local v10    # "t":J
    .end local v12    # "timeout":Z
    :goto_4
    return-void

    .line 1292
    .restart local v3    # "cm":Landroid/net/ConnectivityManager;
    .restart local v7    # "ni":Landroid/net/NetworkInfo;
    .restart local v10    # "t":J
    .restart local v12    # "timeout":Z
    :cond_2
    const-wide/16 v14, 0xa

    :try_start_1
    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1365
    .end local v3    # "cm":Landroid/net/ConnectivityManager;
    .end local v7    # "ni":Landroid/net/NetworkInfo;
    .end local v10    # "t":J
    .end local v12    # "timeout":Z
    :catch_0
    move-exception v5

    .line 1366
    .local v5, "e":Ljava/lang/Exception;
    :try_start_2
    const-string v13, "DEBUG"

    const-string v14, "%s"

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    invoke-virtual {v5}, Ljava/lang/Exception;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1368
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Landroid/os/Handler;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_4

    .line 1291
    .end local v5    # "e":Ljava/lang/Exception;
    .restart local v3    # "cm":Landroid/net/ConnectivityManager;
    .restart local v7    # "ni":Landroid/net/NetworkInfo;
    .restart local v10    # "t":J
    .restart local v12    # "timeout":Z
    :cond_3
    const/4 v12, 0x0

    goto :goto_1

    .line 1317
    .restart local v8    # "option":I
    .restart local v9    # "retry":I
    :cond_4
    :try_start_3
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13}, Lcom/valups/brengine/BREngine;->isDeviceFinderSearchCompleted()Z

    move-result v13

    if-eqz v13, :cond_9

    .line 1319
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13}, Lcom/valups/brengine/BREngine;->getDeviceFinderSearchedCount()I

    move-result v2

    .line 1321
    .local v2, "c":I
    if-nez v2, :cond_6

    .line 1322
    add-int/lit8 v9, v9, 0x1

    .line 1324
    const/4 v13, 0x2

    if-ge v9, v13, :cond_5

    .line 1326
    const-string v13, "DEBUG"

    const-string v14, "retry:%d/again with timeout 5000 ms."

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1328
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    const/16 v14, 0x1388

    invoke-virtual {v13, v14}, Lcom/valups/brengine/BREngine;->setDeviceFinderTimeout(I)V

    .line 1329
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13, v8}, Lcom/valups/brengine/BREngine;->setDeviceFinderOption(I)V

    .line 1330
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13}, Lcom/valups/brengine/BREngine;->setDeviceFinderStart()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_2

    .line 1367
    .end local v2    # "c":I
    .end local v3    # "cm":Landroid/net/ConnectivityManager;
    .end local v7    # "ni":Landroid/net/NetworkInfo;
    .end local v8    # "option":I
    .end local v9    # "retry":I
    .end local v10    # "t":J
    .end local v12    # "timeout":Z
    :catchall_0
    move-exception v13

    .line 1368
    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-static {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;)Landroid/os/Handler;

    move-result-object v14

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1369
    throw v13

    .line 1333
    .restart local v2    # "c":I
    .restart local v3    # "cm":Landroid/net/ConnectivityManager;
    .restart local v7    # "ni":Landroid/net/NetworkInfo;
    .restart local v8    # "option":I
    .restart local v9    # "retry":I
    .restart local v10    # "t":J
    .restart local v12    # "timeout":Z
    :cond_5
    :try_start_4
    const-string v13, "DEBUG"

    const-string v14, "retry:%d/stop"

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 1338
    :cond_6
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_5
    if-lt v6, v2, :cond_7

    .line 1351
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->searchedDeviceList:Ljava/util/List;

    new-instance v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread$1;

    move-object/from16 v0, p0

    invoke-direct {v14, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;)V

    invoke-static {v13, v14}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto/16 :goto_3

    .line 1339
    :cond_7
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-virtual {v13, v6}, Lcom/valups/brengine/BREngine;->setDeviceFinderDeviceIndex(I)V

    .line 1340
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;

    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->engine:Lcom/valups/brengine/BREngine;

    invoke-direct {v4, v13, v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;Lcom/valups/brengine/BREngine;)V

    .line 1343
    .local v4, "device":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;
    move-object/from16 v0, p0

    invoke-virtual {v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->isValidDevice(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;)Z

    move-result v13

    if-eqz v13, :cond_8

    .line 1344
    const-string v13, "DEBUG"

    const-string v14, "[VALID]device:%s"

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v4, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1345
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchDeviceAsyncThread;->searchedDeviceList:Ljava/util/List;

    invoke-interface {v13, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1338
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 1347
    :cond_8
    const-string v13, "DEBUG"

    const-string v14, "[INVALID]device:%s"

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    aput-object v4, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6

    .line 1362
    .end local v2    # "c":I
    .end local v4    # "device":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;
    .end local v6    # "i":I
    :cond_9
    const-wide/16 v14, 0xa

    invoke-static {v14, v15}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_2
.end method
