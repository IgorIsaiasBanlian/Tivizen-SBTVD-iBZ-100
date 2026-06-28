.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$1;
.super Ljava/lang/Object;
.source "SelectCountryFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->initLayout()V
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
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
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
    .line 94
    .local p1, "parent":Landroid/widget/AdapterView;, "Landroid/widget/AdapterView<*>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryActivity;->enableSubmitButton(Z)V

    .line 95
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/localization/SelectCountryFragment$DefaultListAdapter;->notifyDataSetChanged()V

    .line 96
    return-void
.end method
