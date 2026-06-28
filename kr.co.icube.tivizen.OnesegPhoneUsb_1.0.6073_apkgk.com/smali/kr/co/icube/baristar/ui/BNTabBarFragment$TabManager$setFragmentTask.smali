.class Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;
.super Landroid/os/AsyncTask;
.source "BNTabBarFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "setFragmentTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;


# direct methods
.method private constructor <init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;)V
    .locals 0

    .prologue
    .line 253
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;->this$1:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;)V
    .locals 0

    .prologue
    .line 253
    invoke-direct {p0, p1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;-><init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;)V

    return-void
.end method


# virtual methods
.method protected bridge varargs synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 1
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 1
    .param p1, "params"    # [Ljava/lang/Void;

    .prologue
    .line 257
    const/4 v0, 0x0

    return-object v0
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 1
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1
    .param p1, "result"    # Ljava/lang/Void;

    .prologue
    .line 263
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$setFragmentTask;->this$1:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    invoke-static {v0}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;)Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->executePendingTransactions()Z

    .line 264
    return-void
.end method
