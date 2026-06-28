.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "SelectCountryFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DefaultListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "DefaultListAdapter"


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;Landroid/content/Context;I)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 184
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    .line 185
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 186
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 193
    if-nez p2, :cond_1

    .line 194
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->mLayout:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 195
    new-instance v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 197
    .local v0, "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Ljava/lang/String;>.ViewHolder;"
    const-string v1, "text_label"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    .line 199
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 204
    :goto_0
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 205
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    :cond_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-static {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v1

    if-ne p1, v1, :cond_2

    .line 208
    const-string v1, "dlg_bg_list"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 213
    :goto_1
    return-object p2

    .line 201
    .end local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Ljava/lang/String;>.ViewHolder;"
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    .restart local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Ljava/lang/String;>.ViewHolder;"
    goto :goto_0

    .line 210
    :cond_2
    const-string v1, "channel_listview_cell_background"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getDrawable(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_1
.end method
