.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;
.super Ljava/lang/Object;
.source "EpgProgramListFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->registerUIActionHandler()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 10
    .param p1, "view"    # Landroid/widget/AbsListView;
    .param p2, "firstVisibleItem"    # I
    .param p3, "visibleItemCount"    # I
    .param p4, "totalItemCount"    # I

    .prologue
    const/4 v9, 0x2

    const/4 v8, 0x1

    const/4 v7, 0x0

    .line 151
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v3

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v3

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 152
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$4(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    move-result-object v3

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getEpgProgramList()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    move-result-object v3

    invoke-virtual {v3, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v3

    invoke-virtual {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v1

    .line 154
    .local v1, "date":Ljava/util/Date;
    invoke-virtual {v1}, Ljava/util/Date;->getDate()I

    move-result v3

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$5(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)I

    move-result v4

    if-eq v3, v4, :cond_0

    .line 155
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 156
    .local v0, "calendar":Ljava/util/Calendar;
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 158
    const-string v3, "%s %s | %s"

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$6(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v9}, Ljava/util/Calendar;->get(I)I

    move-result v6

    aget-object v5, v5, v6

    aput-object v5, v4, v8

    .line 159
    iget-object v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v5}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$7(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x7

    invoke-virtual {v0, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    aput-object v5, v4, v9

    .line 158
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 160
    .local v2, "dateString":Ljava/lang/String;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$8(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 162
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-virtual {v1}, Ljava/util/Date;->getDate()I

    move-result v4

    invoke-static {v3, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$9(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;I)V

    .line 165
    .end local v0    # "calendar":Ljava/util/Calendar;
    .end local v2    # "dateString":Ljava/lang/String;
    :cond_0
    if-nez p2, :cond_2

    .line 166
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/ImageButton;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 170
    .end local v1    # "date":Ljava/util/Date;
    :cond_1
    :goto_0
    return-void

    .line 168
    .restart local v1    # "date":Ljava/util/Date;
    :cond_2
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment$3;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;

    invoke-static {v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;->access$10(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/EpgProgramListFragment;)Landroid/widget/ImageButton;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/widget/ImageButton;->setEnabled(Z)V

    goto :goto_0
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0
    .param p1, "view"    # Landroid/widget/AbsListView;
    .param p2, "scrollState"    # I

    .prologue
    .line 147
    return-void
.end method
