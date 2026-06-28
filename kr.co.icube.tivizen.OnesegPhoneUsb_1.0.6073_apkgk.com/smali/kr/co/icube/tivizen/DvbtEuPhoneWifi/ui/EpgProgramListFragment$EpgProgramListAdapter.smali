.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "EpgProgramListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EpgProgramListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;Landroid/content/Context;I)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 236
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    .line 237
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 238
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;Landroid/content/Context;ILjava/util/ArrayList;)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/ArrayList",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 240
    .local p4, "arrayList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    .line 241
    invoke-direct {p0, p2, p3, p4}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 242
    return-void
.end method


# virtual methods
.method public getSize()I
    .locals 1

    .prologue
    .line 245
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->mArrayList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 246
    const/4 v0, 0x0

    .line 248
    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 17
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 253
    invoke-virtual/range {p0 .. p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->getSize()I

    move-result v13

    move/from16 v0, p1

    if-gt v13, v0, :cond_0

    move-object/from16 v6, p2

    .line 321
    .end local p2    # "convertView":Landroid/view/View;
    .local v6, "convertView":Landroid/view/View;
    :goto_0
    return-object v6

    .line 258
    .end local v6    # "convertView":Landroid/view/View;
    .restart local p2    # "convertView":Landroid/view/View;
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 259
    .local v10, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-lez p1, :cond_3

    add-int/lit8 v13, p1, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-object v12, v13

    .line 261
    .local v12, "prevItem":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :goto_1
    if-nez p2, :cond_4

    .line 262
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->mInflater:Landroid/view/LayoutInflater;

    move-object/from16 v0, p0

    iget v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;->mLayout:I

    const/4 v15, 0x0

    move-object/from16 v0, p3

    invoke-virtual {v13, v14, v0, v15}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 263
    new-instance v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;

    move-object/from16 v0, p0

    invoke-direct {v9, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter;)V

    .line 265
    .local v9, "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;
    const-string v13, "program_datetime"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDatatime:Landroid/widget/TextView;

    .line 266
    const-string v13, "program_title"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programTitle:Landroid/widget/TextView;

    .line 267
    const-string v13, "program_description"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDescription:Landroid/widget/TextView;

    .line 268
    const-string v13, "date_index"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->dateIndex:Landroid/widget/TextView;

    .line 269
    const-string v13, "date_index_layout"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout;

    iput-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->dateIndexLayout:Landroid/widget/LinearLayout;

    .line 271
    move-object/from16 v0, p2

    invoke-virtual {v0, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 276
    :goto_2
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDatatime:Landroid/widget/TextView;

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeHHMMStr()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programTitle:Landroid/widget/TextView;

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDescription()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_5

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDescription()Ljava/lang/String;

    move-result-object v13

    const-string v14, ""

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    .line 279
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDescription:Landroid/widget/TextView;

    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getDescription()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDescription:Landroid/widget/TextView;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setVisibility(I)V

    .line 286
    :goto_3
    if-nez p1, :cond_6

    .line 287
    const-string v13, "bg_list"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->setBackgroundResource(I)V

    .line 292
    :goto_4
    const/4 v5, 0x0

    .line 293
    .local v5, "changeDate":Z
    if-eqz v12, :cond_1

    .line 294
    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v2

    .line 295
    .local v2, "broadcastDate1":Ljava/util/Date;
    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v3

    .line 297
    .local v3, "broadcastDate2":Ljava/util/Date;
    invoke-virtual {v2}, Ljava/util/Date;->getDate()I

    move-result v13

    invoke-virtual {v3}, Ljava/util/Date;->getDate()I

    move-result v14

    if-eq v13, v14, :cond_1

    .line 298
    const/4 v5, 0x1

    .line 301
    .end local v2    # "broadcastDate1":Ljava/util/Date;
    .end local v3    # "broadcastDate2":Ljava/util/Date;
    :cond_1
    if-eqz v5, :cond_7

    .line 302
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->dateIndexLayout:Landroid/widget/LinearLayout;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 304
    if-eqz v10, :cond_2

    .line 305
    const-string v13, "day_of_week"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 306
    .local v8, "day_of_week":[Ljava/lang/String;
    const-string v13, "month_of_year"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 308
    .local v11, "month":[Ljava/lang/String;
    invoke-virtual {v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v1

    .line 309
    .local v1, "broadcastDate":Ljava/util/Date;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$0()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "epg program list: broadcast date="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 311
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    .line 312
    .local v4, "calendar":Ljava/util/Calendar;
    invoke-virtual {v4, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 314
    const-string v13, "%s %s | %s"

    const/4 v14, 0x3

    new-array v14, v14, [Ljava/lang/Object;

    const/4 v15, 0x0

    const/16 v16, 0x5

    move/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/util/Calendar;->get(I)I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v14, v15

    const/4 v15, 0x1

    const/16 v16, 0x2

    move/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/util/Calendar;->get(I)I

    move-result v16

    aget-object v16, v11, v16

    aput-object v16, v14, v15

    const/4 v15, 0x2

    const/16 v16, 0x7

    move/from16 v0, v16

    invoke-virtual {v4, v0}, Ljava/util/Calendar;->get(I)I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    aget-object v16, v8, v16

    aput-object v16, v14, v15

    invoke-static {v13, v14}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 315
    .local v7, "date":Ljava/lang/String;
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->dateIndex:Landroid/widget/TextView;

    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .end local v1    # "broadcastDate":Ljava/util/Date;
    .end local v4    # "calendar":Ljava/util/Calendar;
    .end local v7    # "date":Ljava/lang/String;
    .end local v8    # "day_of_week":[Ljava/lang/String;
    .end local v11    # "month":[Ljava/lang/String;
    :cond_2
    :goto_5
    move-object/from16 v6, p2

    .line 321
    .end local p2    # "convertView":Landroid/view/View;
    .restart local v6    # "convertView":Landroid/view/View;
    goto/16 :goto_0

    .line 259
    .end local v5    # "changeDate":Z
    .end local v6    # "convertView":Landroid/view/View;
    .end local v9    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;
    .end local v12    # "prevItem":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .restart local p2    # "convertView":Landroid/view/View;
    :cond_3
    const/4 v12, 0x0

    goto/16 :goto_1

    .line 273
    .restart local v12    # "prevItem":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;

    .restart local v9    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;
    goto/16 :goto_2

    .line 282
    :cond_5
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDescription:Landroid/widget/TextView;

    const-string v14, ""

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->programDescription:Landroid/widget/TextView;

    const/16 v14, 0x8

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setVisibility(I)V

    goto/16 :goto_3

    .line 289
    :cond_6
    const/4 v13, 0x0

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_4

    .line 318
    .restart local v5    # "changeDate":Z
    :cond_7
    iget-object v13, v9, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$EpgProgramListAdapter$EpgProgramListViewHolder;->dateIndexLayout:Landroid/widget/LinearLayout;

    const/16 v14, 0x8

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_5
.end method
