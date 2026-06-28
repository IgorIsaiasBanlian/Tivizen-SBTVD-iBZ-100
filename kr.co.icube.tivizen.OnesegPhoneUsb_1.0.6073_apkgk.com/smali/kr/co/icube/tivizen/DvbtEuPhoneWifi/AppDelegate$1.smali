.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$1;
.super Ljava/lang/Object;
.source "AppDelegate.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 441
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 5
    .param p1, "className"    # Landroid/content/ComponentName;
    .param p2, "service"    # Landroid/os/IBinder;

    .prologue
    const/4 v4, 0x0

    .line 443
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 444
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    check-cast p2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;

    .end local p2    # "service":Landroid/os/IBinder;
    invoke-virtual {p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService$TivizenServiceBinder;->getService()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;

    move-result-object v1

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V

    .line 445
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 5
    .param p1, "className"    # Landroid/content/ComponentName;

    .prologue
    const/4 v4, 0x0

    .line 448
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[%s]"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 449
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$1;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/TivizenService;)V

    .line 450
    return-void
.end method
