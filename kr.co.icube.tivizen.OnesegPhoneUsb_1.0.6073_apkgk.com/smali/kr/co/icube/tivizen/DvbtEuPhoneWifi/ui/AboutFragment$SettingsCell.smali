.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;
.super Ljava/lang/Object;
.source "AboutFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "SettingsCell"
.end annotation


# instance fields
.field public subtitle:Ljava/lang/String;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;)V
    .locals 0

    .prologue
    .line 148
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "subtitle"    # Ljava/lang/String;

    .prologue
    .line 150
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;->title:Ljava/lang/String;

    .line 152
    iput-object p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/AboutFragment$SettingsCell;->subtitle:Ljava/lang/String;

    .line 153
    return-void
.end method
