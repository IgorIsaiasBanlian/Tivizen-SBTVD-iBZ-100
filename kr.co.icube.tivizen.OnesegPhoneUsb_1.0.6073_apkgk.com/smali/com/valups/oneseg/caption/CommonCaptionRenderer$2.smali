.class Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;
.super Ljava/lang/Object;
.source "CommonCaptionRenderer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/oneseg/caption/CommonCaptionRenderer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;


# direct methods
.method constructor <init>(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 41
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1, v4}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$4(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V

    .line 42
    :goto_0
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$5(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 64
    return-void

    .line 43
    :cond_0
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$6(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    invoke-static {v1, v3}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$4(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V

    const/4 v1, 0x4

    if-lt v2, v1, :cond_2

    .line 44
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1, v4}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$4(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V

    .line 47
    monitor-enter p0

    .line 48
    :try_start_0
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$0(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 49
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$7(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$0(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const-string v2, ""

    if-eq v1, v2, :cond_1

    .line 50
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$8(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$3(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V

    if-gtz v2, :cond_1

    .line 51
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-virtual {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->clearCaption()V

    .line 47
    :cond_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :cond_2
    const-wide/16 v2, 0xfa

    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 60
    :catch_0
    move-exception v0

    .line 61
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 47
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
