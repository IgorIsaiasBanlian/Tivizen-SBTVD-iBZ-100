.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;
.super Ljava/lang/Object;
.source "RootFragmentActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->popUpAutoChannelScanActivityProc()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

.field private final synthetic val$alertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;->val$alertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 1455
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 1458
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;->val$alertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 1459
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->setScanChannelActivityPopup(Z)V

    .line 1460
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$5;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->startPlayFromAndroidEvent()V

    .line 1461
    return-void
.end method
