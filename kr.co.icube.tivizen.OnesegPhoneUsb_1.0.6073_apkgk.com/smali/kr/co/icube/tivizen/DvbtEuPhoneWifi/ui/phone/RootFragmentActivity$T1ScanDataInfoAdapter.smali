.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;
.super Landroid/widget/ArrayAdapter;
.source "RootFragmentActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "T1ScanDataInfoAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lcom/valups/brengine/scanlist/T1ScanDataInfo;",
        ">;"
    }
.end annotation


# instance fields
.field private lv:Landroid/widget/ListView;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p4, "lv"    # Landroid/widget/ListView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/scanlist/T1ScanDataInfo;",
            ">;",
            "Landroid/widget/ListView;",
            ")V"
        }
    .end annotation

    .prologue
    .line 2468
    .local p3, "list":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/scanlist/T1ScanDataInfo;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    .line 2469
    const-string v0, "listitem_searched_device"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p2, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 2471
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    .line 2472
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v8, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    .line 2476
    move-object v3, p2

    .line 2478
    .local v3, "v":Landroid/view/View;
    if-nez v3, :cond_0

    .line 2479
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const-string v7, "listitem_searched_device"

    invoke-static {v7}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v7, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 2480
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;

    invoke-direct {v0, p0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;)V

    .line 2481
    .local v0, "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;
    const v4, 0x1020014

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->name:Landroid/widget/TextView;

    .line 2482
    const v4, 0x1020015

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->ip:Landroid/widget/TextView;

    .line 2483
    const-string v4, "radio"

    invoke-static {v4}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioButton;

    iput-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->rb:Landroid/widget/RadioButton;

    .line 2485
    invoke-virtual {v3, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 2488
    .end local v0    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;
    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;

    .line 2490
    .restart local v0    # "holder":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/valups/brengine/scanlist/T1ScanDataInfo;

    .line 2491
    .local v2, "item":Lcom/valups/brengine/scanlist/T1ScanDataInfo;
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v4

    if-ne p1, v4, :cond_2

    move v1, v5

    .line 2493
    .local v1, "isChecked":Z
    :goto_0
    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->name:Landroid/widget/TextView;

    iget-object v7, v2, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mName:Ljava/lang/String;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2494
    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->ip:Landroid/widget/TextView;

    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v8, "msg_chm_channels"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v8

    new-array v5, v5, [Ljava/lang/Object;

    iget v9, v2, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mNumOfChannels:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v5, v6

    invoke-virtual {v7, v8, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->_(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2495
    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->rb:Landroid/widget/RadioButton;

    invoke-virtual {v4, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 2497
    invoke-virtual {v3}, Landroid/view/View;->isEnabled()Z

    move-result v4

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->isEnabled()Z

    move-result v5

    if-eq v4, v5, :cond_1

    .line 2498
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    invoke-virtual {v4}, Landroid/widget/ListView;->isEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 2499
    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->name:Landroid/widget/TextView;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->isEnabled()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2500
    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->ip:Landroid/widget/TextView;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->isEnabled()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2501
    iget-object v4, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter$Holder;->rb:Landroid/widget/RadioButton;

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$T1ScanDataInfoAdapter;->lv:Landroid/widget/ListView;

    invoke-virtual {v5}, Landroid/widget/ListView;->isEnabled()Z

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/RadioButton;->setEnabled(Z)V

    .line 2504
    :cond_1
    return-object v3

    .end local v1    # "isChecked":Z
    :cond_2
    move v1, v6

    .line 2491
    goto :goto_0
.end method
