.class public Lcom/valups/util/StreamBuffer;
.super Ljava/lang/Object;
.source "StreamBuffer.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "StreamBuffer"


# instance fields
.field private breakInputData:Z

.field protected buffer:[Ljava/nio/ByteBuffer;

.field private bufferChangeCount:J

.field private bufferUsageBytes:I

.field private debugOn:Z

.field private overflowBytes:J

.field protected readIndex:I

.field private sesStatistics:Ljava/util/concurrent/ScheduledExecutorService;

.field private statisticsOn:Z

.field private useDirectBuffer:Z

.field protected writeIndex:I


# direct methods
.method public constructor <init>(I)V
    .locals 10
    .param p1, "bufferSize"    # I

    .prologue
    const-wide/16 v2, 0x5

    const-wide/16 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-boolean v6, p0, Lcom/valups/util/StreamBuffer;->useDirectBuffer:Z

    .line 14
    iput-boolean v4, p0, Lcom/valups/util/StreamBuffer;->breakInputData:Z

    .line 15
    iput-boolean v6, p0, Lcom/valups/util/StreamBuffer;->debugOn:Z

    .line 16
    iput-boolean v6, p0, Lcom/valups/util/StreamBuffer;->statisticsOn:Z

    .line 19
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/nio/ByteBuffer;

    iput-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    .line 20
    iput v4, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    .line 21
    iput v6, p0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    .line 24
    iput-wide v8, p0, Lcom/valups/util/StreamBuffer;->overflowBytes:J

    .line 25
    iput-wide v8, p0, Lcom/valups/util/StreamBuffer;->bufferChangeCount:J

    .line 26
    iput v4, p0, Lcom/valups/util/StreamBuffer;->bufferUsageBytes:I

    .line 30
    iget-boolean v0, p0, Lcom/valups/util/StreamBuffer;->useDirectBuffer:Z

    if-eqz v0, :cond_2

    .line 32
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    aput-object v1, v0, v4

    .line 33
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    aput-object v1, v0, v6

    .line 41
    :goto_0
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v0, v0, v1

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 42
    iget-boolean v0, p0, Lcom/valups/util/StreamBuffer;->debugOn:Z

    if-eqz v0, :cond_0

    .line 43
    const-string v0, "StreamBuffer"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "[init] read Buffer limit="

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v5, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", position="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v5, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", remain="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v5, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_0
    iget-boolean v0, p0, Lcom/valups/util/StreamBuffer;->statisticsOn:Z

    if-eqz v0, :cond_1

    .line 47
    invoke-static {v6}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/valups/util/StreamBuffer;->sesStatistics:Ljava/util/concurrent/ScheduledExecutorService;

    .line 48
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->sesStatistics:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/valups/util/StreamBuffer$1;

    invoke-direct {v1, p0}, Lcom/valups/util/StreamBuffer$1;-><init>(Lcom/valups/util/StreamBuffer;)V

    .line 56
    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    move-wide v4, v2

    .line 48
    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 58
    :cond_1
    return-void

    .line 37
    :cond_2
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    aput-object v1, v0, v4

    .line 38
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    aput-object v1, v0, v6

    goto :goto_0
.end method

.method static synthetic access$0(Lcom/valups/util/StreamBuffer;)J
    .locals 2

    .prologue
    .line 24
    iget-wide v0, p0, Lcom/valups/util/StreamBuffer;->overflowBytes:J

    return-wide v0
.end method

.method static synthetic access$1(Lcom/valups/util/StreamBuffer;)J
    .locals 2

    .prologue
    .line 25
    iget-wide v0, p0, Lcom/valups/util/StreamBuffer;->bufferChangeCount:J

    return-wide v0
.end method

.method static synthetic access$2(Lcom/valups/util/StreamBuffer;)I
    .locals 1

    .prologue
    .line 26
    iget v0, p0, Lcom/valups/util/StreamBuffer;->bufferUsageBytes:I

    return v0
.end method


# virtual methods
.method public read([BII)I
    .locals 20
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 81
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v11, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v11, v10, v11

    monitor-enter v11

    .line 82
    :try_start_0
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v7, v10, v12

    .line 83
    .local v7, "readBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v8

    .line 85
    .local v8, "remaining":I
    move/from16 v0, p3

    if-le v8, v0, :cond_0

    .line 87
    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual {v7, v0, v1, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 88
    monitor-exit v11

    .line 134
    .end local p3    # "length":I
    :goto_0
    return p3

    .line 91
    .restart local p3    # "length":I
    :cond_0
    if-lez v8, :cond_1

    .line 92
    move-object/from16 v0, p1

    move/from16 v1, p2

    invoke-virtual {v7, v0, v1, v8}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 94
    :cond_1
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    aget-object v12, v10, v12

    monitor-enter v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    :try_start_1
    move-object/from16 v0, p0

    iget v10, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    if-nez v10, :cond_3

    .line 98
    const/4 v10, 0x1

    move-object/from16 v0, p0

    iput v10, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    .line 99
    const/4 v10, 0x0

    move-object/from16 v0, p0

    iput v10, v0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    .line 106
    :goto_1
    move-object/from16 v0, p0

    iget-boolean v10, v0, Lcom/valups/util/StreamBuffer;->statisticsOn:Z

    if-eqz v10, :cond_2

    .line 108
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v10, v10, v13

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    .line 109
    .local v5, "newBytes":I
    move-object/from16 v0, p0

    iget v10, v0, Lcom/valups/util/StreamBuffer;->bufferUsageBytes:I

    if-nez v10, :cond_4

    .line 110
    move-object/from16 v0, p0

    iput v5, v0, Lcom/valups/util/StreamBuffer;->bufferUsageBytes:I

    .line 113
    :goto_2
    move-object/from16 v0, p0

    iget-wide v14, v0, Lcom/valups/util/StreamBuffer;->bufferChangeCount:J

    const-wide/16 v16, 0x1

    add-long v14, v14, v16

    move-object/from16 v0, p0

    iput-wide v14, v0, Lcom/valups/util/StreamBuffer;->bufferChangeCount:J

    .line 115
    .end local v5    # "newBytes":I
    :cond_2
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v10, v10, v13

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v14, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v13, v13, v14

    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->position()I

    move-result v13

    invoke-virtual {v10, v13}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 116
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v10, v10, v13

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 117
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v13, v0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    aget-object v10, v10, v13

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 94
    monitor-exit v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 120
    :try_start_2
    move-object/from16 v0, p0

    iget-object v10, v0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    move-object/from16 v0, p0

    iget v12, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v7, v10, v12

    .line 121
    add-int v6, p2, v8

    .line 122
    .local v6, "offset2":I
    sub-int v4, p3, v8

    .line 123
    .local v4, "length2":I
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    .line 124
    .local v9, "remaining2":I
    if-le v9, v4, :cond_5

    .line 126
    move-object/from16 v0, p1

    invoke-virtual {v7, v0, v6, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 127
    monitor-exit v11

    goto/16 :goto_0

    .line 81
    .end local v4    # "length2":I
    .end local v6    # "offset2":I
    .end local v7    # "readBuffer":Ljava/nio/ByteBuffer;
    .end local v8    # "remaining":I
    .end local v9    # "remaining2":I
    .end local p3    # "length":I
    :catchall_0
    move-exception v10

    monitor-exit v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v10

    .line 103
    .restart local v7    # "readBuffer":Ljava/nio/ByteBuffer;
    .restart local v8    # "remaining":I
    .restart local p3    # "length":I
    :cond_3
    const/4 v10, 0x0

    :try_start_3
    move-object/from16 v0, p0

    iput v10, v0, Lcom/valups/util/StreamBuffer;->readIndex:I

    .line 104
    const/4 v10, 0x1

    move-object/from16 v0, p0

    iput v10, v0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    goto/16 :goto_1

    .line 94
    :catchall_1
    move-exception v10

    monitor-exit v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 112
    .restart local v5    # "newBytes":I
    :cond_4
    :try_start_5
    move-object/from16 v0, p0

    iget v10, v0, Lcom/valups/util/StreamBuffer;->bufferUsageBytes:I

    int-to-long v14, v10

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/valups/util/StreamBuffer;->bufferChangeCount:J

    move-wide/from16 v16, v0

    mul-long v14, v14, v16

    int-to-long v0, v5

    move-wide/from16 v16, v0

    add-long v14, v14, v16

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/valups/util/StreamBuffer;->bufferChangeCount:J

    move-wide/from16 v16, v0

    const-wide/16 v18, 0x1

    add-long v16, v16, v18

    div-long v14, v14, v16

    long-to-int v10, v14

    move-object/from16 v0, p0

    iput v10, v0, Lcom/valups/util/StreamBuffer;->bufferUsageBytes:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto/16 :goto_2

    .line 129
    .end local v5    # "newBytes":I
    .restart local v4    # "length2":I
    .restart local v6    # "offset2":I
    .restart local v9    # "remaining2":I
    :cond_5
    if-lez v9, :cond_6

    .line 131
    :try_start_6
    move-object/from16 v0, p1

    invoke-virtual {v7, v0, v6, v9}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 132
    add-int p3, v8, v9

    monitor-exit v11

    goto/16 :goto_0

    .line 134
    :cond_6
    monitor-exit v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move/from16 p3, v8

    goto/16 :goto_0
.end method

.method public reset()V
    .locals 4

    .prologue
    .line 141
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v1, v0, v1

    monitor-enter v1

    .line 142
    :try_start_0
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    aget-object v2, v0, v2

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 143
    :try_start_1
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v0, v0, v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 144
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/valups/util/StreamBuffer;->readIndex:I

    aget-object v0, v0, v3

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 145
    iget-object v0, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    aget-object v0, v0, v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 146
    const-string v0, "StreamBuffer"

    const-string v3, "reset"

    invoke-static {v0, v3}, Lcom/valups/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 141
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 149
    return-void

    .line 142
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    .line 141
    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public write([BII)I
    .locals 8
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 61
    iget-object v2, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    aget-object v3, v2, v3

    monitor-enter v3

    .line 62
    :try_start_0
    iget-object v2, p0, Lcom/valups/util/StreamBuffer;->buffer:[Ljava/nio/ByteBuffer;

    iget v4, p0, Lcom/valups/util/StreamBuffer;->writeIndex:I

    aget-object v1, v2, v4

    .line 63
    .local v1, "writeBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 64
    .local v0, "remaining":I
    if-le v0, p3, :cond_0

    .line 66
    invoke-virtual {v1, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 67
    monitor-exit v3

    .line 76
    .end local p3    # "length":I
    :goto_0
    return p3

    .line 69
    .restart local p3    # "length":I
    :cond_0
    if-lez v0, :cond_2

    iget-boolean v2, p0, Lcom/valups/util/StreamBuffer;->breakInputData:Z

    if-eqz v2, :cond_2

    .line 71
    invoke-virtual {v1, p1, p2, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 72
    iget-boolean v2, p0, Lcom/valups/util/StreamBuffer;->statisticsOn:Z

    if-eqz v2, :cond_1

    .line 73
    iget-wide v4, p0, Lcom/valups/util/StreamBuffer;->overflowBytes:J

    sub-int v2, p3, v0

    int-to-long v6, v2

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/valups/util/StreamBuffer;->overflowBytes:J

    .line 74
    :cond_1
    monitor-exit v3

    move p3, v0

    goto :goto_0

    .line 76
    :cond_2
    monitor-exit v3

    const/4 p3, 0x0

    goto :goto_0

    .line 61
    .end local v0    # "remaining":I
    .end local v1    # "writeBuffer":Ljava/nio/ByteBuffer;
    :catchall_0
    move-exception v2

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method
