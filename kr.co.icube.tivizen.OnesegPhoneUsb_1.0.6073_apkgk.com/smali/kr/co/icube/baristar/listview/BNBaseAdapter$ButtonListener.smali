.class public final Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;
.super Ljava/lang/Object;
.source "BNBaseAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/listview/BNBaseAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "ButtonListener"
.end annotation


# instance fields
.field public mAdapter:Landroid/widget/BaseAdapter;

.field final synthetic this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;


# direct methods
.method public constructor <init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;Landroid/widget/BaseAdapter;)V
    .locals 0
    .param p2, "adapter"    # Landroid/widget/BaseAdapter;

    .prologue
    .line 165
    iput-object p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;->this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    iput-object p2, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ButtonListener;->mAdapter:Landroid/widget/BaseAdapter;

    .line 168
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 180
    return-void
.end method
