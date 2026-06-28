.class public Lkr/co/icube/baristar/ui/BNFragmentActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "BNFragmentActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BRFragmnetActivity"


# instance fields
.field private visible:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 13
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    .line 15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/baristar/ui/BNFragmentActivity;->visible:Z

    .line 13
    return-void
.end method


# virtual methods
.method public _(I)Ljava/lang/String;
    .locals 1
    .param p1, "resId"    # I

    .prologue
    .line 57
    invoke-virtual {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public varargs _(I[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1
    .param p1, "resId"    # I
    .param p2, "args"    # [Ljava/lang/Object;

    .prologue
    .line 68
    invoke-virtual {p0, p1, p2}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public _(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "resName"    # Ljava/lang/String;

    .prologue
    .line 47
    invoke-static {p1}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isScreenNotVisible()Z
    .locals 1

    .prologue
    .line 37
    iget-boolean v0, p0, Lkr/co/icube/baristar/ui/BNFragmentActivity;->visible:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 31
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onPause()V

    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/baristar/ui/BNFragmentActivity;->visible:Z

    .line 33
    return-void
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 24
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onResume()V

    .line 25
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkr/co/icube/baristar/ui/BNFragmentActivity;->visible:Z

    .line 26
    return-void
.end method

.method public terminate()V
    .locals 1

    .prologue
    .line 72
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 73
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->finish()V

    .line 74
    return-void
.end method
