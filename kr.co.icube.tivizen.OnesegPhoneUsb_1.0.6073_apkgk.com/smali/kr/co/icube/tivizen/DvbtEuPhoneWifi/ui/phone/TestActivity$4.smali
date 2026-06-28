.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;
.super Ljava/lang/Object;
.source "TestActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->openDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

.field private final synthetic val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

.field private final synthetic val$pw:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Landroid/widget/EditText;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->val$pw:Landroid/widget/EditText;

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 165
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->val$dlg:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 167
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->val$pw:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getEditableText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    .line 169
    .local v1, "path":Ljava/lang/String;
    :try_start_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->copy(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    :goto_0
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;

    invoke-static {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->forceMediaScanToPhone(Landroid/content/Context;)V

    .line 175
    return-void

    .line 170
    :catch_0
    move-exception v0

    .line 171
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method
