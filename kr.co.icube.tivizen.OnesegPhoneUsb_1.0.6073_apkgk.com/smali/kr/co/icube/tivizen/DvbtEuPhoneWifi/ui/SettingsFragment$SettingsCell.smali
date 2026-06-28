.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;
.super Ljava/lang/Object;
.source "SettingsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SettingsCell"
.end annotation


# instance fields
.field public enabled:Z

.field public menuId:I

.field public subtitle:Ljava/lang/String;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "subtitle"    # Ljava/lang/String;
    .param p4, "menuId"    # I

    .prologue
    .line 234
    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 235
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 0
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "subtitle"    # Ljava/lang/String;
    .param p4, "menuId"    # I
    .param p5, "enabled"    # Z

    .prologue
    .line 236
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 237
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->title:Ljava/lang/String;

    .line 238
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->subtitle:Ljava/lang/String;

    .line 239
    iput p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->menuId:I

    .line 240
    iput-boolean p5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/SettingsFragment$SettingsCell;->enabled:Z

    .line 241
    return-void
.end method
