.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;
.super Ljava/lang/Object;
.source "SettingsFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4
    .param p2, "view"    # Landroid/view/View;
    .param p3, "position"    # I
    .param p4, "id"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    const/4 v3, 0x1

    .line 106
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt p3, v2, :cond_1

    .line 152
    :cond_0
    :goto_0
    return-void

    .line 109
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->listData:Ljava/util/List;

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;

    .line 110
    .local v1, "item":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
    iget-boolean v2, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->enabled:Z

    if-eqz v2, :cond_0

    .line 112
    iget v2, v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->menuId:I

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 115
    :pswitch_1
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;-><init>()V

    .line 116
    .local v0, "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v0, v3}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    goto :goto_0

    .line 120
    .end local v0    # "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoRotateFragment;
    :pswitch_2
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->isIplugDevice()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 121
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)V

    goto :goto_0

    .line 123
    :cond_2
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;-><init>()V

    .line 124
    .local v0, "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v0, v3}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    goto :goto_0

    .line 129
    .end local v0    # "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoSleepFragment;
    :pswitch_3
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;-><init>()V

    .line 130
    .local v0, "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v0, v3}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    goto :goto_0

    .line 135
    .end local v0    # "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UsbModeFragment;
    :pswitch_4
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    move-result-object v2

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->setResult(I)V

    .line 136
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    move-result-object v2

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->finish()V

    goto :goto_0

    .line 141
    :pswitch_5
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;-><init>()V

    .line 142
    .local v0, "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v0, v3}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    goto :goto_0

    .line 147
    .end local v0    # "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/BackgroundPlayModeFragment;
    :pswitch_6
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;-><init>()V

    .line 148
    .local v0, "frag":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    iget-object v2, v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-virtual {v2, v0, v3}, Lkr/co/icube/baristar/ui/BNNavigationFragment;->pushFragment(Lkr/co/icube/baristar/ui/BNFragment;Z)V

    goto :goto_0

    .line 112
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method
