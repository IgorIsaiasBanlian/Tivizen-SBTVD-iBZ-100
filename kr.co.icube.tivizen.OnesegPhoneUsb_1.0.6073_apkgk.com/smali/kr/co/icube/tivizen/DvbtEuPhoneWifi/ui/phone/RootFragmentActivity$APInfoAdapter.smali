.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;
.super Landroid/widget/ArrayAdapter;
.source "RootFragmentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "APInfoAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/valups/brengine/TvnbAPInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private listView:Landroid/widget/ListView;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p4, "listView"    # Landroid/widget/ListView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/TvnbAPInfo;",
            ">;",
            "Landroid/widget/ListView;",
            ")V"
        }
    .end annotation

    .prologue
    .line 2380
    .local p3, "list":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/TvnbAPInfo;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 2381
    const-string v0, "listitem_ap"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p2, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 2383
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->listView:Landroid/widget/ListView;

    .line 2384
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v5, 0x0

    .line 2402
    move-object v3, p2

    .line 2403
    .local v3, "v":Landroid/view/View;
    if-nez v3, :cond_0

    .line 2404
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v6, "listitem_ap"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 2405
    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;)V

    .line 2406
    .local v1, "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;
    const-string v4, "ssid"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->ssid:Landroid/widget/TextView;

    .line 2407
    const-string v4, "lock"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    iput-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->lock:Landroid/widget/ImageView;

    .line 2408
    const-string v4, "radio"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioButton;

    iput-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->radio:Landroid/widget/RadioButton;

    .line 2409
    invoke-virtual {v3, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 2412
    .end local v1    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;
    :cond_0
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/valups/brengine/TvnbAPInfo;

    .line 2413
    .local v2, "item":Lcom/valups/brengine/TvnbAPInfo;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->listView:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v4

    if-ne v4, p1, :cond_3

    const/4 v0, 0x1

    .line 2415
    .local v0, "checked":Z
    :goto_0
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;

    .line 2417
    .restart local v1    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;
    iget-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->ssid:Landroid/widget/TextView;

    iget-object v6, v2, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2418
    iget-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->lock:Landroid/widget/ImageView;

    iget v6, v2, Lcom/valups/brengine/TvnbAPInfo;->Encryption:I

    if-nez v6, :cond_1

    const/16 v5, 0x8

    :cond_1
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2420
    iget-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->radio:Landroid/widget/RadioButton;

    invoke-virtual {v4}, Landroid/widget/RadioButton;->isChecked()Z

    move-result v4

    if-eq v4, v0, :cond_2

    .line 2421
    iget-object v4, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;->radio:Landroid/widget/RadioButton;

    invoke-virtual {v4, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 2423
    :cond_2
    if-eqz v0, :cond_4

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;

    move-result-object v4

    iget v4, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;->resDrawableDlgBgList:I

    :goto_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundResource(I)V

    .line 2425
    return-object v3

    .end local v0    # "checked":Z
    .end local v1    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;
    :cond_3
    move v0, v5

    .line 2413
    goto :goto_0

    .line 2423
    .restart local v0    # "checked":Z
    .restart local v1    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter$Holder;
    :cond_4
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$APInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;

    move-result-object v4

    iget v4, v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$ResourceIDCache;->resDrawableChannelListviewCellBackground:I

    goto :goto_1
.end method

.method public notifyDataSetChanged()V
    .locals 0

    .prologue
    .line 2395
    invoke-super {p0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 2396
    return-void
.end method
