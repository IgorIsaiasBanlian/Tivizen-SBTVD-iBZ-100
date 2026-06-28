.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDeviceAdapter;
.super Landroid/widget/ArrayAdapter;
.source "PrepareWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SearchedDeviceAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;",
        ">;"
    }
.end annotation


# instance fields
.field private listView:Landroid/widget/ListView;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p4, "listView"    # Landroid/widget/ListView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;",
            ">;",
            "Landroid/widget/ListView;",
            ")V"
        }
    .end annotation

    .prologue
    .line 1496
    .local p3, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDeviceAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    .line 1497
    const-string v0, "listitem_searched_device"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p2, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 1498
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDeviceAdapter;->listView:Landroid/widget/ListView;

    .line 1499
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 11
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 1504
    move-object v5, p2

    .line 1506
    .local v5, "v":Landroid/view/View;
    if-nez v5, :cond_0

    .line 1507
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDeviceAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;

    invoke-virtual {v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v8

    const-string v9, "listitem_searched_device"

    invoke-static {v9}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    .line 1510
    :cond_0
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDeviceAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;

    .line 1511
    .local v2, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;
    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDeviceAdapter;->listView:Landroid/widget/ListView;

    invoke-virtual {v8}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v8

    if-ne p1, v8, :cond_1

    move v1, v6

    .line 1513
    .local v1, "isChecked":Z
    :goto_0
    const v8, 0x1020014

    invoke-virtual {v5, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1514
    .local v3, "name":Landroid/widget/TextView;
    const v8, 0x1020015

    invoke-virtual {v5, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1515
    .local v0, "ip":Landroid/widget/TextView;
    const-string v8, "radio"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioButton;

    .line 1517
    .local v4, "rb":Landroid/widget/RadioButton;
    iget-object v8, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->name:Ljava/lang/String;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1518
    const-string v8, "(%s)"

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v9, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/PrepareWifiActivity$SearchedDevice;->ipAddr:Ljava/lang/String;

    aput-object v9, v6, v7

    invoke-static {v8, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1519
    invoke-virtual {v4, v1}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 1521
    if-eqz v1, :cond_2

    const-string v6, "dlg_bg_list"

    :goto_1
    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 1523
    return-object v5

    .end local v0    # "ip":Landroid/widget/TextView;
    .end local v1    # "isChecked":Z
    .end local v3    # "name":Landroid/widget/TextView;
    .end local v4    # "rb":Landroid/widget/RadioButton;
    :cond_1
    move v1, v7

    .line 1511
    goto :goto_0

    .line 1521
    .restart local v0    # "ip":Landroid/widget/TextView;
    .restart local v1    # "isChecked":Z
    .restart local v3    # "name":Landroid/widget/TextView;
    .restart local v4    # "rb":Landroid/widget/RadioButton;
    :cond_2
    const-string v6, "channel_listview_cell_background"

    goto :goto_1
.end method
