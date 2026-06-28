.class public Lkr/co/icube/baristar/ui/BNFragment;
.super Landroid/support/v4/app/Fragment;
.source "BNFragment.java"


# static fields
.field public static final TAG:Ljava/lang/String;


# instance fields
.field public navigationFragment:Lkr/co/icube/baristar/ui/BNNavigationFragment;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 9
    const-class v0, Lkr/co/icube/baristar/ui/BNFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/baristar/ui/BNFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public reloadData()V
    .locals 0

    .prologue
    .line 16
    return-void
.end method
