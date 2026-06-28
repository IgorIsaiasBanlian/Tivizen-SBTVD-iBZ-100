.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;
.super Landroid/widget/ArrayAdapter;
.source "DeviceSelectActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ScanResultAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Landroid/net/wifi/ScanResult;",
        ">;"
    }
.end annotation


# instance fields
.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field private listView:Landroid/widget/ListView;

.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p4, "listView"    # Landroid/widget/ListView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Landroid/net/wifi/ScanResult;",
            ">;",
            "Landroid/widget/ListView;",
            ")V"
        }
    .end annotation

    .prologue
    .line 479
    .local p3, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    .line 480
    const-string v0, "listitem_scanresult"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p2, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 481
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->list:Ljava/util/List;

    .line 482
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->listView:Landroid/widget/ListView;

    .line 483
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v7, 0x0

    .line 501
    move-object v6, p2

    .line 503
    .local v6, "v":Landroid/view/View;
    if-nez v6, :cond_0

    .line 504
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v9, "layout_inflater"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 505
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const-string v8, "listitem_scanresult"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v0, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 508
    .end local v0    # "inflater":Landroid/view/LayoutInflater;
    :cond_0
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/ScanResult;

    .line 509
    .local v2, "item":Landroid/net/wifi/ScanResult;
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->listView:Landroid/widget/ListView;

    invoke-virtual {v8}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v8

    if-ne v8, p1, :cond_1

    const/4 v1, 0x1

    .line 511
    .local v1, "isChecked":Z
    :goto_0
    const v8, 0x1020014

    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 512
    .local v4, "name":Landroid/widget/TextView;
    const-string v8, "lock"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 513
    .local v3, "lock":Landroid/widget/ImageView;
    const-string v8, "radio"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/RadioButton;

    .line 515
    .local v5, "radio":Landroid/widget/RadioButton;
    iget-object v8, v2, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->removeQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 516
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    move-result-object v8

    invoke-static {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;

    move-result-object v8

    iget-object v9, v2, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    invoke-virtual {v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/WifiUtil;->isSecure(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    :goto_1
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 517
    invoke-virtual {v5, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 519
    if-eqz v1, :cond_3

    const-string v7, "dlg_bg_list"

    :goto_2
    invoke-static {v7}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundResource(I)V

    .line 521
    return-object v6

    .end local v1    # "isChecked":Z
    .end local v3    # "lock":Landroid/widget/ImageView;
    .end local v4    # "name":Landroid/widget/TextView;
    .end local v5    # "radio":Landroid/widget/RadioButton;
    :cond_1
    move v1, v7

    .line 509
    goto :goto_0

    .line 516
    .restart local v1    # "isChecked":Z
    .restart local v3    # "lock":Landroid/widget/ImageView;
    .restart local v4    # "name":Landroid/widget/TextView;
    .restart local v5    # "radio":Landroid/widget/RadioButton;
    :cond_2
    const/16 v7, 0x8

    goto :goto_1

    .line 519
    :cond_3
    const-string v7, "channel_listview_cell_background"

    goto :goto_2
.end method

.method public setList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Landroid/net/wifi/ScanResult;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 486
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 487
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 496
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment$ScanResultAdapter;->notifyDataSetChanged()V

    .line 497
    return-void
.end method
