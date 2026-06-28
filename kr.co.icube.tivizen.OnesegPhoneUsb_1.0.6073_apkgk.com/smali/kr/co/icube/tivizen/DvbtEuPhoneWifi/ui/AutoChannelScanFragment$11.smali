.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$11;
.super Ljava/lang/Object;
.source "AutoChannelScanFragment.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;->openDialog(ILjava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

.field private final synthetic val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$11;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$11;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 803
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 816
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    .line 812
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    .line 806
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AutoChannelScanFragment$11;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 807
    return-void

    .line 806
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
