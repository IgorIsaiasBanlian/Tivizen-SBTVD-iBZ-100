.class public final Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;
.super Ljava/lang/Object;
.source "BNTabBarFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TabInfo"
.end annotation


# instance fields
.field private final args:Landroid/os/Bundle;

.field private final clss:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private fragment:Landroid/support/v4/app/Fragment;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 0
    .param p1, "_tag"    # Ljava/lang/String;
    .param p3, "_args"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .prologue
    .line 89
    .local p2, "_class":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->tag:Ljava/lang/String;

    .line 92
    iput-object p2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->clss:Ljava/lang/Class;

    .line 93
    iput-object p3, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->args:Landroid/os/Bundle;

    .line 94
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;Landroid/support/v4/app/Fragment;)V
    .locals 0

    .prologue
    .line 87
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->fragment:Landroid/support/v4/app/Fragment;

    return-void
.end method

.method static synthetic access$1(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/support/v4/app/Fragment;
    .locals 1

    .prologue
    .line 87
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->fragment:Landroid/support/v4/app/Fragment;

    return-object v0
.end method

.method static synthetic access$2(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 84
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->tag:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Ljava/lang/Class;
    .locals 1

    .prologue
    .line 85
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->clss:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic access$4(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;)Landroid/os/Bundle;
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$TabInfo;->args:Landroid/os/Bundle;

    return-object v0
.end method
