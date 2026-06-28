.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$12;
.super Ljava/lang/Object;
.source "ChannelListFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;->showChannelEditFailDlg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

.field private final synthetic val$themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$12;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$12;->val$themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    .line 656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 659
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/ChannelListFragment$12;->val$themeAlertDialog:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->dismiss()V

    .line 660
    return-void
.end method
