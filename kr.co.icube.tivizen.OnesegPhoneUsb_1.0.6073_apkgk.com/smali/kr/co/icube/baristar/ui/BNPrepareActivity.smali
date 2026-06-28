.class public Lkr/co/icube/baristar/ui/BNPrepareActivity;
.super Lkr/co/icube/baristar/ui/BNActivity;
.source "BNPrepareActivity.java"


# static fields
.field protected static splashTime:J


# instance fields
.field private final TAG:Ljava/lang/String;

.field protected active:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 12
    const-wide/16 v0, 0x7d0

    sput-wide v0, Lkr/co/icube/baristar/ui/BNPrepareActivity;->splashTime:J

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 5
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNActivity;-><init>()V

    .line 9
    const-class v0, Lkr/co/icube/baristar/ui/BNPrepareActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity;->TAG:Ljava/lang/String;

    .line 13
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/baristar/ui/BNPrepareActivity;->active:Z

    .line 5
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 18
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNActivity;->onCreate(Landroid/os/Bundle;)V

    .line 19
    return-void
.end method

.method public preparingDone()V
    .locals 0

    .prologue
    .line 56
    return-void
.end method

.method public preparingFailed()V
    .locals 0

    .prologue
    .line 61
    return-void
.end method

.method public showSplashView()V
    .locals 1

    .prologue
    .line 23
    new-instance v0, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;

    invoke-direct {v0, p0}, Lkr/co/icube/baristar/ui/BNPrepareActivity$1;-><init>(Lkr/co/icube/baristar/ui/BNPrepareActivity;)V

    .line 50
    .local v0, "splashTread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 51
    return-void
.end method
