.class public Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "BNBaseAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/listview/BNBaseAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field public accessoryView:Landroid/widget/ImageView;

.field public imageView:Landroid/widget/ImageView;

.field public subtext:Landroid/widget/TextView;

.field public text:Landroid/widget/TextView;

.field final synthetic this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;


# direct methods
.method public constructor <init>(Lkr/co/icube/baristar/listview/BNBaseAdapter;)V
    .locals 1

    .prologue
    .line 158
    iput-object p1, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->this$0:Lkr/co/icube/baristar/listview/BNBaseAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    const/4 v0, 0x0

    iput-object v0, p0, Lkr/co/icube/baristar/listview/BNBaseAdapter$ViewHolder;->accessoryView:Landroid/widget/ImageView;

    .line 158
    return-void
.end method
