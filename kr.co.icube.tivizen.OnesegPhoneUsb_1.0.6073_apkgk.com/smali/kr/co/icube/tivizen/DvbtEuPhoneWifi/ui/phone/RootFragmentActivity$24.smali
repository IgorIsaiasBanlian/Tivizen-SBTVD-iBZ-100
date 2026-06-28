.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;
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

.field private final synthetic val$group:Landroid/widget/RadioGroup;

.field private final synthetic val$list:Ljava/util/List;

.field private final synthetic val$lv:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Landroid/widget/RadioGroup;Landroid/widget/ListView;Ljava/util/List;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$group:Landroid/widget/RadioGroup;

    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$lv:Landroid/widget/ListView;

    iput-object p5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$list:Ljava/util/List;

    .line 2288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 12
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v11, 0x1

    const/4 v10, 0x0

    .line 2291
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 2293
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$group:Landroid/widget/RadioGroup;

    invoke-virtual {v7}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v3

    .line 2294
    .local v3, "id":I
    packed-switch v3, :pswitch_data_0

    .line 2335
    :cond_0
    :goto_0
    return-void

    .line 2296
    :pswitch_0
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpSelectCountryActivity()V

    goto :goto_0

    .line 2300
    :pswitch_1
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$lv:Landroid/widget/ListView;

    invoke-virtual {v7}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v5

    .line 2302
    .local v5, "position":I
    if-lez v5, :cond_0

    .line 2303
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$list:Ljava/util/List;

    iget-object v8, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->val$lv:Landroid/widget/ListView;

    invoke-virtual {v8}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v8

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/valups/brengine/scanlist/T1ScanDataInfo;

    iget v6, v7, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mID:I

    .line 2304
    .local v6, "scanId":I
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lcom/valups/brengine/BREngine;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/valups/brengine/BREngine;->selectScan(I)Z

    .line 2305
    new-instance v4, Lcom/valups/brengine/scanlist/T1ScanDataInfo;

    invoke-direct {v4}, Lcom/valups/brengine/scanlist/T1ScanDataInfo;-><init>()V

    .line 2306
    .local v4, "info":Lcom/valups/brengine/scanlist/T1ScanDataInfo;
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lcom/valups/brengine/BREngine;

    move-result-object v7

    invoke-virtual {v7, v6, v4}, Lcom/valups/brengine/BREngine;->getScanData(ILcom/valups/brengine/scanlist/T1ScanDataInfo;)Z

    .line 2307
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->getCharacterSetManager(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;

    move-result-object v0

    .line 2308
    .local v0, "cm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;
    iget-object v7, v4, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mLangCode:[C

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/StringUtil;->smartString([C)Ljava/lang/String;

    move-result-object v1

    .line 2318
    .local v1, "code":Ljava/lang/String;
    const-string v7, "DEBUG"

    const-string v8, "Load lang code: %s"

    new-array v9, v11, [Ljava/lang/Object;

    aput-object v1, v9, v10

    invoke-static {v7, v8, v9}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 2319
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v7

    invoke-virtual {v7, v1, v10}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setSelectedCountryCode(Ljava/lang/String;Z)V

    .line 2320
    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/ChracterSetManager;->setCharacterSetByCountry(Ljava/lang/String;)V

    .line 2323
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isEpgBack()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 2324
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$11(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;

    move-result-object v7

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/MainFragment;->getSelectedFragment()Landroid/support/v4/app/Fragment;

    move-result-object v2

    check-cast v2, Lkr/co/icube/baristar/ui/BNFragment;

    .line 2325
    .local v2, "frag":Lkr/co/icube/baristar/ui/BNFragment;
    iget-object v7, v2, Lkr/co/icube/baristar/ui/BNFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v7, v11}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->popFragment(Z)V

    goto :goto_0

    .line 2329
    .end local v2    # "frag":Lkr/co/icube/baristar/ui/BNFragment;
    :cond_1
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->refreshChannelList()V

    .line 2330
    iget-object v7, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$24;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startPlayFromAndroidEvent()V

    goto/16 :goto_0

    .line 2294
    nop

    :pswitch_data_0
    .packed-switch 0x1020019
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
