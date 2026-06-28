.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;
.super Ljava/lang/Object;
.source "RootFragmentActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

.field private final synthetic val$info:Lcom/valups/brengine/TvnbAPInfo;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;Lcom/valups/brengine/TvnbAPInfo;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;->val$info:Lcom/valups/brengine/TvnbAPInfo;

    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 2123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0
    .param p1, "s"    # Landroid/text/Editable;

    .prologue
    .line 2138
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "count"    # I
    .param p4, "after"    # I

    .prologue
    .line 2134
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 4
    .param p1, "s"    # Ljava/lang/CharSequence;
    .param p2, "start"    # I
    .param p3, "before"    # I
    .param p4, "count"    # I

    .prologue
    .line 2127
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->getInstance()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;

    move-result-object v1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;->val$info:Lcom/valups/brengine/TvnbAPInfo;

    iget v3, v3, Lcom/valups/brengine/TvnbAPInfo;->Encryption:I

    invoke-virtual {v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity;->convertToEncType(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;

    move-result-object v2

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil;->validatePassword(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ENC_TYPE;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    move-result-object v0

    .line 2128
    .local v0, "error":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$16;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getSubmitButton()Landroid/widget/Button;

    move-result-object v2

    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;->OK:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HomeNetworkModeUtil$ERROR_TYPE;

    if-ne v0, v1, :cond_0

    const/4 v1, 0x1

    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 2129
    return-void

    .line 2128
    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method
