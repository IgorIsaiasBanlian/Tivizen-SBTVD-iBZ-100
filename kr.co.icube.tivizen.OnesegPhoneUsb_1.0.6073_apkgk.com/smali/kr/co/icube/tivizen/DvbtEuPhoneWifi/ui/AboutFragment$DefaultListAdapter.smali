.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "AboutFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "DefaultListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;Landroid/content/Context;I)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 158
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    .line 159
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 160
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    const/4 v3, 0x0

    .line 167
    if-nez p2, :cond_0

    .line 168
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->mLayout:I

    invoke-virtual {v1, v2, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 169
    new-instance v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 171
    .local v0, "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;>.ViewHolder;"
    const-string v1, "text_label"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    .line 172
    const-string v1, "subtext_label"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    .line 174
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 179
    :goto_0
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;

    iget-object v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;->title:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$DefaultListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;

    iget-object v1, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;->subtitle:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    iget-object v1, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 183
    invoke-virtual {p2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    .line 185
    return-object p2

    .line 176
    .end local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;>.ViewHolder;"
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    .restart local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;>.ViewHolder;"
    goto :goto_0
.end method
