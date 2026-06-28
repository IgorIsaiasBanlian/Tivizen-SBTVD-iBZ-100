.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;
.super Landroid/os/Handler;
.source "AutoChannelScanFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    .line 87
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 19
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 93
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->what:I

    packed-switch v13, :pswitch_data_0

    .line 226
    :cond_0
    :goto_0
    return-void

    .line 95
    :pswitch_0
    const/4 v10, 0x0

    .line 97
    .local v10, "nCurrScanPos":I
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg1:I

    shr-int/lit8 v13, v13, 0x10

    const v14, 0xffff

    and-int v1, v13, v14

    .line 98
    .local v1, "a":I
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg1:I

    const v14, 0xffff

    and-int v2, v13, v14

    .line 99
    .local v2, "b":I
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg2:I

    shr-int/lit8 v13, v13, 0x10

    const v14, 0xffff

    and-int v3, v13, v14

    .line 100
    .local v3, "c":I
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg2:I

    const v14, 0xffff

    and-int v7, v13, v14

    .line 101
    .local v7, "d":I
    const-string v13, "DEBUG"

    const-string v14, "msg.arg1:0x%08x(%d/%d), msg.arg2:0x%08x(%d/%d)"

    const/4 v15, 0x6

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    move-object/from16 v0, p1

    iget v0, v0, Landroid/os/Message;->arg1:I

    move/from16 v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    const/16 v16, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    const/16 v16, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    const/16 v16, 0x3

    move-object/from16 v0, p1

    iget v0, v0, Landroid/os/Message;->arg2:I

    move/from16 v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    const/16 v16, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    const/16 v16, 0x5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 104
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    move-object/from16 v0, p1

    iget v14, v0, Landroid/os/Message;->arg1:I

    const v15, 0xffff

    and-int/2addr v14, v15

    iput v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nGroupChannel:I

    .line 105
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nScanFinished:I

    move-object/from16 v0, p1

    iget v14, v0, Landroid/os/Message;->arg1:I

    const/high16 v15, -0x10000

    and-int/2addr v14, v15

    shr-int/lit8 v14, v14, 0x10

    add-int v10, v13, v14

    .line 108
    const/high16 v13, 0x42c80000    # 100.0f

    int-to-float v14, v10

    mul-float/2addr v13, v14

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v14, v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nTotalChannelCount:I

    int-to-float v14, v14

    div-float/2addr v13, v14

    float-to-int v11, v13

    .line 109
    .local v11, "nPercent":I
    if-lez v11, :cond_1

    const/16 v13, 0x64

    if-ge v11, v13, :cond_1

    .line 110
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Landroid/widget/ProgressBar;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 114
    :cond_1
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg2:I

    const/high16 v14, -0x10000

    and-int/2addr v13, v14

    if-eqz v13, :cond_0

    .line 117
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    move-object/from16 v0, p1

    iget v15, v0, Landroid/os/Message;->arg2:I

    const v16, 0xffff

    and-int v15, v15, v16

    add-int/2addr v14, v15

    iput v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    .line 123
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->preFound:I

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v14, v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    if-eq v13, v14, :cond_0

    .line 124
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Landroid/widget/TextView;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v0, p0

    iget-object v15, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v15, v15, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v15, " "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    const-string v16, "caption_channel_found"

    invoke-static/range {v16 .. v16}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v16

    invoke-virtual/range {v15 .. v16}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    const/4 v4, 0x0

    .line 128
    .local v4, "chList":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/channellist/T1ChannelInfo;>;"
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v13

    invoke-virtual {v13}, Lcom/valups/brengine/BREngine;->getISDBTChannelList()Ljava/util/List;

    move-result-object v4

    .line 136
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v8, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->preFound:I

    .local v8, "i":I
    :goto_1
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    if-lt v8, v13, :cond_2

    .line 140
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    move-result-object v13

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-object v14, v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channeListData:Ljava/util/List;

    invoke-virtual {v13, v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->setArrayList(Ljava/util/List;)V

    .line 141
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->reloadData()V

    .line 142
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v14, v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->found:I

    iput v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->preFound:I

    goto/16 :goto_0

    .line 137
    :cond_2
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/valups/brengine/channellist/T1ChannelInfo;

    .line 138
    .local v5, "channelInfo":Lcom/valups/brengine/channellist/T1ChannelInfo;
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-object v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->channeListData:Ljava/util/List;

    new-instance v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-direct {v14, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;-><init>(Lcom/valups/brengine/channellist/T1ChannelInfo;)V

    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 149
    .end local v1    # "a":I
    .end local v2    # "b":I
    .end local v3    # "c":I
    .end local v4    # "chList":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/channellist/T1ChannelInfo;>;"
    .end local v5    # "channelInfo":Lcom/valups/brengine/channellist/T1ChannelInfo;
    .end local v7    # "d":I
    .end local v8    # "i":I
    .end local v10    # "nCurrScanPos":I
    .end local v11    # "nPercent":I
    :pswitch_1
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$4()Ljava/lang/String;

    move-result-object v13

    const-string v14, "SCAN_DONE.............."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    const-string v13, "DEBUG"

    const-string v14, "[SCAN_DONE]isJustDone:%s, isJustDoneNAgain:%s"

    const/4 v15, 0x2

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-boolean v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    move/from16 v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    aput-object v17, v15, v16

    const/16 v16, 0x1

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-boolean v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    move/from16 v17, v0

    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-boolean v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    if-nez v13, :cond_4

    .line 158
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg1:I

    if-nez v13, :cond_0

    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg2:I

    if-nez v13, :cond_0

    .line 160
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nCurrentScanGroup:I

    const/4 v14, 0x2

    if-ne v13, v14, :cond_3

    .line 161
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg1:I

    if-nez v13, :cond_0

    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg2:I

    if-nez v13, :cond_0

    .line 162
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Landroid/widget/TextView;

    move-result-object v13

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    const-string v15, "caption_scan_done"

    invoke-static {v15}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v14, v15}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 163
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->finishChannelScanned()V

    goto/16 :goto_0

    .line 167
    :cond_3
    const-string v13, "DEBUG"

    const-string v14, "scan next group"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 168
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nScanFinished:I

    move-object/from16 v0, p0

    iget-object v15, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget v15, v15, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nGroupChannel:I

    add-int/2addr v14, v15

    iput v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->nScanFinished:I

    .line 169
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->scanNextGroup()V

    goto/16 :goto_0

    .line 174
    :cond_4
    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg1:I

    const/4 v14, 0x1

    if-ne v13, v14, :cond_0

    move-object/from16 v0, p1

    iget v13, v0, Landroid/os/Message;->arg2:I

    if-nez v13, :cond_0

    .line 176
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-boolean v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    if-eqz v13, :cond_5

    .line 177
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDoneNAgain:Z

    .line 178
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    const/4 v14, 0x0

    iput-boolean v14, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isJustDone:Z

    .line 180
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->setInitScanValue()V

    .line 181
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->doAutoChannelScanRoutine()V

    goto/16 :goto_0

    .line 186
    :cond_5
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iget-boolean v13, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->isChannelInfoChanged:Z

    if-eqz v13, :cond_6

    .line 190
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    const-string v14, "msg_chm_unknown"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v14

    const/4 v15, 0x1

    new-array v15, v15, [Ljava/lang/Object;

    const/16 v16, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    move-result-object v17

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->getNextScanCount(Z)I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v15, v16

    invoke-virtual {v13, v14, v15}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 192
    .local v12, "s":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedCountryCode()Ljava/lang/String;

    move-result-object v6

    .line 201
    .local v6, "countyCode":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v13, v6, v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->setFirstChannelScanName(Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->finishChannelScan()V

    goto/16 :goto_0

    .line 210
    .end local v6    # "countyCode":Ljava/lang/String;
    .end local v12    # "s":Ljava/lang/String;
    :cond_6
    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9}, Landroid/content/Intent;-><init>()V

    .line 211
    .local v9, "intent":Landroid/content/Intent;
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v13

    invoke-virtual {v13}, Lcom/valups/brengine/BREngine;->rollbackDataStorage()Z

    .line 212
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    move-result-object v13

    const/4 v14, 0x0

    invoke-virtual {v13, v14, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->setResult(ILandroid/content/Intent;)V

    .line 213
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/ChannelScanActivity;->finish()V

    goto/16 :goto_0

    .line 93
    nop

    :pswitch_data_0
    .packed-switch 0xbb8
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
