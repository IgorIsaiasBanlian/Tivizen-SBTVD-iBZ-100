.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "ChannelListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FileListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
        ">;"
    }
.end annotation


# instance fields
.field protected mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;Landroid/content/Context;I)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 1057
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 1058
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 1054
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;

    invoke-direct {v0, p0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;Landroid/widget/BaseAdapter;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;

    .line 1059
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;
    .locals 1

    .prologue
    .line 1053
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->onAccessoryViewClickListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;
    .locals 1

    .prologue
    .line 1053
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    return-object v0
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 16
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 1081
    if-nez p2, :cond_5

    .line 1082
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->mInflater:Landroid/view/LayoutInflater;

    move-object/from16 v0, p0

    iget v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->mLayout:I

    const/4 v15, 0x0

    move-object/from16 v0, p3

    invoke-virtual {v13, v14, v0, v15}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 1083
    new-instance v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;)V

    .line 1085
    .local v4, "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;
    const-string v13, "channel_type"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mChannelTypeView:Landroid/widget/ImageView;

    .line 1086
    const-string v13, "ProgramNameTextView"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mProgramNameView:Landroid/widget/TextView;

    .line 1087
    const-string v13, "ChannelNameTextView"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mChannelNameView:Landroid/widget/TextView;

    .line 1088
    const-string v13, "ProgramTimeTextView"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mProgramTimeView:Landroid/widget/TextView;

    .line 1089
    const-string v13, "DeleteImgView"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mDeleteImgView:Landroid/widget/ImageView;

    .line 1090
    const-string v13, "watchView"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    .line 1094
    const-string v13, "accesory_view"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    iput-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mShowDescView:Landroid/widget/ImageView;

    .line 1095
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mShowDescView:Landroid/widget/ImageView;

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1096
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mShowDescView:Landroid/widget/ImageView;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1099
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mDeleteImgView:Landroid/widget/ImageView;

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$ButtonListener;

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1101
    move-object/from16 v0, p2

    invoke-virtual {v0, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1106
    :goto_0
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mDeleteImgView:Landroid/widget/ImageView;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 1108
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getProgramName()Ljava/lang/String;

    move-result-object v9

    .line 1109
    .local v9, "programName":Ljava/lang/String;
    if-eqz v9, :cond_0

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_1

    .line 1110
    :cond_0
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    const-string v14, "caption_unknown"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 1112
    :cond_1
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mProgramNameView:Landroid/widget/TextView;

    invoke-virtual {v13, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1113
    iget-object v14, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mChannelNameView:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getChannelName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1117
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getDescription()Ljava/lang/String;

    move-result-object v8

    .line 1118
    .local v8, "programDesc":Ljava/lang/String;
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mShowDescView:Landroid/widget/ImageView;

    if-eqz v13, :cond_3

    .line 1120
    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_6

    .line 1122
    :cond_2
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mShowDescView:Landroid/widget/ImageView;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 1131
    :cond_3
    :goto_1
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v14

    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v14, v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->composeThumbnailFilepath(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)Ljava/lang/String;

    move-result-object v12

    .line 1132
    .local v12, "thumbnailFile":Ljava/lang/String;
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v13

    if-eqz v13, :cond_7

    .line 1133
    invoke-static {v12}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1134
    .local v2, "bmp":Landroid/graphics/Bitmap;
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mChannelTypeView:Landroid/widget/ImageView;

    invoke-virtual {v13, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1142
    .end local v2    # "bmp":Landroid/graphics/Bitmap;
    :goto_2
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isWatchCompleted()Z

    move-result v13

    if-nez v13, :cond_a

    .line 1145
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isWatched()Z

    move-result v13

    if-eqz v13, :cond_9

    .line 1146
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const-string v14, "icon_glow_file_watching"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1157
    :goto_3
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1162
    :goto_4
    const-string v13, "day_of_week"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1163
    .local v3, "day_of_week":[Ljava/lang/String;
    const-string v13, "month_of_year"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 1164
    .local v7, "month":[Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const-string v14, "caption_minute"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1165
    .local v6, "min":Ljava/lang/String;
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Landroid/view/View;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const-string v14, "caption_second"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 1169
    .local v11, "sec":Ljava/lang/String;
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isEmptyEpg()Z

    move-result v13

    if-eqz v13, :cond_b

    .line 1170
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    const-string v14, "caption_unknown"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 1174
    .local v10, "retDateString":Ljava/lang/String;
    :goto_5
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getRecordDurationMilli()J

    move-result-wide v14

    invoke-static {v14, v15, v6, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDurationHMString(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1176
    .local v5, "mediaDuration":Ljava/lang/String;
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mProgramTimeView:Landroid/widget/TextView;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v15, "   |   "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1178
    iget-object v14, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mDeleteImgView:Landroid/widget/ImageView;

    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Z

    move-result v13

    if-eqz v13, :cond_c

    const/4 v13, 0x0

    :goto_6
    invoke-virtual {v14, v13}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1180
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentFlIndex()I

    move-result v13

    move/from16 v0, p1

    if-ne v0, v13, :cond_f

    .line 1181
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v13

    move-object/from16 v0, p0

    iget-object v14, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v14

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v14

    if-ne v13, v14, :cond_e

    .line 1182
    const-string v13, "bg_list"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1185
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFilePlayStatus()I

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_d

    .line 1186
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1187
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const-string v14, "icon_glow_file_play"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1210
    :cond_4
    :goto_7
    return-object p2

    .line 1103
    .end local v3    # "day_of_week":[Ljava/lang/String;
    .end local v4    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;
    .end local v5    # "mediaDuration":Ljava/lang/String;
    .end local v6    # "min":Ljava/lang/String;
    .end local v7    # "month":[Ljava/lang/String;
    .end local v8    # "programDesc":Ljava/lang/String;
    .end local v9    # "programName":Ljava/lang/String;
    .end local v10    # "retDateString":Ljava/lang/String;
    .end local v11    # "sec":Ljava/lang/String;
    .end local v12    # "thumbnailFile":Ljava/lang/String;
    :cond_5
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;

    .restart local v4    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;
    goto/16 :goto_0

    .line 1126
    .restart local v8    # "programDesc":Ljava/lang/String;
    .restart local v9    # "programName":Ljava/lang/String;
    :cond_6
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mShowDescView:Landroid/widget/ImageView;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setEnabled(Z)V

    goto/16 :goto_1

    .line 1136
    .restart local v12    # "thumbnailFile":Ljava/lang/String;
    :cond_7
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isAudioOnly()Z

    move-result v13

    if-nez v13, :cond_8

    .line 1137
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mChannelTypeView:Landroid/widget/ImageView;

    const-string v14, "thumbnail_tv"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_2

    .line 1139
    :cond_8
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->mChannelTypeView:Landroid/widget/ImageView;

    const-string v14, "thumbnail_radio"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_2

    .line 1148
    :cond_9
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const-string v14, "icon_glow_file_not_watched"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_3

    .line 1159
    :cond_a
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const/4 v14, 0x4

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_4

    .line 1172
    .restart local v3    # "day_of_week":[Ljava/lang/String;
    .restart local v6    # "min":Ljava/lang/String;
    .restart local v7    # "month":[Ljava/lang/String;
    .restart local v11    # "sec":Ljava/lang/String;
    :cond_b
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->getEpgStartTime()Ljava/util/Date;

    move-result-object v13

    invoke-static {v13, v3, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getDateFormatString(Ljava/util/Date;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .restart local v10    # "retDateString":Ljava/lang/String;
    goto/16 :goto_5

    .line 1178
    .restart local v5    # "mediaDuration":Ljava/lang/String;
    :cond_c
    const/16 v13, 0x8

    goto/16 :goto_6

    .line 1188
    :cond_d
    move-object/from16 v0, p0

    iget-object v13, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    invoke-static {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v13

    invoke-virtual {v13}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getFilePlayStatus()I

    move-result v13

    const/4 v14, 0x2

    if-ne v13, v14, :cond_4

    .line 1189
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1190
    iget-object v13, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter$FileListViewHolder;->watchView:Landroid/widget/ImageView;

    const-string v14, "icon_glow_file_pause"

    invoke-static {v14}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_7

    .line 1204
    :cond_e
    const-string v13, "channel_listview_cell_background"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_7

    .line 1207
    :cond_f
    const-string v13, "channel_listview_cell_background"

    invoke-static {v13}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_7
.end method

.method public isEnabled(I)Z
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 1074
    const/4 v0, 0x1

    return v0
.end method

.method public setSelectedChannel(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 4
    .param p1, "fl"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    .line 1062
    const/4 v1, 0x0

    .line 1063
    .local v1, "pos":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 1070
    :goto_1
    return-void

    .line 1063
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 1064
    .local v0, "file":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1065
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$FileListAdapter;->setSelectedPosition(I)V

    goto :goto_1

    .line 1068
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
