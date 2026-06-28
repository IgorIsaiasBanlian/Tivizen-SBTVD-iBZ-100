.class public Lkr/co/icube/baristar/ui/BNActivity;
.super Landroid/app/Activity;
.source "BNActivity.java"


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 5
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 9
    const-string v0, "BNActivity"

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNActivity;->TAG:Ljava/lang/String;

    .line 5
    return-void
.end method


# virtual methods
.method public terminate()V
    .locals 1

    .prologue
    .line 12
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 13
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNActivity;->finish()V

    .line 14
    return-void
.end method
