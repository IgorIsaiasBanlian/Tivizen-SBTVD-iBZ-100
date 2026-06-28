.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;
.super Landroid/os/Binder;
.source "TivizenService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TivizenServiceBinder"
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V
    .locals 0

    .prologue
    .line 36
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    return-void
.end method


# virtual methods
.method public getService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;
    .locals 1

    .prologue
    .line 38
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    return-object v0
.end method
