.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;
.super Ljava/lang/Object;
.source "RootFragmentActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private final synthetic val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field private final synthetic val$list:Lcom/valups/brengine/TvnbAPList;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Lcom/valups/brengine/TvnbAPList;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->val$list:Lcom/valups/brengine/TvnbAPList;

    .line 2080
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v7, 0x2

    const/4 v9, 0x0

    const/4 v8, 0x1

    .line 2084
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const v4, 0x102000a

    invoke-virtual {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    .line 2085
    .local v1, "lv":Landroid/widget/ListView;
    invoke-virtual {v1}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v2

    .line 2086
    .local v2, "p":I
    const-string v3, "DEBUG"

    const-string v4, "checked position: %d"

    new-array v5, v8, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v9

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2087
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->val$list:Lcom/valups/brengine/TvnbAPList;

    iget-object v3, v3, Lcom/valups/brengine/TvnbAPList;->apInfoList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/brengine/TvnbAPInfo;

    .line 2088
    .local v0, "info":Lcom/valups/brengine/TvnbAPInfo;
    const-string v3, "DEBUG"

    const-string v4, "ssid:%s, encryption:%d, type:%d"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, v0, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    aput-object v6, v5, v9

    iget v6, v0, Lcom/valups/brengine/TvnbAPInfo;->Encryption:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v8

    iget v6, v0, Lcom/valups/brengine/TvnbAPInfo;->Type:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2089
    iget v3, v0, Lcom/valups/brengine/TvnbAPInfo;->Encryption:I

    if-eqz v3, :cond_0

    .line 2090
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v3, v7, v8, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V

    .line 2099
    :goto_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 2100
    return-void

    .line 2092
    :cond_0
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    sget-object v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;->LOCF:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;

    iget-object v5, v0, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iget v7, v0, Lcom/valups/brengine/TvnbAPInfo;->Encryption:I

    invoke-virtual {v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->convertToEncType(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->changemode(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$MODE;Ljava/lang/String;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2093
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const/4 v4, 0x4

    invoke-virtual {v3, v4, v8, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->openDialog(IZLjava/lang/Object;)V

    goto :goto_0

    .line 2096
    :cond_1
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$14;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    const-string v4, "Error : failed to change mode..."

    invoke-virtual {v3, v4, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->toast(Ljava/lang/CharSequence;I)V

    goto :goto_0
.end method
