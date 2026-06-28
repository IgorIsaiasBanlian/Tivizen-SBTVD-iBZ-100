.class Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;
.super Ljava/lang/Object;
.source "BNTabBarFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->addTab(Landroid/widget/TabHost$TabSpec;Lkr/co/icube/baristar/ui/BNFragment;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

.field private final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;->this$1:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    iput-object p2, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;->val$tag:Ljava/lang/String;

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 192
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;->this$1:Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;

    iget-object v1, p0, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager$2;->val$tag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lkr/co/icube/baristar/ui/BNTabBarFragment$TabManager;->onTabSelected(Ljava/lang/String;)V

    .line 193
    return-void
.end method
