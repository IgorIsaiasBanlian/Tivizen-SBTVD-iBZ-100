.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;
.super Ljava/lang/Object;
.source "SettingsFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->showPowerOffDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    .line 286
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 289
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$3(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lcom/valups/brengine/BREngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/valups/brengine/BREngine;->setRemotePowerOff()I

    .line 290
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->setResult(ILandroid/content/Intent;)V

    .line 291
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->finish()V

    .line 292
    return-void
.end method
