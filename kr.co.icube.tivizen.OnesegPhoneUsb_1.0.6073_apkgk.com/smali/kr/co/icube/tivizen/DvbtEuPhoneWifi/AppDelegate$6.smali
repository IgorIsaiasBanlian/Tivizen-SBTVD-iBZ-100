.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;
.super Ljava/lang/Object;
.source "AppDelegate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->retrieveEpgProgramListAll()Z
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
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 1624
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 1628
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1633
    .local v2, "id":J
    :try_start_0
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAirTimeMilli(Z)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_1

    .line 1650
    :cond_0
    :goto_0
    return-void

    .line 1637
    :cond_1
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_0

    .line 1641
    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$2(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 1642
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$6;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v5, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->retrieveEpgProgramList(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 1645
    .end local v0    # "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    :catch_0
    move-exception v1

    .line 1646
    .local v1, "e":Ljava/lang/Exception;
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->access$0()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "AAA: updateUIEpg Thread Error : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0
.end method
