.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "AutoChannelScanFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ChannelListAdapter"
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
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;Landroid/content/Context;I)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 744
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    .line 745
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 746
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 753
    if-nez p2, :cond_0

    .line 754
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->mLayout:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 755
    new-instance v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 757
    .local v0, "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>.ViewHolder;"
    const-string v1, "text_label"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    .line 758
    const-string v1, "subtext_label"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    .line 760
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 765
    :goto_0
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter;->getUnitMode()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;

    move-result-object v1

    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;->DVBT:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/brengine/BREngineAdapter$UNIT_MODE;

    if-eq v1, v2, :cond_1

    .line 766
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getLogicalChannelNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 775
    :goto_1
    return-object p2

    .line 762
    .end local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>.ViewHolder;"
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    .restart local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>.ViewHolder;"
    goto :goto_0

    .line 768
    :cond_1
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 769
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$ChannelListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->isAudioOnly()Z

    move-result v1

    if-nez v1, :cond_2

    .line 770
    iget-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    const-string v2, "TV"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 772
    :cond_2
    iget-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    const-string v2, "Radio"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1
.end method
