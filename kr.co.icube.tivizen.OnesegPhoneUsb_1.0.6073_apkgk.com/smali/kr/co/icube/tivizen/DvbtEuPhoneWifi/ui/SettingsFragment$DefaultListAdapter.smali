.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;
.super Lkr/co/icube/baristar/listview/BNBaseAdapter;
.source "SettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "DefaultListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/baristar/listview/BNBaseAdapter",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Landroid/content/Context;I)V
    .locals 0
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "layout"    # I

    .prologue
    .line 246
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    .line 247
    invoke-direct {p0, p2, p3}, Lkr/co/icube/baristar/listview/BNBaseAdapter;-><init>(Landroid/content/Context;I)V

    .line 248
    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 254
    if-nez p2, :cond_0

    .line 255
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->mLayout:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, p3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 256
    new-instance v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;-><init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V

    .line 258
    .local v0, "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;>.ViewHolder;"
    const-string v2, "text_label"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    .line 259
    const-string v2, "subtext_label"

    invoke-static {v2}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    .line 261
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 266
    :goto_0
    invoke-virtual {p0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$DefaultListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    .line 268
    .local v1, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    iget-object v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 269
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->text:Landroid/widget/TextView;

    iget-boolean v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->enabled:Z

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 271
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    iget-object v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->subtitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    iget-object v2, v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->subtext:Landroid/widget/TextView;

    iget-boolean v3, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->enabled:Z

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 274
    return-object p2

    .line 263
    .end local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;>.ViewHolder;"
    .end local v1    # "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;

    .restart local v0    # "holder":Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;, "Lkr/co/icube/baristar/listview/BNBaseAdapter<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;>.ViewHolder;"
    goto :goto_0
.end method
