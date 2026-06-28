.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$2;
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 89
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->submitButtonClicked()V

    .line 90
    return-void
.end method
