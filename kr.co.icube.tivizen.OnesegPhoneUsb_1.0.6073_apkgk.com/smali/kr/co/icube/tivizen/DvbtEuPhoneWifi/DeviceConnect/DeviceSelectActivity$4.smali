.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$4;
.super Ljava/lang/Object;
.source "DeviceSelectActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->initLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 154
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/DeviceConnect/DeviceSelectActivity$WiFiScanningFragment;->gotoRecordedFileListButtonClicked()V

    .line 164
    return-void
.end method
