.class public Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;
.super Ljava/lang/Object;
.source "BNNavigationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/ui/BNNavigationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NavigationGroup"
.end annotation


# instance fields
.field protected stack:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Lkr/co/icube/baristar/ui/BNFragment;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lkr/co/icube/baristar/ui/BNNavigationFragment;


# direct methods
.method public constructor <init>(Lkr/co/icube/baristar/ui/BNNavigationFragment;)V
    .locals 1

    .prologue
    .line 142
    iput-object p1, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->this$0:Lkr/co/icube/baristar/ui/BNNavigationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->stack:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addFragment(Lkr/co/icube/baristar/ui/BNFragment;)V
    .locals 1
    .param p1, "frag"    # Lkr/co/icube/baristar/ui/BNFragment;

    .prologue
    .line 148
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    return-void
.end method

.method public getFragment(I)Lkr/co/icube/baristar/ui/BNFragment;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 171
    if-ltz p1, :cond_0

    .line 172
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/ui/BNFragment;

    .line 174
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getLastFragment()Lkr/co/icube/baristar/ui/BNFragment;
    .locals 2

    .prologue
    .line 163
    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v0

    if-ltz v0, :cond_0

    .line 164
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->stack:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/baristar/ui/BNFragment;

    .line 166
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getLevel()I
    .locals 1

    .prologue
    .line 158
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->stack:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public removeLastFragment()V
    .locals 2

    .prologue
    .line 153
    iget-object v0, p0, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->stack:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lkr/co/icube/baristar/ui/BNNavigationFragment$NavigationGroup;->getLevel()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 154
    return-void
.end method
