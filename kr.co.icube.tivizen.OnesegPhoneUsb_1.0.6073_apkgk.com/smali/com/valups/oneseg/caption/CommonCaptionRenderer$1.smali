.class Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;
.super Landroid/os/Handler;
.source "CommonCaptionRenderer.java"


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
    iput-object p1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    .line 25
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .prologue
    .line 28
    monitor-enter p0

    .line 29
    :try_start_0
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v0}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$0(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 30
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v0}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$0(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$1(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;->this$0:Lcom/valups/oneseg/caption/CommonCaptionRenderer;

    invoke-static {v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$2(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->access$3(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V

    .line 28
    :cond_0
    monitor-exit p0

    .line 35
    return-void

    .line 28
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
