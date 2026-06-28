.class Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;
.super Ljava/lang/Object;
.source "MGOneSegBrzPlayerCallbacks.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;


# direct methods
.method constructor <init>(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 48
    :goto_0
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    return-void

    .line 49
    :cond_0
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    const-wide/16 v2, 0x3e8

    invoke-static {v0, v2, v3}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$0(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;J)V

    .line 51
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-static {v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$1(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-static {v0}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$1(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)I

    move-result v0

    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-static {v1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$2(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 54
    invoke-static {}, Lcom/mediagram/demuxplayer/MediagramNativePlayer;->updateEPG()V

    .line 55
    invoke-static {}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$3()V

    .line 57
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-static {v0, v4}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$4(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;I)V

    .line 58
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-static {v0, v4}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$5(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;I)V

    goto :goto_0

    .line 60
    :cond_1
    iget-object v0, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    iget-object v1, p0, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks$1;->this$0:Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;

    invoke-static {v1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$1(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;)I

    move-result v1

    invoke-static {v0, v1}, Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;->access$5(Lkr/co/icube/mgonesegbrzplayer/MGOneSegBrzPlayerCallbacks;I)V

    goto :goto_0
.end method
