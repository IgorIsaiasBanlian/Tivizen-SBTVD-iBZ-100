.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;
.super Landroid/widget/ArrayAdapter;
.source "TestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TestAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private listView:Landroid/widget/ListView;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V
    .locals 1
    .param p2, "context"    # Landroid/content/Context;
    .param p4, "listView"    # Landroid/widget/ListView;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/widget/ListView;",
            ")V"
        }
    .end annotation

    .prologue
    .line 234
    .local p3, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

    .line 235
    const-string v0, "listitem_ap"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, p2, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 236
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->context:Landroid/content/Context;

    .line 237
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->list:Ljava/util/List;

    .line 238
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->listView:Landroid/widget/ListView;

    .line 239
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 10
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v6, 0x0

    .line 244
    move-object v5, p2

    .line 245
    .local v5, "v":Landroid/view/View;
    if-nez v5, :cond_0

    .line 246
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    const-string v8, "listitem_ap"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    .line 249
    :cond_0
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 251
    .local v1, "item":Ljava/lang/String;
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;->listView:Landroid/widget/ListView;

    invoke-virtual {v7}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v7

    if-ne v7, p1, :cond_1

    const/4 v0, 0x1

    .line 253
    .local v0, "checked":Z
    :goto_0
    const-string v7, "ssid"

    invoke-static {v7}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 254
    .local v4, "tv":Landroid/widget/TextView;
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    const-string v7, "lock"

    invoke-static {v7}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 256
    .local v2, "iv":Landroid/widget/ImageView;
    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 257
    const-string v6, "radio"

    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RadioButton;

    .line 258
    .local v3, "rb":Landroid/widget/RadioButton;
    invoke-virtual {v3, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 260
    if-eqz v0, :cond_2

    const-string v6, "dlg_bg_list"

    :goto_1
    invoke-static {v6}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackgroundResource(I)V

    .line 262
    return-object v5

    .end local v0    # "checked":Z
    .end local v2    # "iv":Landroid/widget/ImageView;
    .end local v3    # "rb":Landroid/widget/RadioButton;
    .end local v4    # "tv":Landroid/widget/TextView;
    :cond_1
    move v0, v6

    .line 251
    goto :goto_0

    .line 260
    .restart local v0    # "checked":Z
    .restart local v2    # "iv":Landroid/widget/ImageView;
    .restart local v3    # "rb":Landroid/widget/RadioButton;
    .restart local v4    # "tv":Landroid/widget/TextView;
    :cond_2
    const-string v6, "channel_listview_cell_background"

    goto :goto_1
.end method
