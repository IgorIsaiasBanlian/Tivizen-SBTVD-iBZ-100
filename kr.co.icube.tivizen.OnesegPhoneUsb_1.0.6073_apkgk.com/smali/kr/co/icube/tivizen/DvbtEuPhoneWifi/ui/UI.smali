.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/UI;
.super Ljava/lang/Object;
.source "UI.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createThemeAlertDialog(Landroid/content/Context;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 12
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public static createThemeAlertDialog(Landroid/content/Context;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 16
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v1, "Theme.Dialog"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 17
    .local v0, "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    invoke-virtual {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 18
    return-object v0
.end method

.method public static setEditTextPassword(Landroid/widget/EditText;Z)V
    .locals 3
    .param p0, "et"    # Landroid/widget/EditText;
    .param p1, "toggle"    # Z

    .prologue
    .line 23
    invoke-virtual {p0}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v0

    .line 25
    .local v0, "pos":I
    if-eqz p1, :cond_1

    const/16 v2, 0x90

    :goto_0
    or-int/lit8 v1, v2, 0x1

    .line 26
    .local v1, "type":I
    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 28
    if-ltz v0, :cond_0

    .line 29
    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 31
    :cond_0
    return-void

    .line 25
    .end local v1    # "type":I
    :cond_1
    const/16 v2, 0x80

    goto :goto_0
.end method
