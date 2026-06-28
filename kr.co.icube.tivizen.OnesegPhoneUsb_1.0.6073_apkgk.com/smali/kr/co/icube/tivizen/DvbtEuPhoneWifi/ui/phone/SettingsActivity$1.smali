.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 121
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/SettingsActivity;->onBackPressed()V

    .line 122
    return-void
.end method
