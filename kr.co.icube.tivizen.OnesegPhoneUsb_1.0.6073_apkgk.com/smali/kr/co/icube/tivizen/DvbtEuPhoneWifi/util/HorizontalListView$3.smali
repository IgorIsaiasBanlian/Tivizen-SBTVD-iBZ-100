.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$3;
.super Ljava/lang/Object;
.source "HorizontalListView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->onLayout(ZIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 166
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/HorizontalListView;->requestLayout()V

    .line 167
    return-void
.end method
