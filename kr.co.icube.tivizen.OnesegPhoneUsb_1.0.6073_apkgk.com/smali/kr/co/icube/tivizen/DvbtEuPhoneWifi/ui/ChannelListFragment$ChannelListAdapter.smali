.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "ChannelListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChannelListAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
        ">;"
    }
.end annotation


# instance fields
.field protected mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;Landroid/content/Context;I)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 805
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    .line 806
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 801
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;

    invoke-direct {v0, p0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;Landroid/widget/BaseAdapter;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;

    .line 807
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;)Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;
    .locals 1

    .prologue
    .line 799
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->onAccessoryViewClickListener:Lkr/co/icube/baristar/listview/BNBaseAdapter$OnAccessoryViewClickListener;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;
    .locals 1

    .prologue
    .line 799
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    return-object v0
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 21
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 828
    if-nez p2, :cond_4

    .line 829
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->mInflater:Landroid/view/LayoutInflater;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->mLayout:I

    move/from16 v18, v0

    const/16 v19, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v18

    move-object/from16 v2, p3

    move/from16 v3, v19

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 830
    new-instance v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;)V

    .line 832
    .local v13, "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;
    move-object/from16 v0, p2

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->base:Landroid/view/View;

    .line 834
    const-string v17, "channel_name"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->text:Landroid/widget/TextView;

    .line 835
    const-string v17, "channel_number"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->channel_number:Landroid/widget/TextView;

    .line 836
    const-string v17, "hd_channel_image_view"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/ImageView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHdChannelView:Landroid/widget/ImageView;

    .line 837
    const-string v17, "current_program_datetime"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentDatatime:Landroid/widget/TextView;

    .line 838
    const-string v17, "current_program_title"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentProgramTitle:Landroid/widget/TextView;

    .line 839
    const-string v17, "next_program_datetime"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextDatatime:Landroid/widget/TextView;

    .line 840
    const-string v17, "next_program_title"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextProgramTitle:Landroid/widget/TextView;

    .line 841
    const-string v17, "accesory_view"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/ImageView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->accessoryView:Landroid/widget/ImageView;

    .line 842
    const-string v17, "ShowHideButton"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/CheckBox;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    .line 843
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/CheckBox;->setFocusable(Z)V

    .line 844
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/CheckBox;->setClickable(Z)V

    .line 845
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/CheckBox;->setFocusableInTouchMode(Z)V

    .line 846
    const-string v17, "reorder_view"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/ImageView;

    move-object/from16 v0, v17

    iput-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->reorderView:Landroid/widget/ImageView;

    .line 847
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->reorderView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    new-instance v18, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$1;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;)V

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 874
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->accessoryView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->mButtonListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ButtonListener;

    move-object/from16 v18, v0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 876
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$2()Z

    move-result v17

    if-eqz v17, :cond_0

    .line 877
    new-instance v10, Landroid/widget/TextView;

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 878
    .local v10, "child":Landroid/widget/TextView;
    const/16 v17, 0x2

    const/high16 v18, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v19, v0

    invoke-virtual/range {v19 .. v19}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v19

    invoke-static/range {v17 .. v19}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v17

    move/from16 v0, v17

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v17, p2

    .line 879
    check-cast v17, Landroid/view/ViewGroup;

    const/16 v18, -0x2

    const/16 v19, -0x2

    move-object/from16 v0, v17

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-virtual {v0, v10, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    .line 882
    .end local v10    # "child":Landroid/widget/TextView;
    :cond_0
    move-object/from16 v0, p2

    invoke-virtual {v0, v13}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 887
    :goto_0
    invoke-virtual/range {p0 .. p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 889
    .local v14, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    move-object/from16 v0, p2

    move/from16 v1, p1

    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    .line 890
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->text:Landroid/widget/TextView;

    move-object/from16 v17, v0

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 892
    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getLogicalChannelNumber()I

    move-result v15

    .line 893
    .local v15, "nLogicalNumber":I
    if-ltz v15, :cond_5

    const v17, 0x1869f

    move/from16 v0, v17

    if-eq v15, v0, :cond_5

    .line 894
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->channel_number:Landroid/widget/TextView;

    move-object/from16 v17, v0

    new-instance v18, Ljava/lang/StringBuilder;

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 898
    :goto_1
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHdChannelView:Landroid/widget/ImageView;

    move-object/from16 v18, v0

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isHdChannel()Z

    move-result v17

    if-eqz v17, :cond_6

    const/16 v17, 0x0

    :goto_2
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 900
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v17

    if-nez v17, :cond_1

    .line 901
    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v12

    .line 902
    .local v12, "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    invoke-virtual {v12}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->size()I

    move-result v17

    if-nez v17, :cond_7

    .line 903
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentDatatime:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 904
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentProgramTitle:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 906
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextDatatime:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 907
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextProgramTitle:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 909
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->accessoryView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 942
    .end local v12    # "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    :cond_1
    :goto_3
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v17, v0

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 943
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->accessoryView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 945
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v17

    const/16 v18, 0x1

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_9

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->existsChannelLCN()Z

    move-result v17

    :goto_4
    invoke-static/range {v17 .. v17}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 946
    .local v4, "LCNExists":Ljava/lang/Boolean;
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->channel_number:Landroid/widget/TextView;

    move-object/from16 v18, v0

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    if-eqz v17, :cond_a

    const/16 v17, 0x0

    :goto_5
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 948
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v17

    if-eqz v17, :cond_d

    .line 949
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 950
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v18, v0

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isTempHidden()Z

    move-result v17

    if-eqz v17, :cond_b

    const/16 v17, 0x0

    :goto_6
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 952
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->accessoryView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    const/16 v18, 0x8

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 953
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->reorderView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 954
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->reorderView:Landroid/widget/ImageView;

    move-object/from16 v18, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->isDragging()Z

    move-result v17

    if-eqz v17, :cond_c

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getDraggingIndex()I

    move-result v17

    move/from16 v0, v17

    move/from16 v1, p1

    if-ne v0, v1, :cond_c

    const/16 v17, 0x1

    :goto_7
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setPressed(Z)V

    .line 960
    :goto_8
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v17

    if-nez v17, :cond_10

    .line 961
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChIndex()I

    move-result v17

    move/from16 v0, p1

    move/from16 v1, v17

    if-ne v0, v1, :cond_f

    .line 962
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v18

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_e

    .line 963
    const-string v17, "bg_list"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 983
    :goto_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->isDragging()Z

    move-result v17

    if-eqz v17, :cond_13

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ReorderableListView;->getDraggingIndex()I

    move-result v17

    move/from16 v0, v17

    move/from16 v1, p1

    if-ne v0, v1, :cond_13

    .line 984
    const-string v17, "bg_list"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 985
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v17

    const/16 v18, 0x80

    invoke-virtual/range {v17 .. v18}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 992
    :cond_2
    :goto_a
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->base:Landroid/view/View;

    move-object/from16 v17, v0

    const-string v18, "current_program_bar"

    invoke-static/range {v18 .. v18}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v18

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v17

    if-eqz v17, :cond_14

    const/16 v17, 0x8

    :goto_b
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 993
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->base:Landroid/view/View;

    move-object/from16 v17, v0

    const-string v18, "next_program_bar"

    invoke-static/range {v18 .. v18}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v18

    invoke-virtual/range {v17 .. v18}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v18

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v17

    if-eqz v17, :cond_15

    const/16 v17, 0x8

    :goto_c
    move-object/from16 v0, v18

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 995
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$2()Z

    move-result v17

    if-eqz v17, :cond_3

    move-object/from16 v17, p2

    .line 996
    check-cast v17, Landroid/view/ViewGroup;

    invoke-virtual/range {v17 .. v17}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    .local v9, "cc":I
    move-object/from16 v17, p2

    .line 997
    check-cast v17, Landroid/view/ViewGroup;

    add-int/lit8 v18, v9, -0x1

    invoke-virtual/range {v17 .. v18}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 998
    .local v8, "c":Landroid/view/View;
    instance-of v0, v8, Landroid/widget/TextView;

    move/from16 v17, v0

    if-eqz v17, :cond_3

    .line 999
    check-cast v8, Landroid/widget/TextView;

    .end local v8    # "c":Landroid/view/View;
    const-string v17, "%s [LCN:%05d] SIG: %3d SEQ: %3d"

    const/16 v18, 0x4

    move/from16 v0, v18

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v18, v0

    const/16 v19, 0x0

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v20

    aput-object v20, v18, v19

    const/16 v19, 0x1

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v20

    move-object/from16 v0, v20

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    move/from16 v20, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v18, v19

    const/16 v19, 0x2

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v20

    move-object/from16 v0, v20

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    move/from16 v20, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v18, v19

    const/16 v19, 0x3

    invoke-virtual {v14}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v20

    move-object/from16 v0, v20

    iget v0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    move/from16 v20, v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v18, v19

    invoke-static/range {v17 .. v18}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1003
    .end local v9    # "cc":I
    :cond_3
    return-object p2

    .line 884
    .end local v4    # "LCNExists":Ljava/lang/Boolean;
    .end local v13    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;
    .end local v14    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .end local v15    # "nLogicalNumber":I
    :cond_4
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;

    .restart local v13    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;
    goto/16 :goto_0

    .line 896
    .restart local v14    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    .restart local v15    # "nLogicalNumber":I
    :cond_5
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->channel_number:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 898
    :cond_6
    const/16 v17, 0x4

    goto/16 :goto_2

    .line 911
    .restart local v12    # "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    :cond_7
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v6

    .line 912
    .local v6, "airTimeMilli":J
    invoke-virtual {v12, v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->getCurrentProgram(J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v11

    .line 914
    .local v11, "currentEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->accessoryView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    const/16 v18, 0x1

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 916
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEditMode()Z

    move-result v17

    if-nez v17, :cond_1

    .line 918
    if-nez v11, :cond_8

    .line 920
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentDatatime:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 921
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentProgramTitle:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 923
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextDatatime:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 924
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextProgramTitle:Landroid/widget/TextView;

    move-object/from16 v17, v0

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_3

    .line 928
    :cond_8
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentDatatime:Landroid/widget/TextView;

    move-object/from16 v17, v0

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeHHMMStr()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 929
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->currentProgramTitle:Landroid/widget/TextView;

    move-object/from16 v17, v0

    invoke-virtual {v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 931
    invoke-virtual {v12, v11, v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->getNextProgram(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v16

    .line 933
    .local v16, "nextEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    if-eqz v16, :cond_1

    .line 934
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextDatatime:Landroid/widget/TextView;

    move-object/from16 v17, v0

    invoke-virtual/range {v16 .. v16}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeHHMMStr()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 935
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->nextProgramTitle:Landroid/widget/TextView;

    move-object/from16 v17, v0

    invoke-virtual/range {v16 .. v16}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v17 .. v18}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_3

    .line 945
    .end local v6    # "airTimeMilli":J
    .end local v11    # "currentEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .end local v12    # "epgProgramList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    .end local v16    # "nextEpgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_9
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->existsRadioLCN()Z

    move-result v17

    goto/16 :goto_4

    .line 946
    .restart local v4    # "LCNExists":Ljava/lang/Boolean;
    :cond_a
    const/16 v17, 0x8

    goto/16 :goto_5

    .line 950
    :cond_b
    const/16 v17, 0x1

    goto/16 :goto_6

    .line 954
    :cond_c
    const/16 v17, 0x0

    goto/16 :goto_7

    .line 956
    :cond_d
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->showHideButton:Landroid/widget/CheckBox;

    move-object/from16 v17, v0

    const/16 v18, 0x8

    invoke-virtual/range {v17 .. v18}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 957
    iget-object v0, v13, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter$ChannelListViewHolder;->reorderView:Landroid/widget/ImageView;

    move-object/from16 v17, v0

    const/16 v18, 0x8

    invoke-virtual/range {v17 .. v18}, Landroid/widget/ImageView;->setVisibility(I)V

    goto/16 :goto_8

    .line 965
    :cond_e
    const-string v17, "channel_listview_cell_background"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_9

    .line 968
    :cond_f
    const-string v17, "channel_listview_cell_background"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_9

    .line 971
    :cond_10
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getCurrentChannelListCheckIndex()I

    move-result v17

    move/from16 v0, p1

    move/from16 v1, v17

    if-ne v0, v1, :cond_12

    .line 972
    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedTabType()I

    move-result v17

    move-object/from16 v0, p0

    iget-object v0, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getSelectedPlayType()I

    move-result v18

    move/from16 v0, v17

    move/from16 v1, v18

    if-ne v0, v1, :cond_11

    .line 973
    const-string v17, "bg_list"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_9

    .line 975
    :cond_11
    const-string v17, "channel_listview_cell_background"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_9

    .line 979
    :cond_12
    const-string v17, "channel_listview_cell_background"

    invoke-static/range {v17 .. v17}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v17

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto/16 :goto_9

    .line 988
    :cond_13
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .local v5, "bg":Landroid/graphics/drawable/Drawable;
    if-eqz v5, :cond_2

    .line 989
    const/16 v17, 0xff

    move/from16 v0, v17

    invoke-virtual {v5, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto/16 :goto_a

    .line 992
    .end local v5    # "bg":Landroid/graphics/drawable/Drawable;
    :cond_14
    const/16 v17, 0x0

    goto/16 :goto_b

    .line 993
    :cond_15
    const/16 v17, 0x0

    goto/16 :goto_c
.end method

.method public isEnabled(I)Z
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 822
    const/4 v0, 0x1

    return v0
.end method

.method public setArrayList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 1046
    .local p1, "arrayList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    invoke-super {p0, p1}, Lkr/co/icube/baristar/listview/BNBaseAdapter;->setArrayList(Ljava/util/List;)V

    .line 1050
    return-void
.end method

.method public setSelectedChannel(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V
    .locals 4
    .param p1, "ch"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .prologue
    .line 810
    const/4 v1, 0x0

    .line 811
    .local v1, "pos":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->mArrayList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 818
    :goto_1
    return-void

    .line 811
    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 812
    .local v0, "channel":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 813
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$ChannelListAdapter;->setSelectedPosition(I)V

    goto :goto_1

    .line 816
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
