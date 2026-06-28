.class Lkr/co/icube/baristar/ui/BNPrepareActivity$1;
.super Ljava/lang/Thread;
.source "BNPrepareActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/baristar/ui/BNPrepareActivity;->showSplashView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;


# direct methods
.method constructor <init>(Lkr/co/icube/baristar/ui/BNPrepareActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    .line 23
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 30
    const/4 v0, 0x0

    .line 31
    .local v0, "waited":I
    :cond_0
    :goto_0
    :try_start_0
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    iget-boolean v1, v1, Lkr/co/icube/baristar/ui/BNPrepareActivity;->active:Z

    if-eqz v1, :cond_1

    int-to-long v2, v0

    sget-wide v4, Lkr/co/icube/baristar/ui/BNPrepareActivity;->splashTime:J
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v1, v2, v4

    if-ltz v1, :cond_2

    .line 46
    :cond_1
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->preparingDone()V

    .line 48
    :goto_1
    return-void

    .line 33
    :cond_2
    const-wide/16 v2, 0x64

    :try_start_1
    invoke-static {v2, v3}, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->sleep(J)V

    .line 34
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    iget-boolean v1, v1, Lkr/co/icube/baristar/ui/BNPrepareActivity;->active:Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    .line 36
    add-int/lit8 v0, v0, 0x64

    goto :goto_0

    .line 40
    :catch_0
    move-exception v1

    .line 46
    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->preparingDone()V

    goto :goto_1

    .line 45
    :catchall_0
    move-exception v1

    .line 46
    iget-object v2, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;->this$0:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    invoke-virtual {v2}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->preparingDone()V

    .line 47
    throw v1
.end method
