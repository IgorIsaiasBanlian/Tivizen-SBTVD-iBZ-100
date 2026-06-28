.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager$1;
.super Ljava/lang/Object;
.source "ActivityToFinishListManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->CentralizedActivityFinish(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$actFinish:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;Landroid/app/Activity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager$1;->val$actFinish:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;

    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager$1;->val$act:Landroid/app/Activity;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    .line 98
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager;->access$0()Ljava/lang/String;

    move-result-object v0

    const-string v1, "$$$$ delete Activity - %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager$1;->val$actFinish:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/CentralizedActivityFinish;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/finish_activity/ActivityToFinishListManager$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 100
    return-void
.end method
