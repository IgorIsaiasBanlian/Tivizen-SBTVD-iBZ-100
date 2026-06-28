.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$2;
.super Ljava/lang/Object;
.source "ThemeProgressDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->initComponents()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)Landroid/view/View$OnClickListener;

    move-result-object v0

    if-nez v0, :cond_0

    .line 62
    :goto_0
    return-void

    .line 61
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$2;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)Landroid/view/View$OnClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_0
.end method
