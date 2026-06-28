.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$3;
.super Ljava/lang/Object;
.source "SelectCountryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->initLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanChannelActivityPopup(Z)V

    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->finish()V

    .line 100
    return-void
.end method
